#!/usr/bin/env python3
"""Fold explicit default args in play*Sfx calls back to omitted args.

Both `tool.skill.OldSkill.play{Charge,Release,Hit,Custom}Sfx` and
`tool.Cooldown.play{Charge,Release,Hit}Sfx` declare trailing defaulted params
(loop, fadeOutTime, pitch).  The original source almost always wrote
`x.playChargeSfx(null, null)` omitting them -> the bytecode passes three `Null`
ops.  The decompiler printed the expanded `(null, null, false, 0.0, null)` which
recompiles to `Bool;Ref` + `Float;Ref` - a real opcode difference, mostly inside
dynOn*/initSkills closures but also in ~25 named methods.

Verified against hlboot.dat: there is NO original call site with literal null
volume+holdCond and explicit `false, 0.0` (that would produce Ref/Ref arg ops);
every original site of this shape has all-Null trailing args.  Therefore every
literal `(null, null, false, 0.0, null)` occurrence is safe to shorten to
`(null, null)`.  Calls with any non-default argument (closures, vars, volumes)
never match the literal pattern and are untouched.

Idempotent: the short form `(null, null)` does not match the patterns.

usage: python3 tools/sfx_default_args.py --root deadcells/src/game [--dry]
"""
import argparse, pathlib

FORMS = [
    ('.playChargeSfx(null, null, false, 0.0, null)', '.playChargeSfx(null, null)'),
    ('.playReleaseSfx(null, null, false, 0.0, null)', '.playReleaseSfx(null, null)'),
    ('.playHitSfx(null, null, false, 0.0, null)', '.playHitSfx(null, null)'),
    ('.playCustomSfx(null, null, false, 0.0, null)', '.playCustomSfx(null, null)'),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    total = 0
    files = 0
    for path in sorted(root.rglob('*.hx')):
        text = path.read_text()
        orig = text
        n = 0
        for old, new in FORMS:
            c = text.count(old)
            if c:
                text = text.replace(old, new)
                n += c
        if n:
            files += 1
            total += n
            print(f'{path.relative_to(root)}: {n}')
            if not a.dry:
                path.write_text(text)
    print(f'{files} files, {total} sites rewritten')


if __name__ == '__main__':
    main()
