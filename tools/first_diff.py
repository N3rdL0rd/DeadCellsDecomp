#!/usr/bin/env python3
"""Aggregate the first register-canonical divergence of every unmatched function.

usage: first_diff.py --scores fc.json --recompiled HL [--max-score 0.9] [--top 40]
"""
import argparse, collections, json, pathlib, re, sys
sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, SearchIndex
from diff_opcodes import func_asm_lines
from shape_census import canon

NUM = re.compile(r'(?<![\w.])-?\d+(?:\.\d+)?(?![\w.])')


def shape(line: str) -> str:
    """Operands that identify *what* differs: opcode + non-register operands, registers/offsets blanked."""
    parts = line.split('. ')
    op, rest = parts[0], parts[1:]
    out = [op]
    for p in rest:
        if re.fullmatch(r'R\d+', p):
            out.append('R')
        elif re.fullmatch(r'-?\d+', p) and op.startswith('J'):
            out.append('#')
        else:
            out.append(p if len(p) < 40 else p[:40])
    return '. '.join(out)


def nojump(lines):
    return [re.sub(r'(\. )-?\d+$', r'\1#', l) if l.startswith('J') else l for l in lines]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--scores', required=True)
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--max-score', type=float, default=0.9)
    ap.add_argument('--max-ops', type=int, default=1500)
    ap.add_argument('--top', type=int, default=40)
    ap.add_argument('--out')
    ap.add_argument('--only', help='file with one function name per line; restrict to these')
    a = ap.parse_args()
    sc = json.load(open(a.scores))
    names = [n for n, r in sc.items() if r['status'] == 'partial' and r['score'] <= a.max_score and r['orig_ops'] <= a.max_ops]
    if a.only:
        keep = {l.strip() for l in open(a.only) if l.strip()}
        names = [n for n in names if n in keep]
    o = Bytecode.from_path(a.original); oi = SearchIndex.build(o)
    r = Bytecode.from_path(a.recompiled); ri = SearchIndex.build(r)
    cnt = collections.Counter(); ex = {}; pos = collections.Counter()
    for n in names:
        of, rf = oi._full.get(n), ri._full.get(n)
        if not of or not rf:
            continue
        x, y = (nojump(canon(func_asm_lines(o, of[0]))), nojump(canon(func_asm_lines(r, rf[0]))))
        i = 0
        while i < min(len(x), len(y)) and x[i] == y[i]:
            i += 1
        if i >= min(len(x), len(y)):
            continue
        key = (shape(x[i]), shape(y[i]))
        cnt[key] += 1; ex.setdefault(key, (n, i, x[max(0, i - 2):i + 2], y[max(0, i - 2):i + 2]))
        pos['first-op' if i == 0 else 'early(<10)' if i < 10 else 'mid' if i < 60 else 'late'] += 1
    print(len(names), 'functions;', dict(pos))
    for (p, q), c in cnt.most_common(a.top):
        print(f'{c:5d}  ORIG {p:56s} | REC {q}')
        n, i, xo, yo = ex[(p, q)]
        print(f'         e.g. {n} @op{i}: orig {xo[-3:]} / rec {yo[-3:]}'[:260])
    if a.out:
        json.dump({'|'.join(k): [v, ex[k]] for k, v in cnt.items()}, open(a.out, 'w'))


if __name__ == '__main__':
    main()
