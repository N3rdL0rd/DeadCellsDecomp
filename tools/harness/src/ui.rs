//! Log lines, the live counters, and the status block pinned to the bottom of the terminal.

use indicatif::{ProgressBar, ProgressDrawTarget, ProgressStyle};
use std::{
    collections::{BTreeMap, VecDeque},
    io::Write,
    path::Path,
    sync::{atomic::{AtomicBool, AtomicU64, AtomicUsize, Ordering::Relaxed}, LazyLock, Mutex, OnceLock},
    time::{Duration, Instant},
};

/// Hidden, and therefore silent, when stderr is not a terminal.
static BAR: LazyLock<ProgressBar> = LazyLock::new(|| {
    let bar = ProgressBar::with_draw_target(None, ProgressDrawTarget::stderr_with_hz(4));
    bar.set_style(ProgressStyle::with_template("{msg}").expect("a fixed template"));
    bar
});
static LOG: OnceLock<Mutex<std::fs::File>> = OnceLock::new();

pub fn open_log(path: &Path) -> std::io::Result<()> {
    let file = std::fs::OpenOptions::new().create(true).append(true).open(path)?;
    let _ = LOG.set(Mutex::new(file));
    Ok(())
}

/// One log line: into the log file, and above the status block.
pub fn line(text: String) {
    if let Some(file) = LOG.get() {
        let _ = writeln!(file.lock().unwrap(), "{text}");
    }
    if BAR.is_hidden() { eprintln!("{text}") } else { BAR.println(text) }
}

macro_rules! log {
    ($($arg:tt)*) => { $crate::ui::line(format!($($arg)*)) };
}
pub(crate) use log;

/// Things happening right now or counted so far, for the status block only.
pub struct Counters {
    pub retries: AtomicUsize,
    /// Whether requests are waiting for the server or the quota to come back.
    pub paused: AtomicBool,
    pub model_waiting: AtomicUsize,
    pub compiling: AtomicUsize,
    pub shared_waiting: AtomicUsize,
    pub shared_building: AtomicUsize,
    pub attempts: AtomicUsize,
    pub compile_errors: AtomicUsize,
}

pub static COUNT: Counters = Counters {
    retries: AtomicUsize::new(0),
    paused: AtomicBool::new(false),
    model_waiting: AtomicUsize::new(0),
    compiling: AtomicUsize::new(0),
    shared_waiting: AtomicUsize::new(0),
    shared_building: AtomicUsize::new(0),
    attempts: AtomicUsize::new(0),
    compile_errors: AtomicUsize::new(0),
};

