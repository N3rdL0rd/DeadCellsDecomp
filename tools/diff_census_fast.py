#!/usr/bin/env python3
"""Cluster unmatched functions by their opcode diffs, using the hlbc-score server.

For each partial function in --scores json (score between --min and --max, at most --max-ops
original ops), fetch the unified opcode diff and tally changed lines with registers and
numeric operands normalized away.  Prints the commonest single-line changes and the commonest
whole-hunk shapes so one fix can be aimed at many functions.

usage: diff_census_fast.py HL --scores out.json [--min 0.5 --max 0.999 --max-ops 400] [--out census.json]
"""
import argparse, collections, json, re, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from fast_compare import request

NORM = [(re.compile(r"(?<=[A-Za-z.])r\d+\b|\br\d+\b"), "r"), (re.compile(r'(?<=[ .])-?\d+(?:\.\d+)?$'), '#'), (re.compile(r'\b\d{6,}\b'), 'K')]


def norm(line: str) -> str:
    for rx, rep in NORM:
        line = rx.sub(rep, line)
    return line


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('hl')
    ap.add_argument('--scores', required=True)
    ap.add_argument('--min', type=float, default=0.5)
    ap.add_argument('--max', type=float, default=0.999)
    ap.add_argument('--max-ops', type=int, default=400)
    ap.add_argument('--out')
    a = ap.parse_args()
    sc = json.load(open(a.scores))
    names = [n for n, r in sc.items() if r.get('status') == 'partial' and a.min <= r['score'] <= a.max and r['orig_ops'] <= a.max_ops]
    print(len(names), 'functions')
    line_c = collections.Counter(); hunk_c = collections.Counter(); per = {}
    for i in range(0, len(names), 40):
        batch = names[i:i + 40]
        res = request({'hl': a.hl, 'names': batch, 'diff': True})['results']
        for r in res:
            d = r.get('diff') or ''
            hunks, cur = [], []
            for l in d.split('\n'):
                if l.startswith('@@'):
                    if cur: hunks.append(cur)
                    cur = []
                elif l and l[0] in '+-' and not l.startswith(('+++', '---')):
                    cur.append(l[0] + norm(l[1:]))
            if cur: hunks.append(cur)
            per[r['name']] = hunks
            for h in hunks:
                for l in set(h):
                    line_c[l] += 1
                hunk_c[' | '.join(h[:6])] += 1
    print('--- commonest changed lines (functions containing it)')
    for l, n in line_c.most_common(25):
        print(f'{n:5d}  {l}')
    print('--- commonest hunks')
    for h, n in hunk_c.most_common(20):
        print(f'{n:5d}  {h[:230]}')
    if a.out:
        json.dump(per, open(a.out, 'w'))


if __name__ == '__main__':
    main()
