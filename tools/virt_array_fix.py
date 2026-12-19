#!/usr/bin/env python3
"""Give struct fields that are object arrays in the original (`hl.types.ArrayObj`) an object element type.

The decompiler prints every array field of an anonymous structure as `Array<Dynamic>`, which Haxe compiles to
`hl.types.ArrayDyn`; the original struct types hold `hl.types.ArrayObj`, so every function touching such a
struct (all the cdb rows: items, mobs, biomes ...) differs in the field type of its signature.  `Array<{}>`
compiles to ArrayObj.

Field names are taken from the original image's virtual types (names that are ArrayObj everywhere).

usage: virt_array_fix.py [--root deadcells/src/game] [--elem '{}'] [--dry]
"""
import argparse, collections, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, Type
from crashlink.disasm import type_name

ROOT = pathlib.Path(__file__).resolve().parent.parent


def array_field_names(orig_path):
    code = Bytecode.from_path(str(orig_path))
    obj, dyn = set(), set()
    for t in code.types:
        if t.kind.value != Type.Kind.VIRTUAL.value:
            continue
        for f in t.definition.fields:
            n = f.name.resolve(code)
            tn = type_name(code, f.type.resolve(code))
            if tn == 'hl.types.ArrayObj':
                obj.add(n)
            elif tn == 'hl.types.ArrayDyn':
                dyn.add(n)
    return obj - dyn


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--original', default=str(ROOT / 'hlboot.dat'))
    ap.add_argument('--elem', default='DynElem')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    names = array_field_names(a.original)
    alt = '|'.join(sorted(map(re.escape, names)))
    pat = re.compile(r'(?<=[{;] )((?:@:optional )?var (?:' + alt + r'): )Array<Dynamic>(?=;)')
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_text(errors='ignore')
        nt, n = pat.subn(lambda m: m.group(1) + 'Array<' + a.elem + '>', t)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_text(nt)
    print('rewrote', tot, 'struct array fields in', files, 'files (', len(names), 'field names )')


if __name__ == '__main__':
    main()
