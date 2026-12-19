#!/usr/bin/env python3
"""Semantic diff of the closures a function creates (orig vs recompiled), paired by order of creation.

usage: closure_diff.py --recompiled HL NAME [NAME...]
"""
import argparse, difflib, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, SearchIndex
from crashlink.equivalence.digest import explain

BLOCK = re.compile(r'^b\d+: preds=')


def clean(lines):
    return [re.sub(r'\b[0-9a-f]{6}\b', 'H', re.sub(r'phi\[b\d+:', 'phi[b:', l)) for l in lines if not BLOCK.match(l.strip())]


def closures(code, f):
    out = []
    for op in f.ops:
        if op.op in ('InstanceClosure', 'StaticClosure'):
            fid = op.df['fun'].value if hasattr(op.df['fun'], 'value') else op.df['fun']
            out.append(fid)
    return out


def getfn(code, fid):
    for x in code.functions:
        if x.findex.value == fid:
            return x
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('names', nargs='+')
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    a = ap.parse_args()
    o = Bytecode.from_path(a.original); oi = SearchIndex.build(o)
    r = Bytecode.from_path(a.recompiled); ri = SearchIndex.build(r)
    for n in a.names:
        of, rf = oi._full.get(n), ri._full.get(n)
        if not of or not rf:
            print(n, 'missing'); continue
        oc, rc = closures(o, of[0]), closures(r, rf[0])
        print('=====', n, 'closures orig', len(oc), 'rec', len(rc))
        for i, (x, y) in enumerate(zip(oc, rc)):
            fx, fy = getfn(o, x), getfn(r, y)
            try:
                ex, ey = clean(explain(o, fx).split('\n')), clean(explain(r, fy).split('\n'))
            except Exception as e:
                print(f'  closure {i}: explain failed {e}'); continue
            d = list(difflib.unified_diff(ex, ey, 'orig', 'rec', lineterm='', n=1))
            print(f'  closure {i}: orig f{x} ({len(ex)} lines) rec f{y} ({len(ey)} lines) ->', 'SAME' if not d else f'{len(d)} diff lines')
            if d:
                print('\n'.join('    ' + l[:230] for l in d[:24]))


if __name__ == '__main__':
    main()
