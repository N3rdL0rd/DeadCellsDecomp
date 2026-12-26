//! The matching slot. `HlbcMatcher` wraps the `ng` branch of hlbc; anything implementing
//! `Matcher` can replace it.

use anyhow::{anyhow, Result};
use hlbc::{index::{type_name, SearchIndex}, opcodes::Opcode, types::{Function, Reg, Type}, Bytecode, Resolve};
use hlbc_equiv::{score, Signer};
use rayon::prelude::*;
use std::{collections::BTreeSet, path::Path};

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
}

fn load(path: &Path) -> Result<Bytecode> {
    Bytecode::from_file(path).map_err(|e| anyhow!("loading {}: {e}", path.display()))
}

pub struct HlbcMatcher {
    code: &'static Bytecode,
    index: SearchIndex,
    signer: Signer<'static>,
}

/// hlbc prints field and method operands as `field#N`. Name the ones this function uses,
/// otherwise a model cannot turn an original opcode back into source.
fn legend(code: &Bytecode, func: &Function) -> String {
    let mut out = BTreeSet::new();
    for op in &func.ops {
        let (reg, index, method) = match op {
            Opcode::Field { obj, field, .. } | Opcode::SetField { obj, field, .. } => (*obj, field.0, false),
            Opcode::GetThis { field, .. } | Opcode::SetThis { field, .. } => (Reg(0), field.0, false),
            Opcode::CallThis { field, .. } => (Reg(0), field.0, true),
            Opcode::CallMethod { field, args, .. } if !args.is_empty() => (args[0], field.0, true),
            _ => continue,
        };
        let Some(&rtype) = func.regs.get(reg.0 as usize) else { continue };
        let ty = code.get(rtype);
        let name = match ty {
            Type::Virtual { fields } => fields.get(index).map(|f| f.name(code).to_string()),
            _ => {
                let mut obj = ty.get_type_obj();
                if method {
                    let mut found = None;
                    while let (Some(o), None) = (obj, &found) {
                        found = o.protos.iter().find(|p| p.pindex == index as i32).map(|p| p.name(code).to_string());
                        obj = o.super_.and_then(|s| code.get(s).get_type_obj());
                    }
                    found
                } else {
                    obj.and_then(|o| o.fields.get(index)).map(|f| f.name(code).to_string())
                }
            }
        };
        if let Some(name) = name {
            let mut owner = type_name(code, ty).to_string();
            if let Some((cut, _)) = owner.char_indices().nth(48) { owner.truncate(cut); owner.push_str("..."); }
            let kind = if method { " (method)" } else { "" };
            out.insert(format!("{owner} field#{index} = {name}{kind}"));
        }
    }
    if out.is_empty() { return String::new(); }
    format!("Names used by the original:\n{}\n\n", out.into_iter().collect::<Vec<_>>().join("\n"))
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
            let r = score::score_one(self.code, &self.index, &code, &index, name, None, want_diff, &self.signer, &signer);
            // EXACT only compares this function's opcode text, which shows neither closure bodies
            // nor register types, so it never counts as a match.
            let matched = r.verdict == score::verdict::EQUIVALENT;
            let text_only = r.verdict == score::verdict::EXACT;
            Score {
                matched,
                present: r.verdict != score::verdict::MISSING && r.verdict != score::verdict::ERROR,
                name: r.name,
                // Proven-equivalent bodies count as complete, whatever their opcode similarity.
                score: if matched { 1.0 } else { r.score },
                orig_ops: r.orig_ops,
                diff: r.diff.map(|d| if text_only {
                    "The opcodes are identical but equivalence is not proven. Look for a local function or closure \
                     in this body that compiles differently, or a variable, argument or return type that differs."
                        .to_string()
                } else {
                    match self.index.find(self.code, name).iter().find_map(|f| f.as_fn()) {
                        Some(f) => legend(self.code, f) + &d,
                        None => d,
                    }
                }),
            }
        }).collect())
    }
}
