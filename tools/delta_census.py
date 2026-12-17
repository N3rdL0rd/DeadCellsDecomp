#!/usr/bin/env python3
"""Cluster the unmatched functions by what differs, so one fix can be applied across many of them.

For every partial function below a score, diff the opcode-name sequences of the original and the
rebuilt image (registers and constants ignored) and record which ops are inserted and deleted.
Functions are then grouped by their dominant change, e.g. `+SafeCast`, `-NullCheck`, `+Mov`.

    uv run tools/delta_census.py --diff /tmp/diff.json --recompiled deadcells/bin/hlboot.dat \\
        --max-score 0.6 --out /tmp/census.json

Loads two images in this one process (~3.5 GB); it never calls the signature code and drops nothing
it still needs, so memory is flat. Output: per-function record and an aggregate table.
"""
from __future__ import annotations

import argparse
import difflib
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
from crashlink.core import Bytecode, SearchIndex  # noqa: E402
from diff_opcodes import func_asm_lines  # noqa: E402


REG = re.compile(r"\br\d+\b")
JUMP = re.compile(r"^(J\w+\.)(.*?)(\. -?\d+)$")


def normalise(line: str) -> str:
    """The line with register numbers and jump offsets removed, so the same operation compares equal."""
    line = REG.sub("_", line)
    return JUMP.sub(r"\1\2. #", line)


def opnames(code, func):
    return [line.split(".", 1)[0] for line in func_asm_lines(code, func)]


def line_delta(a_lines, b_lines):
    """(deleted, inserted) lists of normalised lines between two functions."""
    a = [normalise(x) for x in a_lines]
    b = [normalise(x) for x in b_lines]
    sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
    dele, ins = [], []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag != "equal":
            dele += a[i1:i2]
            ins += b[j1:j2]
    return dele, ins


def delta(a, b):
    """Counter of ('+'|'-', op) between two opcode-name sequences, and the number of changed ops."""
    sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
    c = Counter()
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        for op in a[i1:i2]:
            c[("-", op)] += 1
        for op in b[j1:j2]:
            c[("+", op)] += 1
    return c


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--diff", required=True, help="diff_opcodes.py --json output")
    ap.add_argument("--original", default=str(ROOT / "hlboot.dat"))
    ap.add_argument("--recompiled", default=str(ROOT / "deadcells" / "bin" / "hlboot.dat"))
    ap.add_argument("--max-score", type=float, default=0.6)
    ap.add_argument("--min-score", type=float, default=0.0)
    ap.add_argument("--out", required=True)
    ap.add_argument("--lines", action="store_true",
                    help="also tally the normalised lines inserted/deleted across functions")
    a = ap.parse_args()

    rows = json.load(open(a.diff))
    names = [n for n, r in rows.items() if r["status"] == "partial" and a.min_score <= r["score"] < a.max_score]
    print(f"{len(names)} functions", file=sys.stderr, flush=True)
    orig = Bytecode.from_path(a.original)
    oidx = SearchIndex.build(orig)
    rec = Bytecode.from_path(a.recompiled)
    ridx = SearchIndex.build(rec)

    out = {}
    for i, name in enumerate(names):
        of, rf = oidx._full.get(name), ridx._full.get(name)
        if not of or not rf:
            continue
        a_lines, b_lines = func_asm_lines(orig, of[0]), func_asm_lines(rec, rf[0])
        a_ops, b_ops = [x.split(".", 1)[0] for x in a_lines], [x.split(".", 1)[0] for x in b_lines]
        d = delta(a_ops, b_ops)
        changed = sum(d.values())
        out[name] = {
            "score": rows[name]["score"], "orig_ops": len(a_ops), "recomp_ops": len(b_ops),
            "changed": changed, "delta": {f"{s}{op}": n for (s, op), n in d.most_common(6)},
        }
        if a.lines:
            dele, ins = line_delta(a_lines, b_lines)
            out[name]["del"] = sorted(set(dele))
            out[name]["ins"] = sorted(set(ins))
        if i % 500 == 0:
            print(f"  {i}/{len(names)}", file=sys.stderr, flush=True)
    json.dump(out, open(a.out, "w"))

    # aggregate: how many functions each change appears in, and by dominant change
    appears, dominant = Counter(), Counter()
    for r in out.values():
        for k in r["delta"]:
            appears[k] += 1
        if r["delta"]:
            dominant[next(iter(r["delta"]))] += 1
    print("\nchange present in N functions:")
    for k, n in appears.most_common(25):
        print(f"  {n:5d}  {k}")
    print("\ndominant change (largest delta) per function:")
    for k, n in dominant.most_common(25):
        print(f"  {n:5d}  {k}")
    small = sum(1 for r in out.values() if r["changed"] <= 6)
    print(f"\nfunctions whose whole difference is <= 6 ops: {small} of {len(out)}")
    if a.lines:
        boring = {"Label", "JAlways. #", "Mov. _. _", "Ret. _"}
        for key, title in (("ins", "inserted by the rebuild"), ("del", "missing from the rebuild")):
            tally, first = Counter(), {}
            for n, r in out.items():
                for line in r[key]:
                    if line not in boring:
                        tally[line] += 1
                        first.setdefault(line, n)
            print(f"\nlines {title}, in N functions:")
            for line, n in tally.most_common(30):
                print(f"  {n:5d}  {line[:70]:70s} e.g. {first[line]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
