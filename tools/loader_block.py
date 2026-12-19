#!/usr/bin/env python3
"""Rewrite `hxd.Res.get_loader().loadCache(ARGS)` as `({ var l = hxd.Res.get_loader(); l.loadCache(ARGS); })`.

The original source reached the loader through a macro-generated block with a local, which changes the
order of NullCheck/Call ops and register allocation.  The decompiler inlines the single-use local.

usage: loader_block.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib

HEAD = 'hxd.Res.get_loader().loadCache('


def close_paren(t: str, i: int) -> int:
    """Index of the ')' matching the '(' just before position i (string/char aware)."""
    depth = 1
    n = len(t)
    while i < n:
        c = t[i]
        if c in '"\'':
            q = c
            i += 1
            while i < n and t[i] != q:
                i += 2 if t[i] == '\\' else 1
        elif c == '(':
            depth += 1
        elif c == ')':
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return -1


def process(t: str) -> tuple[str, int]:
    out, pos, n = [], 0, 0
    while True:
        j = t.find(HEAD, pos)
        if j < 0:
            break
        e = close_paren(t, j + len(HEAD))
        if e < 0:
            break
        args = t[j + len(HEAD):e]
        out.append(t[pos:j])
        out.append('({ var loader = hxd.Res.get_loader(); loader.loadCache(' + args + '); })')
        pos = e + 1
        n += 1
    out.append(t[pos:])
    return ''.join(out), n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_text(errors='ignore')
        nt, n = process(t)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_text(nt)
    print('wrapped', tot, 'calls in', files, 'files')


if __name__ == '__main__':
    main()
