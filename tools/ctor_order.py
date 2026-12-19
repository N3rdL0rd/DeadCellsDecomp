#!/usr/bin/env python3
"""Reorder `dynamic function` members to match the original constructor's initialization order.

A constructor initializes `dynamic function` members in declaration order:
    GetThis f; JNotNull; InstanceClosure Cls.m; SetThis f
so the original bytecode records the true member order.  For each class whose source order
differs, the member texts are permuted among the slots those members already occupy.

usage: ctor_order.py [--apply] [--src deadcells/src/game] [--orig hlboot.dat] [--only Cls,...]
"""
import argparse, collections, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import variants as V
from crashlink.core import Bytecode, SearchIndex


def original_orders(code, idx) -> dict:
    """{(pkg, cls): [method, ...]} in original constructor-initialization order."""
    out = {}
    for name, funcs in idx._full.items():
        if not name.endswith('.__constructor__') or '$' not in name:
            continue
        owner = name[:-len('.__constructor__')].replace('$', '')
        pkg, _, cls = owner.rpartition('.')
        for f in funcs:
            ops = getattr(f, 'ops', None)
            if not ops:
                continue
            seq = []
            for i, op in enumerate(ops):
                if op.op == 'InstanceClosure' and i + 1 < len(ops) and ops[i + 1].op == 'SetThis':
                    fn = code.full_func_name(op.df['fun'].resolve(code))
                    seq.append(fn.rsplit('.', 1)[-1])
            if len(seq) >= 2:
                out[(pkg, cls)] = seq
    return out


def class_files(root: pathlib.Path) -> dict:
    files = {}
    for f in root.rglob('*.hx'):
        t = f.read_text(errors='ignore')
        m = re.search(r'^package\s+([\w.]*)\s*;', t, re.M)
        pkg = m.group(1) if m else ''
        for c in re.finditer(r'^(?:@[^\n]*\n)*\s*(?:private\s+|final\s+|extern\s+)*class\s+(\w+)', t, re.M):
            files.setdefault((pkg, c.group(1)), f)
    return files


def reorder(text: str, cls_name: str, order: list[str]) -> tuple[str, bool]:
    src = V.Source(text)
    cls = next((c for c in src.classes if c.name == cls_name), None)
    if cls is None:
        return text, False
    members = {}
    for m in cls.methods:
        if m.name in order and m.name not in members and not m.static:
            members[m.name] = m
    present = [n for n in order if n in members]
    if len(present) < 2:
        return text, False
    slots = sorted(members[n].declaration for n in present)
    cur = sorted(present, key=lambda n: members[n].declaration)
    if cur == present:
        return text, False
    # permute: slot k (in file order) receives the k-th member of the original order
    texts = {n: text[members[n].declaration:members[n].end] for n in present}
    spans = [(members[n].declaration, members[n].end) for n in cur]
    out, pos = [], 0
    for (a, b), n in zip(sorted(spans), present):
        out.append(text[pos:a])
        out.append(texts[n])
        pos = b
    out.append(text[pos:])
    return ''.join(out), True


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--apply', action='store_true')
    ap.add_argument('--src', default='deadcells/src/game')
    ap.add_argument('--orig', default=str(ROOT / 'hlboot.dat'))
    ap.add_argument('--only', default='')
    a = ap.parse_args()
    code = Bytecode.from_path(a.orig)
    idx = SearchIndex.build(code)
    orders = original_orders(code, idx)
    files = class_files(pathlib.Path(a.src))
    only = set(a.only.split(',')) if a.only else None
    changed = []
    for (pkg, cls), order in sorted(orders.items()):
        if only and cls not in only:
            continue
        f = files.get((pkg, cls))
        if not f:
            continue
        t = f.read_text(errors='ignore')
        nt, did = reorder(t, cls, order)
        if did:
            changed.append(f'{pkg}.{cls}')
            if a.apply:
                f.write_text(nt)
    print(len(orders), 'classes with >=2 closure inits;', len(changed), 'need reordering')
    print('\n'.join(changed[:40]))


if __name__ == '__main__':
    main()
