//! Combines candidates from many agents into shared builds; serializes everything that cannot be shared.

use crate::{build::{CompileError, Slot}, matcher::{Matcher, Score}, source::{self, Func}};
use anyhow::{anyhow, bail, Result};
use std::{collections::{HashMap, HashSet, VecDeque}, path::{Path, PathBuf}, sync::{atomic::{AtomicUsize, Ordering}, Arc}, time::{Duration, Instant}};
use tokio::sync::{oneshot, Mutex, Notify, OwnedRwLockReadGuard, RwLock, Semaphore};

#[derive(Debug, Clone)]
pub enum Outcome {
    Scored(Score),
    CompileError(String),
    /// Shared edit verdict: accepted flag plus a human-readable report.
    Shared { accepted: bool, report: String, target: Score },
    HarnessError(String),
}

pub struct Edit { pub path: PathBuf, pub old: String, pub new: String }

struct Submission { func: Func, body: String, reply: oneshot::Sender<Outcome> }

pub struct Config {
    pub repo: PathBuf,
    pub work: PathBuf,
    pub haxe: String,
    pub hxml: String,
    pub max_batch: usize,
    pub linger: Duration,
    pub build_timeout: Duration,
}

pub struct Scheduler {
    pub cfg: Config,
    pub matcher: Arc<dyn Matcher>,
    queue: std::sync::Mutex<VecDeque<Submission>>,
    wake: Notify,
    /// Body batches hold `read`; a shared edit holds `write`.
    structure: Arc<RwLock<()>>,
    /// Append-only log of files changed in the repo, so slots know what to re-copy.
    committed: std::sync::Mutex<Vec<PathBuf>>,
    serial_slot: Mutex<Slot>,
    images: AtomicUsize,
    /// Bounds how many built images wait to be scored.
    scoring: Arc<Semaphore>,
    /// Scores of every indexed function at the committed state: the regression oracle.
    pub baseline: std::sync::Mutex<HashMap<String, Score>>,
}

impl Scheduler {
    pub fn new(cfg: Config, matcher: Arc<dyn Matcher>) -> Result<Arc<Self>> {
        let serial = Slot::create(&cfg.repo, cfg.work.join("slots/serial"))?;
        Ok(Arc::new(Self {
            cfg, matcher, queue: Default::default(), wake: Notify::new(), structure: Default::default(),
            committed: Default::default(), serial_slot: Mutex::new(serial), images: Default::default(), scoring: Arc::new(Semaphore::new(4)), baseline: Default::default(),
        }))
    }

    async fn score(&self, image: PathBuf, names: Vec<String>, diff: bool) -> Result<Vec<Score>> {
        let m = self.matcher.clone();
        let n = names.len();
        let out = tokio::task::spawn_blocking(move || m.score(&image, &names, diff)).await??;
        if out.len() != n { bail!("matcher returned {} scores for {n} names", out.len()); }
        Ok(out)
    }

    /// Builds the untouched tree and scores everything. Fails fast if the tree does not compile.
    pub async fn init_baseline(&self) -> Result<()> {
        let mut slot = self.serial_slot.lock().await;
        let committed = self.committed.lock().unwrap().clone();
        slot.prepare(&self.cfg.repo, &committed, &HashMap::new())?;
        let image = match slot.build(&self.cfg.haxe, &self.cfg.hxml, self.cfg.build_timeout).await? {
            Ok(i) => i,
            Err(e) => bail!("the unmodified tree does not build: {}", join(&e)),
        };
        let scores = self.score(image, self.matcher.names(), false).await?;
        eprintln!("baseline: {}/{} matched", scores.iter().filter(|s| s.matched).count(), scores.len());
        *self.baseline.lock().unwrap() = scores.into_iter().map(|s| (s.name.clone(), s)).collect();
        Ok(())
    }

