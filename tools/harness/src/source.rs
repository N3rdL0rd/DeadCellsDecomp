//! Maps bytecode function names to body spans in Haxe source.
//! Agents only ever supply a body; signatures are structurally out of reach.

use anyhow::{bail, Result};
use regex::Regex;
use std::{collections::{HashMap, HashSet}, ops::Range, path::{Path, PathBuf}, sync::LazyLock};

#[derive(Debug, Clone)]
pub struct Func {
    pub name: String,
    /// Relative to the `deadcells/` directory, e.g. `src/game/en/Mob.hx`.
    pub file: PathBuf,
    /// Editing this body can change *other* functions' bytecode, so it must not be batched.
    pub exclusive: bool,
}

/// Same length as the input, with comments, strings and regex literals blanked (newlines kept).
pub fn mask(src: &str) -> Vec<u8> {
    let b = src.as_bytes();
    let mut out = b.to_vec();
    let mut i = 0;
    while i < b.len() {
        let next = b.get(i + 1).copied();
        let end = match b[i] {
            b'/' if next == Some(b'/') => b[i..].iter().position(|&c| c == b'\n').map_or(b.len(), |p| i + p),
            b'/' if next == Some(b'*') => src[i + 2..].find("*/").map_or(b.len(), |p| i + p + 4),
            b'~' if next == Some(b'/') => skip_quoted(b, i + 2, b'/'),
            b'"' => skip_quoted(b, i + 1, b'"'),
            b'\'' => skip_interpolated(b, i + 1),
            _ => { i += 1; continue; }
        };
        for c in &mut out[i..end] {
            if *c != b'\n' { *c = b' '; }
        }
        i = end;
    }
    out
}

fn skip_quoted(b: &[u8], mut i: usize, q: u8) -> usize {
    while i < b.len() {
        match b[i] {
            b'\\' => i += 2,
            c if c == q => return i + 1,
            _ => i += 1,
        }
    }
    b.len()
}

/// Single-quoted Haxe strings interpolate `${ ... }`, which may itself contain strings.
fn skip_interpolated(b: &[u8], mut i: usize) -> usize {
    while i < b.len() {
        match b[i] {
            b'\\' => i += 2,
            b'\'' => return i + 1,
            b'$' if b.get(i + 1) == Some(&b'$') => i += 2,
            b'$' if b.get(i + 1) == Some(&b'{') => {
                let mut depth = 1;
                i += 2;
                while i < b.len() && depth > 0 {
                    match b[i] {
                        b'{' => { depth += 1; i += 1 }
                        b'}' => { depth -= 1; i += 1 }
                        b'"' => i = skip_quoted(b, i + 1, b'"'),
                        b'\'' => i = skip_interpolated(b, i + 1),
                        _ => i += 1,
                    }
                }
            }
            _ => i += 1,
        }
    }
    b.len()
}

/// Index of the bracket closing the one at `open`.
fn close_of(m: &[u8], open: usize) -> Option<usize> {
    let (o, c) = match m[open] { b'{' => (b'{', b'}'), b'(' => (b'(', b')'), b'<' => (b'<', b'>'), _ => return None };
    let mut depth = 0usize;
    for i in open..m.len() {
        if m[i] == o { depth += 1; }
        // `->` inside type parameters is not a closing angle bracket.
        else if m[i] == c && !(c == b'>' && i > 0 && m[i - 1] == b'-') {
            depth -= 1;
            if depth == 0 { return Some(i); }
        }
    }
    None
}

fn ws(m: &[u8], mut i: usize) -> usize {
    while i < m.len() && m[i].is_ascii_whitespace() { i += 1; }
    i
}

/// Skips one type (`a.B<C> -> {x:Int}`), returning the index after it.
fn skip_type(m: &[u8], mut i: usize) -> Option<usize> {
    loop {
        i = ws(m, i);
        match *m.get(i)? {
            b'{' | b'(' => i = close_of(m, i)? + 1,
            _ => {
                while i < m.len() && (m[i].is_ascii_alphanumeric() || m[i] == b'_' || m[i] == b'.') { i += 1; }
                let j = ws(m, i);
                if m.get(j) == Some(&b'<') { i = close_of(m, j)? + 1; }
            }
        }
        let j = ws(m, i);
        if m.get(j..j + 2) == Some(b"->") { i = j + 2; } else { return Some(i); }
    }
}

