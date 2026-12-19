#!/usr/bin/env python3
"""Type colour-channel extraction as UInt: `c >>> 16` -> `cast(c, UInt) >>> 16`, `c & 255` -> `cast(c, UInt) & 255`.

The original code unpacked colours from UInt values, which converts to Float with ToUFloat; the decompiler
prints bare Int shifts where it lost the UInt typing.  Gate the result with tools/gate_methods.py.

usage: uint_channels.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re

SHIFT = re.compile(r'(?<![\w.)\]])([A-Za-z_]\w*(?:\.\w+)*) (>>> (?:16|8)\b)')
MASK = re.compile(r'(?<![\w.)\]>])([A-Za-z_]\w*(?:\.\w+)*) (& 255\b)')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        out, n = [], 0
        for line in t.split('\n'):
            if 'UInt' in line:
                out.append(line)
                continue
            nl, k1 = SHIFT.subn(lambda m: f'cast({m.group(1)}, UInt) {m.group(2)}', line)
            nl, k2 = MASK.subn(lambda m: f'cast({m.group(1)}, UInt) {m.group(2)}', nl) if k1 else (nl, 0)
            n += k1 + k2
            out.append(nl)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_bytes('\n'.join(out).encode('utf-8', 'surrogateescape'))
    print('rewrote', tot, 'sites in', files, 'files')


if __name__ == '__main__':
    main()
