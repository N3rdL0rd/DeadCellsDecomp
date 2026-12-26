//! Private build directories and the compiler invocation.

use crate::source;
use anyhow::{bail, Context, Result};
use regex::Regex;
use std::{collections::{HashMap, HashSet}, path::{Path, PathBuf}, process::Stdio, time::Duration};
use tokio::process::Command;

#[derive(Debug)]
pub struct CompileError { pub file: PathBuf, pub line: usize, pub text: String }

/// A copy of `deadcells/` that only one build at a time ever writes to.
/// A `stripped` one holds only the bodies a batch needs (`source::strip`), and compiles much faster.
pub struct Slot { pub dir: PathBuf, pub stripped: bool, dirty: HashSet<PathBuf>, synced: usize }

impl Slot {
    pub fn create(repo: &Path, dir: PathBuf, stripped: bool) -> Result<Self> {
        if dir.exists() { std::fs::remove_dir_all(&dir)?; }
        std::fs::create_dir_all(&dir)?;
        // CoW on btrfs, a plain copy elsewhere.
        let ok = std::process::Command::new("cp").args(["-a", "--reflink=auto"]).arg(repo.join("deadcells/.")).arg(&dir).status()?;
        if !ok.success() { bail!("cp failed"); }
        let slot = Self { dir, stripped, dirty: HashSet::new(), synced: 0 };
        if stripped {
            let mut dirs = vec![slot.dir.join("src")];
            while let Some(d) = dirs.pop() {
                for entry in std::fs::read_dir(d)? {
                    let path = entry?.path();
                    if path.is_dir() {
                        dirs.push(path);
                    } else if path.extension().is_some_and(|e| e == "hx") {
                        slot.write(path.strip_prefix(&slot.dir)?, &std::fs::read_to_string(&path)?, &HashSet::new())?;
                    }
                }
            }
        }
        Ok(slot)
    }

    fn write(&self, file: &Path, content: &str, keep: &HashSet<&str>) -> Result<()> {
        let path = self.dir.join(file);
        if self.stripped {
            std::fs::write(path, source::strip(file, content, keep))?;
        } else {
            std::fs::write(path, content)?;
        }
        Ok(())
    }

    /// Brings the slot to "the repo as committed" plus `patches`; a stripped slot keeps the bodies of `keep`.
    pub fn prepare(&mut self, repo: &Path, committed: &[PathBuf], patches: &HashMap<PathBuf, String>, keep: &HashSet<&str>) -> Result<()> {
        let stale: HashSet<PathBuf> = self.dirty.drain().chain(committed[self.synced..].iter().cloned()).collect();
        self.synced = committed.len();
        for file in stale.iter().filter(|f| !patches.contains_key(*f)) {
            self.write(file, &std::fs::read_to_string(repo.join("deadcells").join(file))?, &HashSet::new())?;
        }
        for (file, content) in patches {
            self.write(file, content, keep)?;
            self.dirty.insert(file.clone());
        }
        Ok(())
    }

    /// Ok(Ok(image)) on success, Ok(Err(errors)) on a failed compile.
    pub async fn build(&self, haxe: &str, hxml: &str, timeout: Duration) -> Result<Result<PathBuf, Vec<CompileError>>> {
        let image = self.dir.join("bin/hlboot.dat");
        // A compiler that dies can leave the previous image behind: never score a stale one.
        let _ = std::fs::remove_file(&image);
        std::fs::create_dir_all(self.dir.join("bin"))?;
        let child = Command::new(haxe).arg(hxml).current_dir(&self.dir).stdin(Stdio::null())
            .stdout(Stdio::piped()).stderr(Stdio::piped()).kill_on_drop(true).spawn().context("starting haxe")?;
        let Ok(out) = tokio::time::timeout(timeout, child.wait_with_output()).await else {
            return Ok(Err(vec![CompileError { file: PathBuf::new(), line: 0, text: "compile timed out".into() }]));
        };
        let out = out?;
        if out.status.success() && image.is_file() { return Ok(Ok(image)); }
        let log = format!("{}{}", String::from_utf8_lossy(&out.stderr), String::from_utf8_lossy(&out.stdout));
        // Killed by a signal (usually the OOM killer): infrastructure, not any candidate's fault.
        if out.status.code().is_none() { bail!("haxe was killed ({}); lower --slots or add memory", out.status); }
        let mut errors = parse_errors(&log);
        if errors.is_empty() {
            let tail: String = log.chars().rev().take(2000).collect::<Vec<_>>().into_iter().rev().collect();
            errors.push(CompileError { file: PathBuf::new(), line: 0, text: format!("compiler failed ({}): {tail}", out.status) });
        }
        Ok(Err(errors))
    }
}

fn parse_errors(log: &str) -> Vec<CompileError> {
    let re = Regex::new(r"(?m)^(src/[^:\n]+\.hx):(\d+): .*$").unwrap();
    re.captures_iter(log)
        .filter(|c| !c[0].contains(": Warning"))
        .map(|c| CompileError { file: c[1].into(), line: c[2].parse().unwrap_or(0), text: c[0].to_string() })
        .collect()
}