struct Found { func: Func, body: Range<usize>, strippable: bool }

static PACKAGE: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"(?m)^\s*package\s+([\w.]+)\s*;").unwrap());
static CLASS: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\bclass\s+(\w+)").unwrap());
static FUNCTION: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\bfunction\s+(\w+)").unwrap());

fn parse(file: &Path, src: &str) -> Vec<Found> {
    let m = mask(src);
    let text = String::from_utf8_lossy(&m);
    // Masking blanks whole tokens, so non-ASCII only survives in code; offsets must stay aligned.
    if text.len() != m.len() { return vec![]; }
    let pkg = PACKAGE.captures(&text).map(|c| c[1].to_string()).unwrap_or_default();
    let stem = file.file_stem().and_then(|s| s.to_str()).unwrap_or_default();
    let mut out = Vec::new();
    for class in CLASS.captures_iter(&text) {
        let cname = &class[1];
        let Some(open) = text[class.get(0).unwrap().end()..].find('{').map(|p| p + class.get(0).unwrap().end()) else { continue };
        let Some(end) = close_of(&m, open) else { continue };
        let mut prefix: Vec<&str> = pkg.split('.').filter(|s| !s.is_empty()).collect();
        let module = format!("_{stem}");
        // Only private secondary types are mangled under `_Module` in the bytecode.
        let head = &text[..class.get(0).unwrap().start()];
        let decl = head.rfind(['}', ';', '{']).map_or(head, |p| &head[p + 1..]);
        if cname != stem && decl.split_whitespace().any(|w| w == "private") { prefix.push(&module); }
        let (mut depth, mut seen) = (0i32, open + 1);
        for f in FUNCTION.captures_iter(&text[..end]) {
            let kw = f.get(0).unwrap();
            if kw.start() <= open { continue; }
            for &c in &m[seen..kw.start()] { depth += (c == b'{') as i32 - (c == b'}') as i32; }
            seen = kw.start();
            if depth != 0 { continue; } // local function, not a method
            let mname = &f[1];
            let mods_start = m[open..kw.start()].iter().rposition(|&c| matches!(c, b';' | b'{' | b'}')).map_or(open, |p| open + p);
            let mods: Vec<&str> = text[mods_start..kw.start()].split_whitespace().collect();
            let mut i = ws(&m, kw.end());
            if m.get(i) == Some(&b'<') { let Some(c) = close_of(&m, i) else { continue }; i = ws(&m, c + 1); }
            if m.get(i) != Some(&b'(') { continue; }
            let Some(params) = close_of(&m, i) else { continue };
            i = ws(&m, params + 1);
            let typed = m.get(i) == Some(&b':');
            if typed { let Some(j) = skip_type(&m, i + 1) else { continue }; i = ws(&m, j); }
            if m.get(i) != Some(&b'{') { continue; } // expression body or declaration
            let Some(close) = close_of(&m, i) else { continue };
            let ctor = mname == "new";
            let class_part = if ctor || mods.contains(&"static") { format!("${cname}") } else { cname.to_string() };
            let mut parts = prefix.clone();
            parts.push(&class_part);
            parts.push(if ctor { "__constructor__" } else { mname });
            out.push(Found {
                func: Func {
                    name: parts.join("."),
                    file: file.to_path_buf(),
                    // Inlined bodies land in callers; inferred return types leak into callers.
                    exclusive: mods.contains(&"inline") || (!typed && !ctor),
                },
                body: i..close + 1,
                // Inlined and macro bodies are compiled into their users, inferred return types come
                // from the body, and constructors must keep their `super` call.
                strippable: !ctor && typed && !mods.contains(&"inline") && !mods.contains(&"macro"),
            });
        }
    }
    out
}

/// Span of `name`'s body (braces included) in `src`. None if absent or ambiguous (`#if` twins).
pub fn body_span(file: &Path, src: &str, name: &str) -> Option<Range<usize>> {
    let mut hits = parse(file, src).into_iter().filter(|f| f.func.name == name);
    let first = hits.next()?;
    hits.next().is_none().then_some(first.body)
}

