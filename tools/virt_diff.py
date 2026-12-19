#!/usr/bin/env python3
"""Compare the anonymous-structure (virtual) types of the original and a recompiled image.

Every function that touches such a struct carries the struct's field types in its signature, so a wrong
field type (`Array<Dynamic>` instead of an object array, `Dynamic` instead of a function type, ...) makes all
those functions differ.  Types are keyed by their field-name set; mismatching field types are aggregated.

usage: virt_diff.py --recompiled HL [--original HL] [--top 40]
"""
import argparse, collections, pathlib, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, Type
from crashlink.disasm import type_name


def virts(code):
    out = {}
    for i, t in enumerate(code.types):
        if t.kind.value != Type.Kind.VIRTUAL.value:
            continue
        d = t.definition
        fields = [(f.name.resolve(code), type_name(code, f.type.resolve(code))) for f in d.fields]
        out.setdefault(tuple(sorted(n for n, _ in fields)), []).append((i, fields))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--top', type=int, default=40)
    a = ap.parse_args()
    o = virts(Bytecode.from_path(a.original))
    r = virts(Bytecode.from_path(a.recompiled))
    print('virtual field-sets: orig', len(o), 'rec', len(r), 'common', len(set(o) & set(r)), 'orig-only', len(set(o) - set(r)), 'rec-only', len(set(r) - set(o)))
    mism = collections.Counter(); ex = {}
    for k in set(o) & set(r):
        of = {n: t for n, t in o[k][0][1]}
        for i, rf in r[k]:
            for n, t in rf:
                if of[n] != t:
                    key = (n, of[n], t)
                    mism[key] += 1
                    ex.setdefault(key, k[:6])
    print('field type mismatches across common field-sets:')
    for (n, ot, rt), c in mism.most_common(a.top):
        print(f'{c:5d}  {n}: orig {ot[:60]}  rec {rt[:60]}')
    # orig-only field sets: closest rec set
    print('orig-only sets (sample) with nearest rec set differences:')
    ro = list(r)
    shown = 0
    for k in sorted(set(o) - set(r), key=lambda k: -len(k)):
        best = max(ro, key=lambda q: len(set(q) & set(k)) / max(1, len(set(q) | set(k))))
        sim = len(set(best) & set(k)) / len(set(best) | set(k))
        if sim >= 0.8 and shown < 15:
            print(f'  sim {sim:.2f} -{sorted(set(k) - set(best))[:4]} +{sorted(set(best) - set(k))[:4]}')
            shown += 1


if __name__ == '__main__':
    main()
