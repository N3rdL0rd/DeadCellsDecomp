#!/usr/bin/env python3
"""Split unmatched functions into register-only, operand-only and structural differences.

For each partial function computes three similarities against the original:
  exact  - opcode+operand lines (what the score uses)
  canon  - same, after renaming registers by first appearance (removes allocation noise)
  ops    - opcode names only
usage: shape_census.py --scores fc.json --recompiled HL [--max-score 0.6] [--out shape.json]
"""
import argparse, difflib, json, re, sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, SearchIndex
from diff_opcodes import func_asm_lines

REG = re.compile(r'\br(\d+)\b')


def canon(lines):
    m = {}
    def sub(x):
        k = x.group(1)
        if k not in m:
            m[k] = len(m)
        return f'R{m[k]}'
    return [REG.sub(sub, l) for l in lines]


def ratio(a, b):
    return difflib.SequenceMatcher(None, a, b, autojunk=False).ratio() if (a or b) else 1.0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--scores', required=True)
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--max-score', type=float, default=0.6)
    ap.add_argument('--max-ops', type=int, default=1500)
    ap.add_argument('--out')
    a = ap.parse_args()
    sc = json.load(open(a.scores))
    names = [n for n, r in sc.items() if r['status'] == 'partial' and r['score'] <= a.max_score and r['orig_ops'] <= a.max_ops]
    o = Bytecode.from_path(a.original); oi = SearchIndex.build(o)
    r = Bytecode.from_path(a.recompiled); ri = SearchIndex.build(r)
    out = {}
    for n in names:
        of, rf = oi._full.get(n), ri._full.get(n)
        if not of or not rf:
            continue
        x, y = func_asm_lines(o, of[0]), func_asm_lines(r, rf[0])
        xo = [l.split('. ')[0] for l in x]; yo = [l.split('. ')[0] for l in y]
        out[n] = {'exact': sc[n]['score'], 'canon': ratio(canon(x), canon(y)), 'ops': ratio(xo, yo), 'n': len(x), 'm': len(y)}
    if a.out:
        json.dump(out, open(a.out, 'w'))
    import collections
    c = collections.Counter()
    for v in out.values():
        k = 'regalloc-only(canon>=0.98)' if v['canon'] >= 0.98 else 'canon0.9-0.98' if v['canon'] >= 0.9 else 'ops>=0.95(operands differ)' if v['ops'] >= 0.95 else 'ops0.8-0.95' if v['ops'] >= 0.8 else 'structural(<0.8)'
        c[k] += 1
    print(len(out), 'functions'); [print(f'  {k:34s} {v}') for k, v in c.most_common()]


if __name__ == '__main__':
    main()