/// `src` with every body that no other function's bytecode depends on replaced by `throw null`,
/// except those named in `keep`. Line numbers are preserved, so compile errors still point at
/// the right place. Such a tree compiles the kept functions as the full one does, only faster.
pub fn strip(file: &Path, src: &str, keep: &HashSet<&str>) -> String {
    let (mut out, mut last) = (String::with_capacity(src.len()), 0);
    for f in parse(file, src) {
        if !f.strippable || keep.contains(f.func.name.as_str()) { continue; }
        out.push_str(&src[last..f.body.start]);
        out.push_str("{ throw null; }");
        out.extend(src[f.body.clone()].matches('\n'));
        last = f.body.end;
    }
    out.push_str(&src[last..]);
    out
}

/// Rejects anything that is not exactly one brace-delimited block without compile-time code.
pub fn check_body(body: &str) -> Result<()> {
    let m = mask(body.trim());
    if m.first() != Some(&b'{') || close_of(&m, 0) != Some(m.len() - 1) {
        bail!("body must be exactly one balanced block: it starts with '{{' and ends with its matching '}}', with no signature");
    }
    let code = String::from_utf8_lossy(&m);
    if Regex::new(r"\bmacro\b|@:(build|autoBuild)\b").unwrap().is_match(&code) {
        bail!("macros are not allowed");
    }
    if code.matches("#if").count() != code.matches("#end").count() {
        bail!("unbalanced #if/#end");
    }
    Ok(())
}

/// The functions agents may work on: the game's own code, not the libraries under `src/vendor`.
pub fn index(root: &Path) -> Result<HashMap<String, Func>> {
    let mut all: HashMap<String, Func> = HashMap::new();
    let mut dup = Vec::new();
    let mut dirs = vec![root.join("src/game")];
    while let Some(dir) = dirs.pop() {
        for entry in std::fs::read_dir(dir)? {
            let path = entry?.path();
            if path.is_dir() {
                dirs.push(path);
            } else if path.extension().is_some_and(|e| e == "hx") {
                let rel = path.strip_prefix(root)?.to_path_buf();
                for f in parse(&rel, &std::fs::read_to_string(&path)?) {
                    if let Some(old) = all.insert(f.func.name.clone(), f.func) { dup.push(old.name); }
                }
            }
        }
    }
    for name in dup { all.remove(&name); }
    Ok(all)
}

#[cfg(test)]
mod tests {
    use super::*;
    const SRC: &str = r#"package en;
// function ghost() {
class Foo {
    var s = "function no() {";
    public static function a(x:Int):Int { var f = function(y) { return y; }; return f(x); }
    public inline function b():Void { }
    override function c(cb:Int->Void):{x:Int} { var q = '${"}"} {'; var r = ~/\}/g; return {x:1}; }
    public function new() { super(); }
    function d() return 1;
    function e(a:Array<Int->Void>) { }
}
class Pub { function p():Void {} }
private class Priv { function q():Void {} }
"#;
    #[test]
    fn names_and_spans() {
        let got: Vec<(String, bool)> = parse(Path::new("src/game/en/Foo.hx"), SRC).iter().map(|f| (f.func.name.clone(), f.func.exclusive)).collect();
        let want = [("en.$Foo.a", false), ("en.Foo.b", true), ("en.Foo.c", false), ("en.$Foo.__constructor__", false), ("en.Foo.e", true), ("en.Pub.p", false), ("en._Foo.Priv.q", false)];
        assert_eq!(got, want.map(|(n, x)| (n.to_string(), x)));
        let span = body_span(Path::new("src/game/en/Foo.hx"), SRC, "en.Foo.c").unwrap();
        assert!(SRC[span].ends_with("return {x:1}; }"));
    }
    #[test]
    fn strip_keeps_what_callers_need_and_line_numbers() {
        let src = "class Foo {\n    function gone():Int {\n        return 1;\n    }\n    function kept():Void {\n        gone();\n    }\n    inline function i():Int { return 2; }\n    function untyped() { return 3; }\n    public function new() { super(); }\n}\n";
        let out = strip(Path::new("src/game/Foo.hx"), src, &HashSet::from(["Foo.kept"]));
        assert_eq!(out, src.replace("{\n        return 1;\n    }", "{ throw null; }\n\n"));
    }
    #[test]
    fn body_validation() {
        assert!(check_body("{ return '}'; }").is_ok());
        assert!(check_body("{ } public function evil() { }").is_err());
        assert!(check_body("return 1;").is_err());
        assert!(check_body("{ macro 1; }").is_err());
    }
}