    /// Entry point for agents. Body must already have passed `source::check_body`.
    pub async fn submit(self: &Arc<Self>, func: Func, body: String) -> Outcome {
        if func.exclusive {
            return self.shared(&func, vec![], Some(body)).await;
        }
        let (tx, rx) = oneshot::channel();
        self.queue.lock().unwrap().push_back(Submission { func, body, reply: tx });
        self.wake.notify_one();
        rx.await.unwrap_or_else(|_| Outcome::HarnessError("builder dropped the submission".into()))
    }

    /// Up to `max_batch` submissions, at most one per function.
    fn drain(&self) -> Vec<Submission> {
        let mut q = self.queue.lock().unwrap();
        let (mut batch, mut rest, mut names) = (Vec::new(), VecDeque::new(), HashSet::new());
        while let Some(s) = q.pop_front() {
            if batch.len() < self.cfg.max_batch && names.insert(s.func.name.clone()) { batch.push(s) } else { rest.push_back(s) }
        }
        *q = rest;
        if !q.is_empty() { self.wake.notify_one(); }
        batch
    }

    /// One per build slot. Pull-based: while all slots are busy the queue grows, so batches grow with load.
    pub async fn builder(self: Arc<Self>, id: usize) -> Result<()> {
        let mut slot = Slot::create(&self.cfg.repo, self.cfg.work.join(format!("slots/{id}")))?;
        loop {
            if self.queue.lock().unwrap().is_empty() { self.wake.notified().await; }
            tokio::time::sleep(self.cfg.linger).await;
            let guard = Arc::new(self.structure.clone().read_owned().await);
            let batch = self.drain();
            if batch.is_empty() { continue; }
            self.run_batch(id, &mut slot, batch, guard).await;
        }
    }

    async fn run_batch(self: &Arc<Self>, id: usize, slot: &mut Slot, batch: Vec<Submission>, guard: Arc<OwnedRwLockReadGuard<()>>) {
        let mut groups = vec![batch];
        while let Some(group) = groups.pop() {
            let started = Instant::now();
            let size = group.len();
            match self.try_group(slot, group, guard.clone()).await {
                Ok(split) => groups.extend(split),
                // Replies were dropped with the group, so waiting agents see a HarnessError.
                Err(e) => eprintln!("[slot {id}] {e:#}"),
            }
            eprintln!("[slot {id}] built a batch of {size} in {:.0?}", started.elapsed());
        }
    }

    /// Builds one group. Returns groups that still need building.
    async fn try_group(self: &Arc<Self>, slot: &mut Slot, group: Vec<Submission>, guard: Arc<OwnedRwLockReadGuard<()>>) -> Result<Vec<Vec<Submission>>> {
        let mut by_file: HashMap<PathBuf, Vec<Submission>> = HashMap::new();
        for s in group { by_file.entry(s.func.file.clone()).or_default().push(s); }

        let mut patches = HashMap::new();
        let mut live: Vec<(Submission, std::ops::RangeInclusive<usize>)> = Vec::new();
        for (file, subs) in by_file {
            let text = std::fs::read_to_string(self.cfg.repo.join("deadcells").join(&file))?;
            let mut spans = Vec::new();
            for s in subs {
                match source::body_span(&file, &text, &s.func.name) {
                    Some(span) => spans.push((span, s)),
                    None => { let _ = s.reply.send(Outcome::HarnessError("function no longer found in source".into())); }
                }
            }
            let (patched, lines) = splice(&text, &mut spans);
            patches.insert(file, patched);
            live.extend(spans.into_iter().map(|(_, s)| s).zip(lines));
        }
        if live.is_empty() { return Ok(vec![]); }

        let committed = self.committed.lock().unwrap().clone();
        slot.prepare(&self.cfg.repo, &committed, &patches)?;
        match slot.build(&self.cfg.haxe, &self.cfg.hxml, self.cfg.build_timeout).await? {
            Ok(built) => {
                // Move the image out of the slot and score it in the background, so the slot
                // can start compiling the next batch. The guard keeps shared edits out until then.
                let image = self.cfg.work.join(format!("slots/image-{}.hl", self.images.fetch_add(1, Ordering::Relaxed)));
                std::fs::rename(built, &image)?;
                let permit = self.scoring.clone().acquire_owned().await?;
                let sched = self.clone();
                tokio::spawn(async move {
                    let _held = (guard, permit);
                    if let Err(e) = sched.deliver(&image, live.into_iter().map(|(s, _)| s).collect()).await {
                        eprintln!("scoring: {e:#}");
                    }
                    let _ = std::fs::remove_file(image);
                });
                Ok(vec![])
            }
            Err(errors) => {
                // Haxe reports type errors from many functions in one pass, so evict all of them at once.
                let (mut guilty, mut rest) = (Vec::new(), Vec::new());
                for (s, lines) in live {
                    let mine: Vec<&CompileError> = errors.iter().filter(|e| e.file == s.func.file && lines.contains(&e.line)).collect();
                    if mine.is_empty() { rest.push(s) } else {
                        let text = mine.iter().map(|e| e.text.as_str()).collect::<Vec<_>>().join("\n");
                        guilty.push((s, text));
                    }
                }
                if guilty.is_empty() {
                    if rest.len() == 1 {
                        let _ = rest.pop().unwrap().reply.send(Outcome::CompileError(join(&errors)));
                        return Ok(vec![]);
                    }
                    let tail = rest.split_off(rest.len() / 2); // unattributable: bisect
                    return Ok(vec![rest, tail]);
                }
                for (s, text) in guilty { let _ = s.reply.send(Outcome::CompileError(text)); }
                Ok(if rest.is_empty() { vec![] } else { vec![rest] })
            }
        }
    }

