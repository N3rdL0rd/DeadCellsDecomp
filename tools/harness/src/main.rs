mod agent;
mod build;
mod llm;
mod matcher;
mod scheduler;
mod source;

use anyhow::{bail, Result};
use clap::Parser;
use std::{collections::{HashSet, VecDeque}, io::Write, path::PathBuf, sync::{atomic::Ordering::Relaxed, Arc}, time::Duration};
use tokio::{task::JoinSet, time::Instant};

#[derive(Parser)]
#[command(about = "Batched matching-decompilation agent harness")]
struct Args {
    /// Repository root. Matched bodies are written into this working tree.
    #[arg(long)]
    repo: PathBuf,
    /// Scratch and results directory, outside the repository.
    #[arg(long)]
    work: PathBuf,
    #[arg(long, env = "OPENAI_BASE_URL", default_value = "http://127.0.0.1:8000/v1")]
    base_url: String,
    #[arg(long, env = "OPENAI_API_KEY", default_value = "local", hide_env_values = true)]
    api_key: String,
    #[arg(long, default_value = "devin/swe-2-flash")]
    model: String,
    /// Sent as `reasoning_effort`.
    #[arg(long, default_value = "max")]
    effort: String,
    /// Functions in flight. Most are waiting on a build, so set this far above --slots.
    #[arg(long, default_value_t = 160)]
    agents: usize,
    /// Concurrent model requests.
    #[arg(long, default_value_t = 48)]
    model_concurrency: usize,
    /// Concurrent Haxe processes (budget ~4.3 GB each).
    #[arg(long, default_value_t = 16)]
    slots: usize,
    #[arg(long, default_value_t = 64)]
    max_batch: usize,
    #[arg(long, default_value_t = 3)]
    linger_secs: u64,
    #[arg(long, default_value = "haxe")]
    haxe: String,
    #[arg(long, default_value = "build.opengl.hxml")]
    hxml: String,
    /// Original bytecode [default: <repo>/hlboot.dat]
    #[arg(long)]
    original: Option<PathBuf>,
    /// Only work on these functions (repeatable).
    #[arg(long)]
    only: Vec<String>,
    #[arg(long)]
    limit: Option<usize>,
    /// Retry functions that already have a non-matched result in the ledger.
    #[arg(long)]
    retry: bool,
    #[arg(long, default_value_t = 30)]
    turns: usize,
    /// Submission rounds per function.
    #[arg(long, default_value_t = 10)]
    submits: usize,
    /// Bodies a model may try in one round.
    #[arg(long, default_value_t = 4)]
    variants: usize,
    #[arg(long, default_value_t = 4)]
    stall: usize,
    /// Seconds between token and progress updates.
    #[arg(long, default_value_t = 60, value_parser = clap::value_parser!(u64).range(1..))]
    report_secs: u64,
    /// Compare two images function by function and exit (checks a warm build against a cold one).
    #[arg(long, num_args = 2, value_names = ["REFERENCE", "IMAGE"])]
    compare: Vec<PathBuf>,
    /// Print what the source index covers and exit.
    #[arg(long)]
    index_only: bool,
}

fn short(n: u64) -> String {
    match n {
        0..1_000 => n.to_string(),
        1_000..1_000_000 => format!("{:.1}k", n as f64 / 1e3),
        _ => format!("{:.2}M", n as f64 / 1e6),
    }
}

fn token_line(u: &llm::Usage, since: Instant) -> String {
    let total = u.total.load(Relaxed);
    let per_min = (total as f64 / since.elapsed().as_secs_f64().max(1.0) * 60.0) as u64;
    format!("{} tokens ({} prompt, {} completion), {}/min",
        short(total), short(u.prompt.load(Relaxed)), short(u.completion.load(Relaxed)), short(per_min))
}

