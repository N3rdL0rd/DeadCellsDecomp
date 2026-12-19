#!/usr/bin/env python3
"""Restore `: UInt` on unsigned-shift colour-channel expressions in Fx.hx.

The colour-lerp idiom reads channels as unsigned:
    var v: Float = (c >>> 16 : UInt);
    var w: Float = v + (((c2 >>> 16 : UInt)) - v) * ratio;

The decompiler dropped the `: UInt` cast on the `>>>`/`>>> & 255` operands in
many sites, so they recompile to ToSFloat instead of the original ToUFloat.
Rewrite `(X >>> N)` / `(X >>> N & M)` (X a non-literal Int expression with no
UInt/cast already) to `(X >>> N : UInt)` / `(X >>> N & M : UInt)`.

Literal-only operands are skipped: `16777215 >>> 16` constant-folds to a Float
while the UInt form emits real ops, and we cannot tell which the original had.

usage: uint_shift_fix.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re

# inner expr of a parenthesised shift: no parens inside, no UInt/cast, not pure numeric
SHIFT = re.compile(r'\(\s*([A-Za-z_][\w.\[\]]*)\s*>>>\s*(\d+)(\s*&\s*\d+)?\s*\)')
LITERAL = re.compile(r'^\d[\d.xX]*$')


def process(text):
    n = 0

    def rep(m):
        nonlocal n
        inner = m.group(1)
        if 'UInt' in inner or 'cast' in inner or LITERAL.match(inner):
            return m.group(0)
        n += 1
        return '(' + inner + ' >>> ' + m.group(2) + (m.group(3) or '') + ' : UInt)'

    return SHIFT.sub(rep, text), n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    ap.add_argument('--files', nargs='*')
    a = ap.parse_args()
    paths = [pathlib.Path(f) for f in a.files] if a.files else sorted(pathlib.Path(a.root).rglob('*.hx'))
    tot = files = 0
    for f in paths:
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        if '>>>' not in t:
            continue
        nt, n = process(t)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_bytes(nt.encode('utf-8', 'surrogateescape'))
    print(f'{tot} shifts marked UInt in {files} files' + (' (dry)' if a.dry else ''))


if __name__ == '__main__':
    main()
