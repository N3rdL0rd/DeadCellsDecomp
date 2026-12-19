#!/usr/bin/env python3
"""Delete hoisted local declarations that nothing reads or writes.

The decompiler declares every temp at the top of a method (`var x: T;`).
When a rewrite (e.g. replacing an inlined block with a helper call) leaves a
declaration with no remaining use, Haxe still allocates a register for it,
which shifts every later register number away from the original.

Only bare declarations (no initializer) are removed.

usage: drop_unused.py FILE [--methods a,b,c] [--src-root DIR]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

DECL = re.compile(r'^[ \t]*var (\w+)\s*:\s*[^=;\n]+;[ \t]*\n', re.M)


def process_text(text: str, only: set[str] | None = None) -> tuple[str, int]:
    src = V.Source(text)
    edits: list[tuple[int, int]] = []
    for cls in src.classes:
        for m in cls.methods:
            if only is not None and m.name not in only:
                continue
            body = text[m.body_start:m.end]
            for d in DECL.finditer(body):
                name = d.group(1)
                if len(re.findall(r'\b' + re.escape(name) + r'\b', body)) == 1:
                    edits.append((m.body_start + d.start(), m.body_start + d.end()))
    for a, b in sorted(edits, reverse=True):
        text = text[:a] + text[b:]
    return text, len(edits)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('file')
    ap.add_argument('--methods', default='')
    a = ap.parse_args()
    p = pathlib.Path(a.file)
    only = set(a.methods.split(',')) if a.methods else None
    new, n = process_text(p.read_text(), only)
    p.write_text(new)
    print(f'{p}: removed {n} unused declarations')


if __name__ == '__main__':
    main()