#[tokio::main]
async fn main() -> Result<()> {
    let mut a = Args::parse();
    if let [reference, image] = a.compare.as_slice() {
        let m = matcher::HlbcMatcher::new(reference)?;
        let scores = matcher::Matcher::score(&m, image, &matcher::Matcher::names(&m), false)?;
        let bad: Vec<&str> = scores.iter().filter(|s| !s.matched).map(|s| s.name.as_str()).collect();
        println!("{}/{} match; differing: {bad:?}", scores.len() - bad.len(), scores.len());
        return Ok(());
    }
    a.repo = a.repo.canonicalize()?;
    let funcs = source::index(&a.repo.join("deadcells"))?;
    let exclusive = funcs.values().filter(|f| f.exclusive).count();
    eprintln!("indexed {} functions ({exclusive} must build alone)", funcs.len());
    if a.index_only { let mut n: Vec<_> = funcs.keys().collect(); n.sort(); for x in n { println!("{x}"); } return Ok(()); }

    std::fs::create_dir_all(a.work.join("transcripts"))?;
    a.work = a.work.canonicalize()?;
    if a.work.starts_with(&a.repo) { bail!("--work must be outside the repository"); }
    let lock = std::fs::File::create(a.work.join("lock"))?;
    if lock.try_lock().is_err() { bail!("another harness is using this --work directory"); }

    let original = a.original.clone().unwrap_or_else(|| a.repo.join("hlboot.dat"));
    eprintln!("loading {}...", original.display());
    // Swap in another engine here.
    let matcher: Arc<dyn matcher::Matcher> = Arc::new(matcher::HlbcMatcher::new(&original)?);
    let sched = scheduler::Scheduler::new(scheduler::Config {
        repo: a.repo.clone(), work: a.work.clone(), haxe: a.haxe.clone(), hxml: a.hxml.clone(),
        max_batch: a.max_batch, linger: Duration::from_secs(a.linger_secs), build_timeout: Duration::from_secs(900),
    }, matcher)?;

    eprintln!("building and scoring the baseline...");
    sched.init_baseline().await?;

    let ledger_path = a.work.join("ledger.jsonl");
    let done: HashSet<String> = std::fs::read_to_string(&ledger_path).unwrap_or_default().lines()
        .filter_map(|l| serde_json::from_str::<serde_json::Value>(l).ok())
        // Errors never count as attempts.
        .filter(|v| v["status"] != "error" && (!a.retry || v["status"] == "matched"))
        .filter_map(|v| v["name"].as_str().map(str::to_string))
        .collect();

    // Closest and smallest first. Identical-but-unproven functions give agents no diff, so they go last.
    let mut queue: Vec<(bool, f64, usize, String)> = sched.baseline.lock().unwrap().values()
        .filter(|s| funcs.contains_key(&s.name) && s.present && !s.matched && !done.contains(&s.name))
        .filter(|s| a.only.is_empty() || a.only.contains(&s.name))
        .map(|s| (s.score >= 1.0, -s.score, s.orig_ops, s.name.clone()))
        .collect();
    queue.sort_by(|x, y| x.partial_cmp(y).unwrap_or(std::cmp::Ordering::Equal));
    let mut queue: VecDeque<_> = queue.into_iter().take(a.limit.unwrap_or(usize::MAX)).map(|q| funcs[&q.3].clone()).collect();
    eprintln!("{} functions queued", queue.len());

    let mut builders = JoinSet::new();
    for id in 0..a.slots { builders.spawn(sched.clone().builder(id)); }
    builders.spawn(sched.clone().confirmer());
    let llm = Arc::new(llm::Llm::new(&a.base_url, a.api_key.clone(), a.model.clone(), a.effort.clone(), a.model_concurrency)?);
    let limits = Arc::new(agent::Limits { turns: a.turns, submits: a.submits, variants: a.variants.max(1), stall: a.stall });
    let mut ledger = std::fs::OpenOptions::new().create(true).append(true).open(ledger_path)?;

    let mut agents = JoinSet::new();
    let (mut finished, mut matched, mut errors) = (0, 0, 0);
    let started = Instant::now();
    let period = Duration::from_secs(a.report_secs);
    let mut ticker = tokio::time::interval_at(started + period, period);
    loop {
        while agents.len() < a.agents {
            let Some(f) = queue.pop_front() else { break };
            let safe: String = f.name.chars().map(|c| if c.is_alphanumeric() || c == '.' || c == '_' { c } else { '-' }).collect();
            let log = a.work.join("transcripts").join(format!("{safe}.jsonl"));
            agents.spawn(agent::run(sched.clone(), llm.clone(), f, limits.clone(), log));
        }
        tokio::select! {
            next = agents.join_next() => {
                let Some(report) = next else { break };
                let report = report?;
                finished += 1;
                matched += (report.status == "matched") as usize;
                errors = if report.status == "error" { errors + 1 } else { 0 };
                writeln!(ledger, "{}", serde_json::to_string(&report)?)?;
                eprintln!("[{finished}] {} {} best={:.1}% {}", report.status, report.name, report.best * 100.0, report.note);
                if errors >= 20 { bail!("20 errors in a row: check the model endpoint and scorer"); }
            }
            Some(dead) = builders.join_next() => bail!("a builder stopped: {dead:?}"),
            _ = ticker.tick() => eprintln!("[tokens] {} | {finished} finished, {matched} matched, {} in flight, {} queued",
                token_line(&llm.usage, started), agents.len(), queue.len()),
        }
    }
    eprintln!("done: {matched}/{finished} matched, {}", token_line(&llm.usage, started));
    Ok(())
}
