#!/usr/bin/env python3
"""Whole-project mutation search over unmatched functions.

One full build compiles every function, so one round can try an alternative
form of *every* target function at once. Each round:

    gen    append mechanical variants (`foo__vN`, see tools/variants.py) to each
           target method, one per applicable operator
    prune  type-check (`haxe --no-output`) and drop variants that do not compile
    build  one guarded full build
    score  score every variant against the original on the score server
    apply  keep variants that are EXACT/EQUIVALENT, remove the rest

Operators (all type-preserving by intent; failures are pruned by the compiler):
    polarity  `a >= b` <-> `!(a < b)` (all comparisons, and each of the first 3)
    ifswap    `if (c) {A} else {B}` -> `if (!(c)) {B} else {A}` (all, and each of the first 3)
    castdrop  remove `cast ` (all, and each of the first 3)

    python tools/mutate.py run --worktree /tmp/w --names names.txt [--ops polarity,ifswap]

The worktree must be a checkout of this repo with deadcells/bin/hlboot.dat
buildable. `names.txt` lists `Class.method` (static: `$Class.method`).
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import variants as V  # noqa: E402

ENV = dict(
    os.environ,
    HAXE_STD_PATH="/home/nerd/code/dcDecomp/toolchain/haxe-4.0.5/std",
    HAXELIB_PATH="/home/nerd/code/DeadCellsDecomp/.haxe405-libs/haxelib",
    PATH="/home/nerd/code/dcDecomp/toolchain/haxe-4.0.5:" + os.environ["PATH"],
)
GUARD = "/home/nerd/code/DeadCellsDecomp/tools/haxe_guard.sh"
PY = sys.executable
CMP = {">=": "<", ">": "<=", "<=": ">", "<": ">="}
OPEN = {"(": ")", "[": "]", "{": "}"}
CLOSE = {")": "(", "]": "[", "}": "{"}


# --------------------------------------------------------------------------- operators
def _tokens(body: str):
    toks = list(V.tokens(body))
    stack, match = [], {}
    for i, t in enumerate(toks):
        if t.value in OPEN:
            stack.append(i)
        elif t.value in CLOSE and stack:
            j = stack.pop()
            match[i], match[j] = j, i
    return toks, match


def _comparisons(body: str):
    """[(op_start_tok, op_len_tok, op_str)] for plausible comparison operators."""
    toks, match = _tokens(body)
    out = []
    i = 0
    gdepth = 0  # inside a generic type argument list: `Foo<Bar, Baz<T>>`
    while i < len(toks):
        v = toks[i].value
        if gdepth and v in ("<", ">"):
            if not (v == ">" and i and toks[i - 1].value in ("-", "=")):  # `->` inside a function type
                gdepth += 1 if v == "<" else -1
            i += 1
            continue
        if v in ("<", ">"):
            prev = toks[i - 1].value if i else ""
            nxt = toks[i + 1].value if i + 1 < len(toks) else ""
            if prev in ("-", "=") and v == ">":  # -> and =>
                i += 1
                continue
            if v == "<" and prev[:1].isupper():  # generic type parameter
                gdepth = 1
                i += 1
                continue
            if nxt == v or prev == v:  # << >> >>>
                i += 1
                continue
            if nxt == "=" and toks[i + 1].start == toks[i].end:
                out.append((i, 2, v + "="))
                i += 2
                continue
            out.append((i, 1, v))
        i += 1
    return toks, match, out


def _operand_bounds(body, toks, match, k, width):
    """Character span of the left and right operand around operator tokens k..k+width."""
    def is_delim_left(j):
        v = toks[j].value
        if v in OPEN or v in (",", ";", "?", ":"):
            return True
        if v in ("->", "=>"):  # a lambda arrow starts the operand after it
            return True
        if v in ("return", "throw", "else", "case", "var"):  # a keyword starts the operand after it
            return True
        if v == "&" and j and toks[j - 1].value == "&":
            return True
        if v == "|" and j and toks[j - 1].value == "|":
            return True
        if v == "=" and not (j and toks[j - 1].value in ("=", "!", "<", ">")) and not (
                j + 1 < len(toks) and toks[j + 1].value == "="):
            return True
        return False

    j = k - 1
    while j >= 0:
        if toks[j].value == "}":  # the end of a block is the end of the previous statement
            break
        if toks[j].value in CLOSE:
            j = match.get(j, j) - 1
            continue
        if is_delim_left(j):
            break
        j -= 1
    left = toks[j + 1].start if j + 1 < k else None

    def is_delim_right(j):
        v = toks[j].value
        if v in CLOSE or v in (",", ";", "?", ":"):
            return True
        if v == "&" and j + 1 < len(toks) and toks[j + 1].value == "&":
            return True
        if v == "|" and j + 1 < len(toks) and toks[j + 1].value == "|":
            return True
        return False

    j = k + width
    while j < len(toks):
        if toks[j].value in OPEN:
            j = match.get(j, j) + 1
            continue
        if is_delim_right(j):
            break
        j += 1
    right_end = toks[j - 1].end if j - 1 >= k + width else None
    return left, right_end


def _balanced(body: str) -> bool:
    """Every bracket opened is closed by its own kind: a variant that is not cannot parse."""
    try:
        toks, match = _tokens(body)
    except ValueError:
        return False
    opens = sum(1 for t in toks if t.value in OPEN)
    closes = sum(1 for t in toks if t.value in CLOSE)
    return opens == closes and len(match) == 2 * opens


def _rewrite(body, edits):
    for a, b, text in sorted(edits, reverse=True):
        body = body[:a] + text + body[b:]
    return body


def op_polarity(body: str):
    try:
        toks, match, comps = _comparisons(body)
    except ValueError:
        return []
    edits = []
    for k, width, op in comps:
        left, right_end = _operand_bounds(body, toks, match, k, width)
        if left is None or right_end is None:
            continue
        l_txt = body[left:toks[k].start].strip()
        r_txt = body[toks[k + width - 1].end:right_end].strip()
        if not l_txt or not r_txt or l_txt.startswith("!"):
            continue
        edits.append((left, right_end, f"!({l_txt} {CMP[op]} {r_txt})"))
    # drop overlapping edits (keep the outermost/first)
    clean, last = [], -1
    for e in sorted(edits):
        if e[0] >= last:
            clean.append(e)
            last = e[1]
    res = []
    if clean:
        res.append(_rewrite(body, clean))
        if len(clean) > 1:
            for e in clean[:3]:
                res.append(_rewrite(body, [e]))
    return res


def op_ifswap(body: str):
    try:
        toks, match = _tokens(body)
    except ValueError:
        return []
    sites = []
    for i, t in enumerate(toks):
        if t.value != "if" or i + 1 >= len(toks) or toks[i + 1].value != "(":
            continue
        close_c = match.get(i + 1)
        if close_c is None or close_c + 1 >= len(toks) or toks[close_c + 1].value != "{":
            continue
        close_t = match.get(close_c + 1)
        if close_t is None or close_t + 2 >= len(toks):
            continue
        if toks[close_t + 1].value != "else" or toks[close_t + 2].value != "{":
            continue
        close_e = match.get(close_t + 2)
        if close_e is None:
            continue
        cond = body[toks[i + 1].end:toks[close_c].start].strip()
        inv = cond[1:].strip() if re.fullmatch(r"!\s*\(.*\)", cond, re.S) and match.get(
            next(j for j, tt in enumerate(toks) if tt.start > toks[i + 1].end and tt.value == "(")) else None
        new_cond = inv if inv is not None else f"!({cond})"
        then_b = body[toks[close_c + 1].start:toks[close_t].end]
        else_b = body[toks[close_t + 2].start:toks[close_e].end]
        sites.append((t.start, toks[close_e].end, f"if ({new_cond}) {else_b} else {then_b}"))
    clean, last = [], -1
    for e in sorted(sites):
        if e[0] >= last:
            clean.append(e)
            last = e[1]
    res = []
    if clean:
        res.append(_rewrite(body, clean))
        if len(clean) > 1:
            for e in clean[:3]:
                res.append(_rewrite(body, [e]))
    return res


def op_castdrop(body: str):
    spans = [m.span() for m in re.finditer(r"\bcast\s+(?=[\w(\[!-])", body)]
    if not spans:
        return []
    res = [_rewrite(body, [(a, b, "") for a, b in spans])]
    if len(spans) > 1:
        for a, b in spans[:3]:
            res.append(_rewrite(body, [(a, b, "")]))
    return res


LIT = re.compile(r"(?:false|true|null|-?\d+(?:\.\d+)?)$")


def _call_sites(body: str):
    """[(open_idx, close_idx, [(arg_start, arg_end)])] for every `name(args)` call with >= 1 argument."""
    out = []
    for m in re.finditer(r"[\w$]\(", body):
        po = m.end() - 1
        d, instr, k, cur, parts = 0, None, po, po + 1, []
        while k < len(body):
            c = body[k]
            if instr:
                if c == "\\":
                    k += 1
                elif c == instr:
                    instr = None
            elif c in "\"'":
                instr = c
            elif c in "([{":
                d += 1
            elif c in ")]}":
                d -= 1
                if d == 0:
                    parts.append((cur, k))
                    break
            elif c == "," and d == 1:
                parts.append((cur, k))
                cur = k + 1
            k += 1
        else:
            continue
        if parts and body[parts[0][0]:parts[0][1]].strip():
            out.append((po, k, parts))
    return out


def op_defargs(body: str):
    """Optional-argument forms: (a) drop trailing literal arguments, (b) turn literal arguments into `null`."""
    sites = _call_sites(body)
    drop, tonull = [], []
    for po, pc, parts in sites:
        n = len(parts)
        while n > 0 and LIT.match(body[parts[n - 1][0]:parts[n - 1][1]].strip()):
            n -= 1
        if n < len(parts):
            a = parts[n][0] if n == 0 else parts[n - 1][1]
            drop.append((a, parts[-1][1], ""))
        for a, b in parts:
            t = body[a:b].strip()
            if t in ("false", "true", "0", "0.0", "1.0") :
                off = body[a:b].index(t)
                tonull.append((a + off, a + off + len(t), "null"))
    res = []
    for group in (drop, tonull):
        if not group:
            continue
        res.append(_rewrite(body, group))
        if len(group) > 1:
            for e in group[:3]:
                res.append(_rewrite(body, [e]))
    return res


CLAMP = re.compile(r"var (\w+): (?:Float|Int) = \((\w+) ([<>]=?) ([\w.\-]+) \? \4 : \2\);")


def op_clamp(body: str):
    """`var V = (A > K ? K : A);` -> clamp A in place (`if (A > K) { A = K; }`) and use A for V; or keep V as a copy."""
    sites = list(CLAMP.finditer(body))
    if not sites:
        return []
    res = []
    inplace, copy = [], []
    for m in sites:
        v, a, op, k = m.group(1), m.group(2), m.group(3), m.group(4)
        inplace.append((m, "if (%s %s %s) { %s = %s; }" % (a, op, k, a, k), v, a))
        copy.append((m.start(), m.end(), "var %s: %s = %s; if (%s %s %s) { %s = %s; }" % (
            v, "Float" if "." in k else "Float", a, v, op, k, v, k)))
    def apply_inplace(items):
        out = body
        for m, text, v, a in sorted(items, key=lambda x: -x[0].start()):
            head, tail = out[:m.start()], out[m.end():]
            tail = re.sub(r"\b%s\b" % re.escape(v), a, tail)
            out = head + text + tail
        return out
    res.append(apply_inplace(inplace))
    for it in inplace[:3]:
        if len(inplace) > 1:
            res.append(apply_inplace([it]))
    return res


def op_nullarr(body: str):
    """`cast null` / `null` passed for an Array<Dynamic> slot -> `(null : Array<DynElem>)` (ArrayObj null, as in the original)."""
    spans = [m.span() for m in re.finditer(r"\bcast null\b", body)]
    if not spans:
        return []
    rep = "(null : Array<DynElem>)"
    res = [_rewrite(body, [(a, b, rep) for a, b in spans])]
    if len(spans) > 1:
        for a, b in spans[:4]:
            res.append(_rewrite(body, [(a, b, rep)]))
    return res


TEMP = re.compile(r"var\d+")
SIMPLE = re.compile(r"[\w.]+(\([^()]*\))?|\d+(\.\d+)?|\"[^\"]*\"")


def _inline_sites(body: str):
    """[(decl_start, decl_end, use_start, use_end, text)] for single-use decompiler temporaries
    (`var var12: T = expr;` used once later): the declaration goes and `expr` replaces the use."""
    try:
        toks, match = _tokens(body)
    except ValueError:
        return []
    sites = []
    for i, t in enumerate(toks):
        if t.value != "var" or i + 1 >= len(toks) or not TEMP.fullmatch(toks[i + 1].value):
            continue
        name = toks[i + 1].value
        eq = semi = None
        j = i + 2
        while j < len(toks):
            v = toks[j].value
            if v in OPEN:
                j = match.get(j, j) + 1
                continue
            if v == ";":
                semi = j
                break
            glued = toks[j - 1].value in ("=", "!", "<", ">") and toks[j - 1].end == toks[j].start  # `>=` `==`
            if eq is None and v == "=" and not glued and not (j + 1 < len(toks) and toks[j + 1].value == "="):
                eq = j
            j += 1
        if eq is None or semi is None:
            continue
        expr = body[toks[eq].end:toks[semi].start].strip()
        if not expr or "{" in expr:
            continue
        uses = [k for k in range(len(toks)) if toks[k].value == name and k != i + 1]
        if len(uses) != 1 or uses[0] < semi:
            continue
        k = uses[0]
        nxt = toks[k + 1].value if k + 1 < len(toks) else ""
        nxt2 = toks[k + 2].value if k + 2 < len(toks) else ""
        if (nxt == "=" and nxt2 != "=") or (nxt in ("+", "-") and nxt2 == nxt) or toks[k - 1].value == ".":
            continue
        text = expr if SIMPLE.fullmatch(expr) else f"({expr})"
        sites.append((toks[i].start, toks[semi].end, toks[k].start, toks[k].end, text))
    return sites


def op_inline(body: str):
    def once(b, only=None):
        sites = _inline_sites(b)
        if only is not None:
            sites = sites[only:only + 1]
        chosen, spans = [], []
        for ds, de, us, ue, text in sites:
            # overlaps an edit already chosen (a chain of temporaries): leave it for the next pass
            if any(ds < z and a < de or us < z and a < ue for a, z in spans):
                continue
            chosen += [(ds, de, ""), (us, ue, text)]
            spans += [(ds, de), (us, ue)]
        return _rewrite(b, chosen) if chosen else None

    res, b = [], body
    for _ in range(4):  # a temporary used by another temporary's initializer needs a further pass
        nb = once(b)
        if nb is None or nb == b:
            break
        b = nb
    if b != body:
        res.append(b)
    n = len(_inline_sites(body))
    if n > 1:
        for s in range(min(3, n)):
            one = once(body, only=s)
            if one and one != body:
                res.append(one)
    return res


OPERATORS = {"nullarr": op_nullarr, "defargs": op_defargs, "clamp": op_clamp, "polarity": op_polarity, "ifswap": op_ifswap, "castdrop": op_castdrop, "inline": op_inline}


# --------------------------------------------------------------------------- project plumbing
def class_files(src: Path) -> dict[tuple[str, str], Path]:
    idx = {}
    pkg_re = re.compile(r"^package\s+([\w.]*)\s*;", re.M)
    cls_re = re.compile(r"^(?:@[^\n]*\n)*\s*(?:private\s+|final\s+|extern\s+)*class\s+(\w+)", re.M)
    for f in src.rglob("*.hx"):
        text = f.read_text(errors="ignore")
        m = pkg_re.search(text)
        pkg = m.group(1) if m else ""
        for c in cls_re.finditer(text):
            idx.setdefault((pkg, c.group(1)), f)
    return idx


def split_name(name: str):
    static = "$" in name
    owner, _, method = name.replace("$", "").rpartition(".")
    pkg, _, cls = owner.rpartition(".")
    return pkg, cls, method, static


def cmd_gen(wt: Path, names: list[str], ops: list[str], state_path: Path) -> None:
    V.SOURCE = wt / "deadcells" / "src"
    idx = class_files(V.SOURCE / "game")
    by_file: dict[Path, list[tuple[str, str, str, bool]]] = defaultdict(list)
    skipped = 0
    for n in names:
        pkg, cls, meth, static = split_name(n)
        f = idx.get((pkg, cls))
        if f is None or meth in ("__constructor__", "new") or "__" in meth.replace("__v", ""):
            skipped += 1
            continue
        by_file[f].append((n, cls, meth, static))
    state = {}
    nvar = 0
    for f, items in by_file.items():
        text = V.load(f)
        try:
            source = V.Source(text)
        except ValueError:
            skipped += len(items)
            continue
        for n, cls_name, meth, static in items:
            try:
                source = V.Source(text)
                cls, method = source.target(cls_name, meth, static)
            except Exception:
                skipped += 1
                continue
            body = text[method.body_start:method.end]
            alts = []
            for op in ops:
                for b in OPERATORS[op](body):
                    if b != body and b not in alts and _balanced(b):
                        alts.append(b)
            for b in alts[:8]:
                try:
                    source = V.Source(text)
                    cls, method = source.target(cls_name, meth, static)
                    text, vname = V.add_variant(source, cls, method, b)
                except Exception:
                    continue
                state.setdefault(n, []).append(vname)
                nvar += 1
        V.save(f, text)
    state_path.write_text(json.dumps({"files": {}, "names": state}))
    print(f"gen: {nvar} variants for {len(state)} functions ({skipped} skipped)")


def run_haxe(wt: Path, extra: list[str]) -> str:
    r = subprocess.run([GUARD, "haxe", "build.opengl.hxml", *extra], cwd=wt / "deadcells", env=ENV,
                       capture_output=True, text=True)
    return r.stdout + r.stderr


def variant_spans(wt: Path):
    """{(file, variant name): (start_line, end_line)} for every __vN method."""
    V.SOURCE = wt / "deadcells" / "src"
    spans = {}
    for f in V.SOURCE.rglob("*.hx"):
        text = V.load(f)
        if "__v" not in text:
            continue
        try:
            source = V.Source(text)
        except ValueError:
            continue
        for cls in source.classes:
            for m in cls.methods:
                if V.VARIANT.fullmatch(m.name):
                    a = text.count("\n", 0, m.header) + 1
                    b = text.count("\n", 0, m.end) + 1
                    spans[(f, cls.name, m.name)] = (a, b)
    return spans


def cmd_prune(wt: Path, rounds: int = 30) -> None:
    V.SOURCE = wt / "deadcells" / "src"
    for r in range(rounds):
        out = run_haxe(wt, ["--no-output"])
        errs = re.findall(r"^(src/[^:\s]+\.hx):(\d+):", out, re.M)
        if not errs:
            print(f"prune: clean after {r} rounds")
            return
        spans = variant_spans(wt)
        doomed, unexplained = set(), 0
        for path, line in errs:
            fpath = (wt / "deadcells" / path)
            line = int(line)
            hit = [k for k, (a, b) in spans.items() if k[0] == fpath and a <= line <= b]
            if hit:
                doomed.update(hit)
            else:
                unexplained += 1
        if not doomed:
            print("prune: errors outside variants, aborting:\n" + "\n".join(out.splitlines()[:10]))
            sys.exit(3)
        by_file = defaultdict(list)
        for f, cls_name, vname in doomed:
            by_file[f].append((cls_name, vname))
        for f, items in by_file.items():
            text = V.load(f)
            source = V.Source(text)
            edits = []
            for cls in source.classes:
                for m in cls.methods:
                    if (cls.name, m.name) in items:
                        edits.append(source.remove(m))
            V.save(f, source.rewrite(edits))
        print(f"prune round {r + 1}: removed {len(doomed)} failing variants ({unexplained} unexplained errors)")
    print("prune: gave up after max rounds")


def cmd_build(wt: Path) -> None:
    out = run_haxe(wt, [])
    errs = [l for l in out.splitlines() if re.match(r"src/.*:\d+:", l)]
    print("build:", "OK" if not errs else f"{len(errs)} errors, first: {errs[0]}")
    if errs:
        sys.exit(3)


BEST = re.compile(r"BEST: (\S+) <- (\S+): ([\d.]+)% (EXACT|EQUIVALENT|DIFFERENT)")


def cmd_score(wt: Path, state_path: Path) -> dict:
    state = json.loads(state_path.read_text())["names"]
    names = sorted(state)
    hl = wt / "deadcells" / "bin" / "hlboot.dat"
    winners = {}
    for i in range(0, len(names), 100):
        r = subprocess.run([PY, str(Path(__file__).with_name("score_fast.py")), "--hl", str(hl), "--variants",
                            *names[i:i + 100]], capture_output=True, text=True,
                           env=dict(os.environ, PYTHONPATH="/home/nerd/code/crashlink"))
        for line in r.stdout.splitlines():
            m = BEST.match(line)
            if m and m[4] in ("EXACT", "EQUIVALENT"):
                winners[m[1]] = m[2]
    print(f"score: {len(winners)} winners of {len(names)} functions")
    state_path.with_suffix(".winners.json").write_text(json.dumps(winners))
    return winners


def cmd_apply(wt: Path, winners: dict) -> None:
    V.SOURCE = wt / "deadcells" / "src"
    idx = class_files(V.SOURCE / "game")
    applied = 0
    for n, vname in winners.items():
        pkg, cls_name, meth, static = split_name(n)
        f = idx.get((pkg, cls_name))
        if f is None:
            continue
        text = V.load(f)
        source = V.Source(text)
        cls, method = source.target(cls_name, meth, static)
        version = vname.rsplit("__", 1)[1]
        V.save(f, V.apply_variant(source, cls, method, version))
        applied += 1
    print(f"apply: {applied} winners applied")
    # In-process, so it cleans THIS worktree: run as a script, variants.py works on the repo it lives in
    # (the main one), which left every losing variant in the worktree and in any patch taken from it.
    V.SOURCE = wt / "deadcells" / "src"
    V.main(["clean"])


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("cmd", choices=["gen", "prune", "build", "score", "apply", "run"])
    ap.add_argument("--worktree", required=True)
    ap.add_argument("--names")
    ap.add_argument("--ops", default=",".join(OPERATORS))
    ap.add_argument("--state", default="/tmp/mutate-state.json")
    a = ap.parse_args()
    wt = Path(a.worktree)
    state = Path(a.state)
    names = [l.strip() for l in open(a.names)] if a.names else []
    ops = a.ops.split(",")
    if a.cmd in ("gen", "run"):
        cmd_gen(wt, names, ops, state)
    if a.cmd in ("prune", "run"):
        cmd_prune(wt)
    if a.cmd in ("build", "run"):
        cmd_build(wt)
    if a.cmd in ("score", "run"):
        winners = cmd_score(wt, state)
    if a.cmd == "apply":
        winners = json.loads(state.with_suffix(".winners.json").read_text())
    if a.cmd in ("apply", "run"):
        cmd_apply(wt, winners)


if __name__ == "__main__":
    main()
