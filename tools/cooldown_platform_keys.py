#!/usr/bin/env python3
"""Make the four platform-dependent cooldown keys conditional on `deadcells_windows`.

`tool.Cooldown` keeps a registry of cooldown names (`@indexes(...)`, built by a
macro in first-use order) and every key is `(index << 21) | subIndex`. The
Linux and Windows builds share the same 1,341 names, but four adjacent slots
are ordered differently:

    index  Linux                 Windows (GL and DirectX)
    402    chickenJumpOffScreen  flies
    403    startOffToOn          chickenJumpOffScreen
    404    fadePulse             startOffToOn
    405    flies                 fadePulse

Compiled code uses the key as an Int literal, so only code touching these four
names differs between platforms. This tool wraps each literal in
`#if deadcells_windows <windows> #else <linux> #end` and does the same for the
name list, so default builds are unchanged and `-D deadcells_windows` selects
the Windows ordering. Idempotent.

    uv run tools/cooldown_platform_keys.py --dry-run
    uv run tools/cooldown_platform_keys.py
"""
import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "deadcells" / "src" / "game"
SHIFT = 21
LINUX = ["chickenJumpOffScreen", "startOffToOn", "fadePulse", "flies"]
WINDOWS = ["flies", "chickenJumpOffScreen", "startOffToOn", "fadePulse"]
BASE = 402

LIT = {(BASE + i) << SHIFT: LINUX[i] for i in range(4)}
WIN_LIT = {(BASE + i) << SHIFT: (BASE + WINDOWS.index(LINUX[i])) << SHIFT for i in range(4)}

LIT_RE = re.compile(r"(?<![\w.])(%s)(?![\w.])" % "|".join(str(v) for v in LIT))
WRAPPED = "#if deadcells_windows "

LINUX_NAMES = ", ".join(f'"{n}"' for n in LINUX)
WIN_NAMES = ", ".join(f'"{n}"' for n in WINDOWS)
NAMES_WRAPPED = f"#if deadcells_windows {WIN_NAMES} #else {LINUX_NAMES} #end"


def wrap_literals(text: str) -> tuple[str, int]:
    out = []
    last = 0
    n = 0
    for m in LIT_RE.finditer(text):
        # already wrapped: `#else <lin>` or `#if deadcells_windows <win>`
        before = text[max(0, m.start() - len(WRAPPED)):m.start()]
        if before.endswith("#else ") or before.endswith(WRAPPED):
            continue
        lin = int(m.group(1))
        out.append(text[last:m.start()])
        out.append(f"{WRAPPED}{WIN_LIT[lin]} #else {lin} #end")
        last = m.end()
        n += 1
    out.append(text[last:])
    return "".join(out), n


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", default=str(ROOT))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()
    root = Path(args.root)
    sites = files = 0
    for path in sorted(root.rglob("*.hx")):
        text = path.read_text()
        new, n = wrap_literals(text)
        if path.name == "Cooldown.hx" and LINUX_NAMES in new and NAMES_WRAPPED not in new:
            new = new.replace(LINUX_NAMES, NAMES_WRAPPED, 1)
            n += 1
        if n:
            sites += n
            files += 1
            if not args.dry_run:
                path.write_text(new)
    print(f"{'would rewrite' if args.dry_run else 'rewrote'} {sites} site(s) in {files} file(s)")


if __name__ == "__main__":
    main()
