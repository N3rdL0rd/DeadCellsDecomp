#!/usr/bin/env python3
"""Rewrite `a[i] = a[i] | E;` into a two-statement read-then-write form.

The original Dead Cells bytecode keeps TWO independent bounds checks for an
`Array<Int>` element update: the read side does `JULt -> __expand -> GetMem`
and the write side does a second `JULt -> __expand -> SetMem`.  Writing the
source as a single fused expression `a[i] = a[i] | E` makes Haxe 4.0.5 CSE the
two accesses into one check + one `__expand`.  Splitting the read into its own
statement forces the second check back:

    var vN: Int;
    vN = a[i];
    a[i] = vN | E;

This codemod finds `IDENT[IDX] = IDENT[IDX] | EXPR;` (and `&`, `+`, `-`)
statements where the array expression on both sides is identical, and splits
them.  Idempotent: the rewritten form no longer matches the pattern.

    python3 tools/rmw_split.py --root deadcells/src/game [--dry]
"""
import argparse, os, re, sys

# Matches:  <lhs>[<idx>] = <lhs>[<idx>] | <expr>;
# LHS may be a dotted/field/var path; we capture it verbatim and require the
# bracketed index text to be identical on both sides.
RE = re.compile(
    r'(?m)^(?P<indent>[ \t]*)'
    r'(?P<arr>[A-Za-z_][\w.]*)\[(?P<idx>[^\]\n]+)\]\s*='
    r'\s*(?P<arr2>[A-Za-z_][\w.]*)\[(?P<idx2>[^\]\n]+)\]\s*'
    r'(?P<op>[|&+\-])\s*(?P<rhs>[^;\n]+);\s*(?://.*)?$',
)


def fresh_name(text, prefix='varrmw'):
    """Pick a name not already used as a whole word in text."""
    n = 0
    while True:
        cand = f'{prefix}{n}'
        if not re.search(r'\b' + re.escape(cand) + r'\b', text):
            return cand
        n += 1


def process(path, dry):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    out = []
    pos = 0
    changed = 0
    for m in RE.finditer(text):
        # Only rewrite when both sides are the *same* array expression.
        if m.group('arr') != m.group('arr2') or m.group('idx') != m.group('idx2'):
            continue
        indent = m.group('indent')
        arr, idx, op, rhs = m.group('arr'), m.group('idx'), m.group('op'), m.group('rhs')
        # The RHS may itself contain a trailing comment; keep it simple and
        # bail if the statement spans multiple lines or contains ';'.
        if '\n' in rhs or ';' in rhs:
            continue
        tmp = fresh_name(text[:m.start()] + text[m.end():], 'varrmw')
        # Infer element type from the array's declared type when visible on a
        # nearby `var NAME: Array<TYPE>` line; default Int for field access.
        elem = 'Int'
        decl = re.search(r'var\s+' + re.escape(arr) + r'\s*:\s*Array<([^>\s]+)>', text)
        if decl:
            elem = decl.group(1)
        new = (f'{indent}var {tmp}: {elem};\n'
               f'{indent}{tmp} = {arr}[{idx}];\n'
               f'{indent}{arr}[{idx}] = {tmp} {op} {rhs};')
        out.append(text[pos:m.start()])
        out.append(new)
        pos = m.end()
        changed += 1
    if not changed:
        return 0
    out.append(text[pos:])
    if not dry:
        with open(path, 'w', encoding='utf-8') as f:
            f.write(''.join(out))
    return changed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    total = 0
    files = 0
    for dirpath, _dirs, names in os.walk(a.root):
        for name in names:
            if not name.endswith('.hx'):
                continue
            p = os.path.join(dirpath, name)
            c = process(p, a.dry)
            if c:
                files += 1
                total += c
                print(f'{p}: {c}')
    print(f'total: {total} sites in {files} files' + (' (dry)' if a.dry else ''))


if __name__ == '__main__':
    main()
