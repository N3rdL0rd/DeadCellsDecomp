//! The matching slot. `HlbcMatcher` wraps the `ng` branch of hlbc; anything implementing
//! `Matcher` can replace it.

use crate::listing;
use anyhow::{anyhow, Result};
use hlbc::{index::SearchIndex, types::Function, Bytecode};
use hlbc_equiv::{score, Signer};
use rayon::prelude::*;
use std::path::Path;

#[derive(Debug, Clone, Default)]
pub struct Score {
    pub name: String,
    /// 0.0..=1.0, used only to rank attempts.
    pub score: f64,
    /// The only thing that lets a body be committed: the behaviour signatures are equal.
    pub matched: bool,
    /// False when either image lacks the function.
    pub present: bool,
    pub orig_ops: usize,
    pub diff: Option<String>,
}

/// Called from blocking threads, many at once.
pub trait Matcher: Send + Sync {
    /// Every function of the original that can be paired by name: the regression set.
    fn names(&self) -> Vec<String>;
    /// One `Score` per requested name, in order.
    fn score(&self, image: &Path, names: &[String], want_diff: bool) -> Result<Vec<Score>>;
    /// The original function, as told to an agent before its first attempt.
    fn original(&self, name: &str) -> String;
}

fn load(path: &Path) -> Result<Bytecode> {
    Bytecode::from_file(path).map_err(|e| anyhow!("loading {}: {e}", path.display()))
}

pub struct HlbcMatcher {
    code: &'static Bytecode,
    index: SearchIndex,
    signer: Signer<'static>,
}

fn find<'a>(code: &'a Bytecode, index: &SearchIndex, name: &str) -> Option<&'a Function> {
    index.find(code, name).iter().find_map(|f| f.as_fn())
}

impl HlbcMatcher {
    pub fn new(original: &Path) -> Result<Self> {
        // Loaded once and needed until exit, so leaking it is the simplest sound lifetime.
        let code: &'static Bytecode = Box::leak(Box::new(load(original)?));
        Ok(Self { code, index: SearchIndex::build(code), signer: Signer::new(code, true, true) })
    }
}

impl Matcher for HlbcMatcher {
    fn names(&self) -> Vec<String> {
        let mut names: Vec<String> = self.code.functions.iter()
            .map(|f| hlbc::index::full_func_name(self.code, hlbc::types::FunPtr::Fun(f)))
            // Unqualified names are findex-derived and do not survive a rebuild.
            .filter(|n| n.contains('.'))
            .collect();
        names.sort();
        names.dedup();
        names
    }

    fn score(&self, image: &Path, names: &[String], want_diff: bool) -> Result<Vec<Score>> {
        let code = load(image)?;
        let index = SearchIndex::build(&code);
        let signer = Signer::new(&code, true, true);
        Ok(names.par_iter().map(|name| {
            let r = score::score_one(self.code, &self.index, &code, &index, name, None, false, &self.signer, &signer);
            // EXACT only compares this function's opcode text, which shows neither closure bodies
            // nor register types, so it never counts as a match.
            let matched = r.verdict == score::verdict::EQUIVALENT;
            let text_only = r.verdict == score::verdict::EXACT;
            let diff = (want_diff && !matched).then(|| {
                let (of, rf) = (find(self.code, &self.index, name)?, find(&code, &index, name)?);
                let diff = listing::diff(self.code, of, &code, rf);
                Some(if text_only {
                    format!("The opcodes are identical but equivalence is not proven. Look for a closure, or a variable, \
                             argument or return type that differs.\n{diff}")
                } else {
                    diff
                })
            }).flatten();
            Score {
                matched,
                present: r.verdict != score::verdict::MISSING && r.verdict != score::verdict::ERROR,
                name: r.name,
                // Proven-equivalent bodies count as complete, whatever their opcode similarity.
                score: if matched { 1.0 } else { r.score },
                orig_ops: r.orig_ops,
                diff,
            }
        }).collect())
    }

    fn original(&self, name: &str) -> String {
        find(self.code, &self.index, name).map(|f| listing::original(self.code, f)).unwrap_or_default()
    }
}
