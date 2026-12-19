#!/usr/bin/env python3
"""Fix virtual (anonymous struct) type mismatches caused by spurious `cast` on struct literals.

Two rewrites, both restoring the source form the original bytecode implies:

1. `X.push(cast { ... })` -> `X.push({ ... })`
   The decompiler wraps struct literals in `cast` even when the pushed literal already
   conforms to the array's element type.  The `cast` makes Haxe infer the literal's field
   types from the values alone (Int literal -> Int, `cast 1` -> Dynamic, `null` -> Dynamic)
   and then emits a ToVirtual conversion; the original pushed the literal directly, so the
   New uses the declared element type and no ToVirtual is emitted.

2. `cast { acts: ..., cond: null }` -> `cond: (null : (Void -> Bool))`
   Inside a `cast` literal the expected type is erased, so `cond: null` infers a Dynamic
   field and the virtual type becomes {acts,cond:Dyn,label} instead of the original
   {acts,cond:fun()->Bool,label}.  Typing the null restores the Fun field.

usage: virt_cast_fix.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

PUSH_CAST = re.compile(r'\.push\(cast \{')

# push(cast {...}) sites where the literal deliberately does NOT conform to the array's
# element type (the cast is load-bearing: DynElem fields, misspelled field names, ...).
# Keyed by a distinctive substring of the push call; the cast is kept there.
KEEP_CAST = (
    'this.bossFlags.push(',
    'this.godRays.push(',
    'this.smokes.push(',
    'this.skins.push(',
    'res.push({ mob: mob.mobName,',
)
# `cond: null` inside a cast literal that also has an `acts:` field (control-label structs)
COND_NULL = re.compile(r'cond: null(?!\s*:)')


def process(text):
    n_push = 0
    # rewrite 1: drop `cast` in .push(cast {
    def sub_push(m):
        nonlocal n_push
        # look at the rest of the line to decide keep vs drop
        line_start = text.rfind('\n', 0, m.start()) + 1
        line_end = text.find('\n', m.end())
        if line_end < 0:
            line_end = len(text)
        snippet = text[line_start:line_end]
        for k in KEEP_CAST:
            if k in snippet:
                return m.group(0)
        n_push += 1
        return '.push({'
    text = PUSH_CAST.sub(sub_push, text)

    n_cond = 0
    out = []
    for line in text.split('\n'):
        if 'cast {' in line and 'acts:' in line and 'cond: null' in line:
            line2 = COND_NULL.sub('cond: (null : (Void -> Bool))', line)
            if line2 != line:
                n_cond += 1
                line = line2
        out.append(line)
    return '\n'.join(out), n_push, n_cond


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    tp = tc = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        if 'cast {' not in t:
            continue
        t2, p, c = process(t)
        if t2 == t:
            continue
        tp += p; tc += c; files += 1
        if not a.dry:
            f.write_bytes(t2.encode('utf-8', 'surrogateescape'))
    print(f'push-cast removed: {tp}, cond-nulls typed: {tc}, files: {files}')


if __name__ == '__main__':
    main()
