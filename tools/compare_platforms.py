#!/usr/bin/env python3
"""Compare the Linux hlboot.dat against bytecode embedded in a Windows deadcells.exe.

Windows builds ship the HashLink bytecode inside the PE file; crashlink finds
the `HLB` header itself, so a `deadcells.exe` can be passed like a `.dat`.
This tool reports which functions exist on one platform only and which share a
name but differ in behaviour, so platform-specific code (DirectX vs OpenGL,
Windows-only natives, `#if` branches in the original source) can be
reconstructed with matching on both.

    uv run tools/compare_platforms.py --linux hlboot.dat \
        --a /path/deadcells.exe --b /path/deadcells_gl.exe --json out.json

Memory: each bytecode image plus its signature index is several GB; only one
comparison runs at a time and indexes are released between pairs.
"""
from __future__ import annotations

import argparse
import gc
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import diff_opcodes as D  # noqa: E402
from crashlink.core import Bytecode  # noqa: E402

def compare(a_path: Path, b_path: Path, name_filter=None) -> dict:
    a = Bytecode.from_path(str(a_path))
    b = Bytecode.from_path(str(b_path))
    res = D.compare_project(a, b, jobs=2, name_filter=name_filter)
    del a, b
    gc.collect()
    return res


def summarize(res: dict) -> dict:
    out = {"total": len(res), "matched": 0, "missing": 0, "partial": 0}
    for r in res.values():
        s = r["status"]
        if s in ("matched", "equivalent"):
            out["matched"] += 1
        elif s == "missing":
            out["missing"] += 1
        else:
            out["partial"] += 1
    return out


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--linux", default=str(D.ORIGINAL_HL))
    ap.add_argument("--a", required=True, help="first Windows exe or bytecode")
    ap.add_argument("--b", help="second Windows exe or bytecode (e.g. OpenGL variant)")
    ap.add_argument("--game-only", action="store_true")
    ap.add_argument("--json", help="write per-pair results here")
    args = ap.parse_args()

    linux = Path(args.linux)
    a = Path(args.a)
    b = Path(args.b) if args.b else None

    nf = None
    if args.game_only:
        game = D.game_top_level_names()
        nf = lambda n: D.is_game_function(n, game)  # noqa: E731

    pairs = [("linux_vs_a", linux, a)]
    if b:
        pairs += [("linux_vs_b", linux, b), ("a_vs_b", a, b)]

    report = {}
    for label, p1, p2 in pairs:
        print(f"== {label}: {p1.name} -> {p2.name}", flush=True)
        res = compare(p1, p2, nf)
        s = summarize(res)
        print("  ", s, flush=True)
        report[label] = {"summary": s, "functions": {
            n: {"status": r["status"], "score": r.get("score"),
                "orig_ops": r.get("orig_ops"), "recomp_ops": r.get("recomp_ops"),
                "equivalence": r.get("equivalence")}
            for n, r in res.items() if r["status"] not in ("matched",)}}
    if args.json:
        Path(args.json).write_text(json.dumps(report))
        print("wrote", args.json)


if __name__ == "__main__":
    main()
