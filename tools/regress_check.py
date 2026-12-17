#!/usr/bin/env python3
"""Per-file win/regression report for a worktree's uncommitted edits.

For every edited .hx file in WORKTREE, scores every function of the classes in
that file against the shared score server and compares with a baseline JSON
(name -> status/score, as written by `tools/diff_opcodes.py --json`).

    PYTHONPATH=/home/nerd/code/crashlink .venv/bin/python \
        /home/nerd/code/DeadCellsDecomp/tools/regress_check.py /tmp/s12-07

Output: one line per edited file (wins / regressions), the names involved, a
`REVERT?` hint for any file whose regressions outnumber its wins, and totals.
Exit status 2 when the build in WORKTREE is older than an edited file.
"""
import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOOD = ("EXACT", "EQUIVALENT")


def norm(name: str) -> str:
    return name.replace("$", "")


def edited_files(wt: Path) -> list[str]:
    out = subprocess.run(["git", "-C", str(wt), "status", "--short"], capture_output=True, text=True).stdout
    files = []
    for line in out.splitlines():
        if line.startswith("??") or not line.endswith(".hx"):
            continue
        path = line[3:]
        if re.match(r"deadcells/src/(game|vendor|windows)/", path):
            files.append(path)
    return files


def prefixes(path: str) -> tuple[str, str]:
    """('en.Hero', 'en._Hero') style prefixes for a file's classes."""
    rel = re.sub(r"^deadcells/src/(game|vendor|windows)/", "", path)[:-3]
    parts = rel.split("/")
    pkg, cls = ".".join(parts[:-1]), parts[-1]
    dot = pkg + "." if pkg else ""
    return dot + cls + ".", dot + "_" + cls + "."


def score(hl: Path, names: list[str]) -> dict[str, tuple[float, str]]:
    res: dict[str, tuple[float, str]] = {}
    py = sys.executable
    for i in range(0, len(names), 150):
        out = subprocess.run(
            [py, str(ROOT / "tools" / "score_fast.py"), "--hl", str(hl), *names[i : i + 150]],
            capture_output=True,
            text=True,
            cwd=ROOT,
        ).stdout
        for line in out.splitlines():
            m = re.match(r"(.+?): ([\d.]+)% (EXACT|EQUIVALENT|DIFFERENT|MISSING\S*)", line)
            if m:
                res[m.group(1)] = (float(m.group(2)), m.group(3))
    return res


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("worktree")
    ap.add_argument("--base", default="/tmp/diff-wave12.json")
    ap.add_argument("--hl", help="default: <worktree>/deadcells/bin/hlboot.dat")
    args = ap.parse_args()

    wt = Path(args.worktree)
    hl = Path(args.hl) if args.hl else wt / "deadcells" / "bin" / "hlboot.dat"
    base = json.load(open(args.base))
    is_ok = lambda r: r["status"] in ("matched", "equivalent")
    files = edited_files(wt)
    if not files:
        print("no edited .hx files")
        return
    if not hl.exists():
        raise SystemExit(f"{hl} missing: build first")
    stale = [f for f in files if (wt / f).stat().st_mtime > hl.stat().st_mtime]
    if stale:
        print("WARNING: build is older than edits to:", ", ".join(stale))

    tot_w = tot_r = 0
    for f in files:
        p1, p2 = prefixes(f)
        names = [n for n in base if norm(n).startswith(p1) or norm(n).startswith(p2)]
        res = score(hl, names)
        wins = [n for n in names if n in res and res[n][1] in GOOD and not is_ok(base[n])]
        regs = [n for n in names if n in res and res[n][1] not in GOOD and is_ok(base[n])]
        tot_w += len(wins)
        tot_r += len(regs)
        flag = "  REVERT? (git checkout -- %s)" % f if len(regs) > len(wins) else ""
        print(f"{f}: scored {len(res)}/{len(names)} wins={len(wins)} regressions={len(regs)}{flag}")
        for n in wins[:6]:
            print(f"    + {n}")
        for n in regs[:6]:
            print(f"    - {n}  ({res[n][0]:.1f}% {res[n][1]})")
    print(f"TOTAL wins={tot_w} regressions={tot_r}")
    sys.exit(2 if stale else 0)


if __name__ == "__main__":
    main()