    /// Scores only the functions in this batch and answers every waiting agent.
    async fn deliver(&self, image: &Path, batch: Vec<Submission>) -> Result<()> {
        let names = batch.iter().map(|s| s.func.name.clone()).collect();
        let scores = self.score(image.to_path_buf(), names, true).await?;
        for (s, score) in batch.into_iter().zip(scores) {
            if score.matched { self.commit_body(&s.func, &s.body, &score)?; }
            let _ = s.reply.send(Outcome::Scored(score));
        }
        Ok(())
    }

    fn write_repo(&self, file: &Path, content: &str) -> Result<()> {
        let path = self.cfg.repo.join("deadcells").join(file);
        let tmp = path.with_extension("hx.tmp");
        std::fs::write(&tmp, content)?;
        std::fs::rename(tmp, path)?;
        self.committed.lock().unwrap().push(file.to_path_buf());
        Ok(())
    }

    fn commit_body(&self, func: &Func, body: &str, score: &Score) -> Result<()> {
        // The baseline lock doubles as the repo write lock: two commits to one file must not interleave.
        let mut baseline = self.baseline.lock().unwrap();
        let mut text = std::fs::read_to_string(self.cfg.repo.join("deadcells").join(&func.file))?;
        let span = source::body_span(&func.file, &text, &func.name).ok_or_else(|| anyhow!("{} vanished", func.name))?;
        text.replace_range(span, body.trim());
        self.write_repo(&func.file, &text)?;
        baseline.insert(func.name.clone(), Score { diff: None, ..score.clone() });
        Ok(())
    }

    /// The serial lane: exclusive bodies and cross-function edits, accepted only with zero regressions.
    pub async fn shared(&self, target: &Func, edits: Vec<Edit>, body: Option<String>) -> Outcome {
        match self.try_shared(target, edits, body).await {
            Ok(o) => o,
            Err(e) => Outcome::HarnessError(format!("{e:#}")),
        }
    }

