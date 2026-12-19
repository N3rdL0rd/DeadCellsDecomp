#!/usr/bin/env python3
"""Make cdb struct array fields object arrays (hl.types.ArrayObj) like the original, then fix the type errors.

1. writes game/DynElem.hx (abstract over an object class: ArrayObj element, dynamic field reads, == / != with anything)
2. tools/virt_array_fix.py: `var f: Array<Dynamic>` -> `Array<DynElem>` for the struct fields that are ArrayObj in the original
3. tools/cast_fix.py: typecheck loop wrapping offending expressions in `cast`
4. hand-known fixes for places where a real element type is required

usage: dynelem_apply.py TREE
"""
import pathlib, re, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
DYNELEM = '''/**
 * Element type of cdb struct arrays: an object (not Dynamic) as far as HashLink is concerned, so that
 * `Array<DynElem>` is an `hl.types.ArrayObj` like the original rows, while field reads stay dynamic.
 */
class DynObj {
    public function new() {}
}

abstract DynElem(DynObj) from Dynamic to Dynamic {
    @:resolve function get(name: String): Dynamic {
        return Reflect.field(this, name);
    }

    @:op(A == B) @:commutative static inline function eq(a: DynElem, b: Dynamic): Bool {
        return (a : Dynamic) == b;
    }

    @:op(A != B) @:commutative static inline function ne(a: DynElem, b: Dynamic): Bool {
        return (a : Dynamic) != b;
    }
}
'''


def post_fix(game):
    # `(cast (x : Data.T).f)` parses as cast of the field access; the check-type needs the cast inside
    pat = re.compile(r'\(cast \((\w+(?:\.\w+)*) : (Data\.\w+)\)\.(\w+)\)')
    pat3 = re.compile(r'(?<![\w])cast \((\w+(?:\.\w+)*) : (Data\.\w+)\)\.')
    for f in game.rglob('*.hx'):
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        nt = pat.sub(lambda m: f'((cast {m.group(1)} : {m.group(2)}).{m.group(3)})', t)
        nt = pat3.sub(lambda m: f'(cast {m.group(1)} : {m.group(2)}).', nt)
        nt = nt.replace('ItemTools.hasTag((cast var65 : Data.Skin).item,', 'ItemTools.hasTag((cast (cast var65 : Data.Skin).item),')
        if nt != t:
            f.write_bytes(nt.encode('utf-8', 'surrogateescape'))


def main():
    tree = pathlib.Path(sys.argv[1])
    game = tree / 'deadcells/src/game'
    (game / 'DynElem.hx').write_text(DYNELEM)
    subprocess.check_call([sys.executable, str(HERE / 'virt_array_fix.py'), '--root', str(game), '--original', str(HERE.parent / 'hlboot.dat')])
    for f in game.rglob('CrashlinkStructs.hx'):
        t = f.read_text(errors='surrogateescape')
        f.write_text(t.replace('var qualifiers: Array<DynElem>', 'var qualifiers: Array<hxsl.VarQualifier>'), errors='surrogateescape')
    rc = subprocess.call([sys.executable, str(HERE / 'cast_fix.py'), str(tree), '--max-iter', '10'])
    if rc != 0:
        post_fix(game)
        rc = subprocess.call([sys.executable, str(HERE / 'cast_fix.py'), str(tree), '--max-iter', '10'])
    sys.exit(rc)


if __name__ == '__main__':
    main()
