#!/usr/bin/env python3
"""Make anonymous-structure fields `Null<T>` where the original struct type has a nullable basic field.

For every virtual type of the recompiled image that matches an original virtual type by field-name set but
has a basic field (Int/Float/Bool) where the original holds `Null` (boxed), rewrite the matching struct type
texts in the source: `var f: Float` -> `var f: Null<Float>`.

usage: virt_null_fix.py --recompiled HL [--root deadcells/src/game] [--dry]
"""
import argparse, collections, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, Type
from crashlink.disasm import type_name
from virt_diff import virts

PRIM = {'I32': 'Int', 'F64': 'Float', 'Bool': 'Bool'}


def mismatches(orig_path, rec_path):
    o = virts(Bytecode.from_path(orig_path))
    r = virts(Bytecode.from_path(rec_path))
    fixes = {}
    for k in set(o) & set(r):
        for _, rf in r[k]:
            rt = dict(rf)
            # best orig virt of this field set: fewest differing fields
            best = min(o[k], key=lambda x: sum(1 for n, t in x[1] if rt[n] != t))
            ot = dict(best[1])
            fx = {n: PRIM[rt[n]] for n in k if ot[n] == 'Null' and rt[n] in PRIM}
            if fx:
                fixes.setdefault(frozenset(k), {}).update(fx)
    return fixes


def struct_spans(text):
    """Yield (start, end) of `{ ... }` regions that look like struct types (members `var` / `@:optional var`)."""
    for m in re.finditer(r'\{ (?=(?:@:optional )?var \w+: )', text):
        i, d = m.start(), 0
        for j in range(i, len(text)):
            c = text[j]
            if c == '{':
                d += 1
            elif c == '}':
                d -= 1
                if d == 0:
                    yield i, j + 1
                    break


MEMBER = re.compile(r'(?:@:optional )?var (\w+): ')


def top_members(body):
    """Top-level members of the struct body (between the outer braces): list of (name, type_start, type_end)."""
    out, d, i, n = [], 0, 0, len(body)
    start = 0
    while i < n:
        c = body[i]
        if c in '{(<':
            d += 1
        elif c in '})>':
            d -= 1
        elif c == ';' and d == 0:
            seg = body[start:i]
            m = MEMBER.search(seg)
            if m:
                out.append((m.group(1), start + m.end(), i))
            start = i + 1
        i += 1
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    fixes = mismatches(a.original, a.recompiled)
    print(len(fixes), 'field sets need nullable fields')
    total = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        if 'var ' not in t:
            continue
        edits = []
        def visit(lo, hi):
            body = t[lo + 1:hi - 1]
            mem = top_members(body)
            key = frozenset(n for n, _, _ in mem)
            fx = fixes.get(key)
            for n, ts, te in mem:
                typ = body[ts:te]
                if fx and n in fx and typ.strip() == fx[n]:
                    edits.append((lo + 1 + ts, lo + 1 + te, f'Null<{fx[n]}>'))
            # nested structs
            for s, e in struct_spans(body):
                if (s, e) != (0, len(body)):
                    visit(lo + 1 + s, lo + 1 + e)
        done = set()
        for s, e in struct_spans(t):
            visit(s, e)
        if not edits:
            continue
        # dedupe & apply from the end
        edits = sorted(set(edits), reverse=True)
        for s, e, rep in edits:
            t = t[:s] + rep + t[e:]
        total += len(edits)
        files += 1
        if not a.dry:
            f.write_bytes(t.encode('utf-8', 'surrogateescape'))
    print('rewrote', total, 'fields in', files, 'files')


if __name__ == '__main__':
    main()