    async fn try_shared(&self, target: &Func, edits: Vec<Edit>, body: Option<String>) -> Result<Outcome> {
        let _guard = self.structure.write().await;
        let root = self.cfg.repo.join("deadcells");
        let mut patches: HashMap<PathBuf, String> = HashMap::new();
        for e in &edits {
            if !patches.contains_key(&e.path) { patches.insert(e.path.clone(), std::fs::read_to_string(root.join(&e.path))?); }
            let text = patches.get_mut(&e.path).unwrap();
            let count = text.matches(&e.old).count();
            if e.old.is_empty() || count != 1 { bail!("`old` must occur exactly once in {} (found {count})", e.path.display()); }
            *text = text.replacen(&e.old, &e.new, 1);
        }
        if let Some(body) = &body {
            if !patches.contains_key(&target.file) { patches.insert(target.file.clone(), std::fs::read_to_string(root.join(&target.file))?); }
            let text = patches.get_mut(&target.file).unwrap();
            let span = source::body_span(&target.file, text, &target.name).ok_or_else(|| anyhow!("{} not found", target.name))?;
            text.replace_range(span, body.trim());
        }

        let mut slot = self.serial_slot.lock().await;
        let committed = self.committed.lock().unwrap().clone();
        slot.prepare(&self.cfg.repo, &committed, &patches)?;
        let image = match slot.build(&self.cfg.haxe, &self.cfg.hxml, self.cfg.build_timeout).await? {
            Ok(i) => i,
            Err(e) => return Ok(Outcome::CompileError(join(&e))),
        };
        let old = self.baseline.lock().unwrap().clone();
        let names: Vec<String> = old.keys().cloned().collect();
        let new = self.score(image.clone(), names, false).await?;
        let regressed: Vec<&str> = new.iter()
            // A score of 1.0 also covers identical opcodes without a proof; those must not get worse either.
            .filter(|n| { let o = &old[&n.name]; (o.matched && !n.matched) || (o.score >= 1.0 && n.score < 1.0) || (o.present && !n.present) })
            .map(|n| n.name.as_str()).collect();
        let improved = new.iter().filter(|n| { let o = &old[&n.name]; (!o.matched && n.matched) || n.score > o.score + 1e-9 }).count();
        let accepted = regressed.is_empty() && improved > 0;
        let target_score = self.score(image, vec![target.name.clone()], true).await?.remove(0);
        let report = format!(
            "{}: {improved} function(s) improved, {} regressed{}",
            if accepted { "ACCEPTED" } else { "REJECTED" },
            regressed.len(),
            if regressed.is_empty() { String::new() } else { format!(": {}", regressed.iter().take(15).cloned().collect::<Vec<_>>().join(", ")) },
        );
        if accepted {
            for (file, content) in &patches { self.write_repo(file, content)?; }
            *self.baseline.lock().unwrap() = new.into_iter().map(|s| (s.name.clone(), s)).collect();
        }
        Ok(Outcome::Shared { accepted, report, target: target_score })
    }
}

fn join(errors: &[CompileError]) -> String {
    errors.iter().take(10).map(|e| e.text.as_str()).collect::<Vec<_>>().join("\n")
}

/// Replaces each span with its submission's body (reordering `spans` by position) and
/// returns the line range each body occupies in the result.
fn splice(text: &str, spans: &mut [(std::ops::Range<usize>, Submission)]) -> (String, Vec<std::ops::RangeInclusive<usize>>) {
    spans.sort_by_key(|(r, _)| r.start);
    let parts: Vec<(std::ops::Range<usize>, &str)> = spans.iter().map(|(r, s)| (r.clone(), s.body.trim())).collect();
    splice_text(text, &parts)
}

fn splice_text(text: &str, parts: &[(std::ops::Range<usize>, &str)]) -> (String, Vec<std::ops::RangeInclusive<usize>>) {
    let (mut out, mut lines, mut last) = (String::new(), Vec::new(), 0);
    let mut line = 1;
    for (range, body) in parts {
        let before = &text[last..range.start];
        line += before.matches('\n').count();
        let first = line;
        line += body.matches('\n').count();
        lines.push(first..=line);
        out.push_str(before);
        out.push_str(body);
        last = range.end;
    }
    out.push_str(&text[last..]);
    (out, lines)
}

#[cfg(test)]
mod tests {
    #[test]
    fn splice_tracks_lines() {
        let text = "a\n{x}\nb\n{y}\n";
        let (out, lines) = super::splice_text(text, &[(2..5, "{\n1\n}"), (8..11, "{2}")]);
        assert_eq!(out, "a\n{\n1\n}\nb\n{2}\n");
        assert_eq!(lines, vec![2..=4, 6..=6]);
    }
}
