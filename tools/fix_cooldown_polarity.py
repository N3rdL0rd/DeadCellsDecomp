#!/usr/bin/env python3
"""Rewrite cooldown checks to the original `!(x < frames)` polarity.

The decompiler often reconstructs Haxe source as:

    if (inst == null || varNN >= inst.frames || !false) {

Haxe 4.0.5 lowers `varNN >= inst.frames` in this shape to `JSGte / Bool True /
JFalse`, while the original bytecode uses `JNotLt / Bool False / JTrue`, i.e. the
source was written with the negated comparison:

    if (inst == null || !(varNN < inst.frames) || !false) {

`>=` and `!(<)` differ only for NaN; `frames` is a non-NaN float in this code.
Apply the transform across `deadcells/src/game`:

    uv run tools/fix_cooldown_polarity.py --dry-run
    uv run tools/fix_cooldown_polarity.py
"""
import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "deadcells" / "src" / "game"
PATTERN = re.compile(
    r"(?P<a>\b[A-Za-z_][A-Za-z0-9_]*)\s*>=\s*(?P<b>[A-Za-z_][A-Za-z0-9_]*\.frames)\s*\|\|\s*!false\b"
)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=str(ROOT))
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    root = Path(args.root)
    total = 0
    files = 0
    for path in sorted(root.rglob("*.hx")):
        text = path.read_text()
        new, count = PATTERN.subn(
            lambda m: f"!({m.group('a')} < {m.group('b')}) || !false", text
        )
        if count:
            total += count
            files += 1
            if not args.dry_run:
                path.write_text(new)
    print(f"{'would rewrite' if args.dry_run else 'rewrote'} {total} site(s) in {files} file(s)")


if __name__ == "__main__":
    main()