/// Counts itself in `counter` for as long as it lives.
pub struct Held(&'static AtomicUsize);

impl Held {
    pub fn new(counter: &'static AtomicUsize) -> Self {
        counter.fetch_add(1, Relaxed);
        Self(counter)
    }
}

impl Drop for Held {
    fn drop(&mut self) {
        self.0.fetch_sub(1, Relaxed);
    }
}

/// Start times of the model requests in flight; ids grow, so the first is the oldest.
static REQUESTS: Mutex<BTreeMap<u64, Instant>> = Mutex::new(BTreeMap::new());

pub struct Request(u64);

impl Request {
    pub fn start() -> Self {
        static NEXT: AtomicU64 = AtomicU64::new(0);
        let id = NEXT.fetch_add(1, Relaxed);
        REQUESTS.lock().unwrap().insert(id, Instant::now());
        Self(id)
    }
}

impl Drop for Request {
    fn drop(&mut self) {
        REQUESTS.lock().unwrap().remove(&self.0);
    }
}

/// What only the main loop and the scheduler know.
pub struct Snapshot {
    /// Functions this run set out to do.
    pub total: usize,
    pub finished: usize,
    pub matched: usize,
    pub stalled: usize,
    pub budget: usize,
    pub gave_up: usize,
    pub errors: usize,
    pub agents: usize,
    pub model_limit: usize,
    pub slots: usize,
    pub build_queue: usize,
    pub confirm_queue: usize,
    pub game_matched: usize,
    pub game_total: usize,
    pub tokens_in: u64,
    pub tokens_out: u64,
    pub tokens: u64,
}

pub fn short(n: u64) -> String {
    match n {
        0..1_000 => n.to_string(),
        1_000..1_000_000 => format!("{:.1}k", n as f64 / 1e3),
        _ => format!("{:.2}M", n as f64 / 1e6),
    }
}

fn span(d: Duration) -> String {
    let s = d.as_secs();
    match s {
        0..60 => format!("{s}s"),
        60..3600 => format!("{}m{:02}s", s / 60, s % 60),
        _ => format!("{}h{:02}m", s / 3600, s % 3600 / 60),
    }
}

fn percent(part: usize, whole: usize) -> f64 {
    100.0 * part as f64 / whole.max(1) as f64
}

/// Rates are taken over this window, so that they follow the run as functions get harder.
const WINDOW: Duration = Duration::from_secs(600);

pub struct Status {
    started: Instant,
    /// Game functions matched when the run began.
    game_start: usize,
    /// (time, finished, tokens), oldest first, spanning `WINDOW`.
    history: VecDeque<(Instant, usize, u64)>,
}

impl Status {
    pub fn new(game_start: usize) -> Self {
        let started = Instant::now();
        Self { started, game_start, history: VecDeque::from([(started, 0, 0)]) }
    }

    pub fn draw(&mut self, s: &Snapshot) {
        let now = Instant::now();
        self.history.push_back((now, s.finished, s.tokens));
        while self.history.len() > 2 && now - self.history[1].0 >= WINDOW { self.history.pop_front(); }
        if !BAR.is_hidden() { BAR.set_message(self.render(s, now)); }
    }

    fn render(&self, s: &Snapshot, now: Instant) -> String {
        const WIDTH: usize = 32;
        let filled = WIDTH * s.finished / s.total.max(1);
        let (then, finished_then, tokens_then) = self.history[0];
        let window = (now - then).as_secs_f64().max(1.0);
        let done_per_s = (s.finished - finished_then) as f64 / window;
        // The first completions are the quick ones: no estimate until there is something to go on.
        let eta = if s.finished < 20 || done_per_s == 0.0 {
            "estimating".to_string()
        } else {
            span(Duration::from_secs_f64((s.total - s.finished) as f64 / done_per_s))
        };
        let oldest = REQUESTS.lock().unwrap().values().next().map(|t| now - *t);
        let busy = REQUESTS.lock().unwrap().len();
        let attempts = COUNT.attempts.load(Relaxed);
        let per_match = if s.matched == 0 { "-".to_string() } else { short(s.tokens / s.matched as u64) };
        let at_finish = if s.finished < 20 { "-".to_string() } else { short(s.tokens / s.finished as u64 * s.total as u64) };
        [
            format!("[{}{}] {:.1}%  {}/{} functions  elapsed {}  ETA {eta}  ({:.1}/min)",
                "█".repeat(filled), "░".repeat(WIDTH - filled), percent(s.finished, s.total), s.finished, s.total,
                span(now - self.started), done_per_s * 60.0),
            format!("matched {} ({:.0}% of finished)  stalled {}  budget {}  gave up {}  errors {}",
                s.matched, percent(s.matched, s.finished), s.stalled, s.budget, s.gave_up, s.errors),
            format!("game code {}/{} matched ({:.2}%, +{} this run)",
                s.game_matched, s.game_total, percent(s.game_matched, s.game_total), s.game_matched.saturating_sub(self.game_start)),
            format!("model {}{busy}/{} busy, {} waiting, oldest {}, {} retries  |  {} agents",
                if COUNT.paused.load(Relaxed) { "PAUSED (server or quota)  " } else { "" },
                s.model_limit, COUNT.model_waiting.load(Relaxed), oldest.map_or("-".to_string(), span),
                COUNT.retries.load(Relaxed), s.agents),
            format!("builds {}/{} compiling, {} queued  |  confirm {} queued  |  shared edits {} building, {} waiting",
                COUNT.compiling.load(Relaxed), s.slots + 1, s.build_queue, s.confirm_queue,
                COUNT.shared_building.load(Relaxed), COUNT.shared_waiting.load(Relaxed)),
            format!("attempts {attempts} ({:.0}% compile errors)", percent(COUNT.compile_errors.load(Relaxed), attempts)),
            format!("tokens {} ({} in, {} out)  {}/min  {per_match}/match  ~{at_finish} at finish",
                short(s.tokens), short(s.tokens_in), short(s.tokens_out),
                short(((s.tokens - tokens_then) as f64 / window * 60.0) as u64)),
        ]
        .join("\n")
    }

    /// Removes the block, leaving the log lines.
    pub fn finish() {
        BAR.finish_and_clear();
    }
}
