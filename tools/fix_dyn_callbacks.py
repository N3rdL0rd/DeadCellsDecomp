#!/usr/bin/env python3
"""Rewrite single-line `dynOn* = (args) -> expr;` assignments as block lambdas.

When a dynamic Void callback is assigned an expression lambda whose body returns a
non-Void value (e.g. `x.dynOnCharging = (r) -> this._level.fx.chargeCaster(...)`),
Haxe emits an extra `JNotNull`/`InstanceClosure` re-wrap around the closure.
The original bytecode uses a plain single `InstanceClosure`, matching a block
lambda whose expression result is discarded:

    x.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(...); };

Apply across `deadcells/src/game`:

    uv run tools/fix_dyn_callbacks.py --dry-run
    uv run tools/fix_dyn_callbacks.py
"""
import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "deadcells" / "src" / "game"
PATTERN = re.compile(
    r"(?P<lhs>[A-Za-z_][A-Za-z0-9_\.]*\.dynOn[A-Za-z0-9_]*)\s*=\s*"
    r"\((?P<args>[^)\n]*)\)\s*->\s*(?P<expr>[^;{}\n]+);"
)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=str(ROOT))
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    root = Path(args.root)
    total = files = 0
    for path in sorted(root.rglob("*.hx")):
        text = path.read_text()
        new, count = PATTERN.subn(
            lambda m: f"{m.group('lhs')} = function({m.group('args')}): Void {{ {m.group('expr')}; }};",
            text,
        )
        if count:
            total += count
            files += 1
            if not args.dry_run:
                path.write_text(new)
    print(f"{'would rewrite' if args.dry_run else 'rewrote'} {total} site(s) in {files} file(s)")


if __name__ == "__main__":
    main()
