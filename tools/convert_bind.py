#!/usr/bin/env python3
"""
Convert decompiler-synthesized closure bindings into real Haxe lambdas.

The decompiler emits an explicit capture-context enum plus a static helper:

    enum __ClosureCtx_123 { Ctx(a:Int, b:String); }
    static function __anon_456(ctx:__ClosureCtx_123, x:Int): Void { ... }
    (__anon_456).bind(__ClosureCtx_123.Ctx(a, b), _)

Haxe compiles an explicit enum construction with `MakeEnum`, while a real
lambda capturing the same variables compiles to `EnumAlloc` + `SetEnumField` +
`InstanceClosure`. The two are semantically equivalent but not byte-identical,
so the enclosing functions never match until the helper is lowered back to a
lambda.

This codemod rewrites the `.bind(__ClosureCtx_*.Ctx(...), _...)` call sites to
`(p1: T1, ...) -> __anon_N(Ctx(...), p1, ...)`; the solver then inlines the
helper and emits the original closure encoding. It only rewrites helpers whose
first parameter is exactly a `__ClosureCtx_*` type and whose remaining
parameters are annotated; other sites are reported and left untouched.

Usage:
    python tools/convert_bind.py --root deadcells/src/game/en/inter --dry-run
    python tools/convert_bind.py --root deadcells/src/game/level
"""

import argparse
import re
from pathlib import Path


def split_top(s: str) -> list[str]:
    parts, last, depth = [], 0, 0
    for i, c in enumerate(s):
        if c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
        elif c == "," and depth == 0:
            parts.append(s[last:i])
            last = i + 1
    parts.append(s[last:])
    return parts


def find_matching(s: str, start: int) -> int:
    """`start` indexes '('; return the index of the matching ')'."""
    depth = 0
    for i in range(start, len(s)):
        c = s[i]
        if c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                return i
    raise ValueError("unbalanced parentheses")


def parse_helpers(text: str) -> dict[str, list[tuple[str, str]]]:
    helpers = {}
    for m in re.finditer(r"function\s+(__anon_\d+)\s*\(", text):
        name = m.group(1)
        pstart = text.index("(", m.end() - 1)
        pend = find_matching(text, pstart)
        inner = text[pstart + 1 : pend]
        params = [p.strip() for p in split_top(inner)]
        rest = []
        ok = True
        for p in params[1:]:
            mm = re.match(r"([A-Za-z_]\w*)\s*:\s*(.+)$", p, re.S)
            if not mm:
                ok = False
                break
            rest.append((mm.group(1), mm.group(2).strip()))
        if ok and params and re.match(r"[A-Za-z_]\w*\s*:\s*__ClosureCtx_\w+$", params[0].strip()):
            helpers[name] = rest
    return helpers


def convert(text: str, helpers: dict[str, list[tuple[str, str]]]):
    out, pos, count = [], 0, 0
    skipped = []
    pat = re.compile(r"\((__anon_\d+)\)\.bind\(")
    for m in pat.finditer(text):
        if m.start() < pos:
            continue
        name = m.group(1)
        bstart = text.index("(", m.end() - 1)
        bend = find_matching(text, bstart)
        args = [a.strip() for a in split_top(text[bstart + 1 : bend])]
        if not args or not args[0].startswith("__ClosureCtx_"):
            continue
        nph = len(args) - 1
        if any(a != "_" for a in args[1:]):
            skipped.append((name, "non-placeholder"))
            continue
        if name not in helpers:
            skipped.append((name, "no helper"))
            continue
        params = helpers[name]
        if len(params) != nph:
            skipped.append((name, f"arity {len(params)} vs {nph}"))
            continue
        ctxexpr = args[0]
        if nph:
            fresh = []
            for i in range(len(params)):
                fn = f"__lam{i}"
                while fn in ctxexpr:
                    fn += "_x"
                fresh.append(fn)
            plist = ", ".join(f"{fn}: {pt}" for fn, (_, pt) in zip(fresh, params))
            pnames = ", ".join(fresh)
            repl = f"({plist}) -> {name}({ctxexpr}, {pnames})"
        else:
            repl = f"() -> {name}({ctxexpr})"
        out.append(text[pos : m.start()])
        out.append(repl)
        pos = bend + 1
        count += 1
    out.append(text[pos:])
    return "".join(out), count, skipped


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--root", required=True, help="directory to rewrite in place")
    parser.add_argument("--dry-run", action="store_true", help="report sites without writing files")
    args = parser.parse_args()

    root = Path(args.root)
    total = 0
    for path in sorted(root.rglob("*.hx")):
        text = path.read_text()
        if ".bind(" not in text or "__ClosureCtx_" not in text:
            continue
        helpers = parse_helpers(text)
        new, count, skipped = convert(text, helpers)
        if count:
            total += count
            print(f"{path}: {count}")
            for name, reason in skipped:
                print(f"  skip {name}: {reason}")
            if not args.dry_run:
                path.write_text(new)
    print(f"{'would convert' if args.dry_run else 'converted'} {total} closure site(s)")


if __name__ == "__main__":
    main()
