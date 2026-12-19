#!/usr/bin/env python3
"""Type `Level.inlineL41(entitiesByClass, CLID)` results with their entity class instead of `Array<Dynamic>`.

`entitiesByClass` maps a class id to the list of entities of that class; the original reads it with the concrete element type
(ArrayObj in HashLink) while `Array<Dynamic>` selects the dynamic array backend (ArrayDyn, different opcodes).
The class for a CLID comes from the other, typed sites and from `__eclids[0]` declarations.

usage: entities_typed.py [--root deadcells/src/game] [--dry]
"""
import argparse, collections, pathlib, re

SITE = re.compile(r'inlineL41\(([^,()]*(?:\([^()]*\))?[^,()]*), (-?\d+)\)\s*:\s*Array<([\w.]+)>\)')
ECL = re.compile(r'public static var __eclids: Array<Int> = \[(-?\d+)')
PKG = re.compile(r'^package ([\w.]*);', re.M)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    files = {f: f.read_bytes().decode('utf-8', 'surrogateescape') for f in root.rglob('*.hx')}
    typed = collections.defaultdict(collections.Counter)
    for t in files.values():
        for m in SITE.finditer(t):
            if m.group(3) != 'Dynamic':
                typed[m.group(2)][m.group(3)] += 1
    own = {}
    for f, t in files.items():
        m = ECL.search(t)
        if m:
            pk = PKG.search(t)
            name = (pk.group(1) + '.' if pk and pk.group(1) else '') + f.stem
            own.setdefault(m.group(1), name)
    n = fcount = 0
    for f, t in files.items():
        def rep(m):
            nonlocal n
            if m.group(3) != 'Dynamic':
                return m.group(0)
            clid = m.group(2)
            ty = typed[clid].most_common(1)[0][0] if clid in typed else own.get(clid)
            if not ty:
                return m.group(0)
            n += 1
            return m.group(0).replace('Array<Dynamic>', 'Array<%s>' % ty)
        # skip DecisionHelper-style casts: they need Dynamic elements
        nt = SITE.sub(lambda m: m.group(0) if t[max(0, m.start() - 6):m.start()].endswith('cast ') else rep(m), t)
        if nt != t:
            fcount += 1
            if not a.dry:
                f.write_bytes(nt.encode('utf-8', 'surrogateescape'))
    print('typed', n, 'entitiesByClass reads in', fcount, 'files')


if __name__ == '__main__':
    main()
