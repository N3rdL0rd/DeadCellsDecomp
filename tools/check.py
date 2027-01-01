#!/usr/bin/env python3
"""Build the game and report matching regressions against a saved baseline.

    uv run tools/check.py --save      # record the current tree as the baseline
    uv run tools/check.py             # build and compare with it
    uv run tools/check.py --windows   # also check the Windows flavour

Linux is scored against ./hlboot.dat. The Windows flavour is scored against
./hlboot-windows.dat when present; without it, the new image is compared with
the baseline's image, which catches any change in behaviour or opcodes.

Where there is an original, static fields and shaders are compared with it too
(see static_diff.py).

Exits 1 on a build failure, when a function that was equivalent no longer is, or
when a static field or shader differs from the original.
Needs hlbc-score (see rust_compare.py).
"""

import argparse
import collections
import json
import shutil
import subprocess
import sys

from rust_compare import ORIGINAL_HL, ROOT, compare
from static_diff import compare as compare_statics

DEADCELLS = ROOT / "deadcells"
BASELINE = DEADCELLS / "bin" / "check"
OK = ("matched", "equivalent")
TARGETS = {
    "linux": ("build.opengl.hxml", DEADCELLS / "bin" / "hlboot.dat", ORIGINAL_HL),
    "windows": ("build.windows.hxml", DEADCELLS / "bin" / "windows" / "hlboot.dat", ROOT / "hlboot-windows.dat"),
}


def build(hxml: str, extra: list[str]) -> None:
    haxe = ROOT / ".haxe-4.0.5" / "haxe"
    command = [str(haxe) if haxe.exists() else "haxe", hxml, *extra]
    result = subprocess.run(command, cwd=DEADCELLS, capture_output=True, text=True)
    if result.returncode:
        errors = [line for line in (result.stderr + result.stdout).splitlines() if " : Warning : " not in line]
        sys.exit(f"{hxml}: build failed\n" + "\n".join(errors[:40]))


def listing(title: str, names: list[str], limit: int) -> None:
    if names:
        print(f"  {title}: {len(names)}")
        for name in names[:limit]:
            print(f"    {name}")


def check(target: str, save: bool, limit: int, defines: list[str]) -> bool:
    hxml, image, original = TARGETS[target]
    build(hxml, [arg for name in defines for arg in ("-D", name)])
    status_file = BASELINE / f"{target}.json"
    image_copy = BASELINE / f"{target}.dat"

    scored = original.exists()
    if not scored:
        if not image_copy.exists():
            if not save:
                sys.exit(f"{target}: no original bytecode and no baseline; run with --save first")
            BASELINE.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(image, image_copy)
        original = image_copy
    results = compare(original, image, game_only=scored)
    statuses = {name: result["status"] for name, result in results.items()}
    counts = collections.Counter(statuses.values())
    against = "the original" if scored else "the baseline image"
    print(f"{target} vs {against}: " + ", ".join(f"{counts[k]} {k}" for k in ("matched", "equivalent", "partial", "missing")))

    if save:
        BASELINE.mkdir(parents=True, exist_ok=True)
        status_file.write_text(json.dumps(statuses, sort_keys=True))
        shutil.copyfile(image, image_copy)
        print(f"  saved baseline to {status_file.relative_to(ROOT)}")
        return True
    if not status_file.exists():
        sys.exit(f"{target}: no baseline; run with --save first")

    # Without an original this is the baseline image compared with itself, which
    # is not all matches: a few names are ambiguous to the scorer.
    before = json.loads(status_file.read_text())
    broken = sorted(n for n, s in before.items() if s in OK and statuses.get(n) not in OK)
    listing("no longer equivalent", broken, limit)
    listing("no longer byte-identical", sorted(n for n, s in before.items() if s == "matched" and statuses.get(n) == "equivalent"), limit)
    if scored:
        listing("newly equivalent", sorted(n for n, s in statuses.items() if s in OK and before.get(n) not in OK), limit)
        listing("newly byte-identical", sorted(n for n, s in statuses.items() if s == "matched" and before.get(n) == "equivalent"), limit)
        fields, shaders = compare_statics(original, image, windows=target == "windows")
        listing("static fields differing from the original", [key for key, _, _ in fields], limit)
        listing("shaders differing from the original", shaders, limit)
        return not (broken or fields or shaders)
    return not broken


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--save", action="store_true", help="record the result as the baseline")
    parser.add_argument("--windows", action="store_true", help="also check the Windows flavour")
    parser.add_argument("--limit", type=int, default=30, help="names printed per list (default 30)")
    parser.add_argument("-D", dest="defines", action="append", default=[], help="extra build define")
    args = parser.parse_args()
    targets = ["linux"] + (["windows"] if args.windows else [])
    ok = [check(target, args.save, args.limit, args.defines) for target in targets]
    if not all(ok):
        sys.exit(1)


if __name__ == "__main__":
    main()
