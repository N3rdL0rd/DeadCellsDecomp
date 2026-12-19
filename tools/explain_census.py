#!/usr/bin/env python3
"""Semantic diff census: diff the canonical (register-free) forms of unmatched functions.

crashlink's `explain` renders the value graph a signature is computed from: ordered effects with their
argument expressions, so register allocation, copies and jump layout do not show up.  Hunks of the diff are
real behavioural differences.  Aggregates them by shape and lists example functions.

usage: explain_census.py --scores fc.json --recompiled HL [--max-ops 400] [--limit N] [--out out.json]
       explain_census.py --scores fc.json --recompiled HL --show NAME     # print the diff of one function
"""
import argparse, collections, difflib, json, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, SearchIndex
from crashlink.equivalence.digest import explain

NUM = re.compile(r'(?<![\w@])-?\d+(?:\.\d+)?')
HASH = re.compile(r'\b[0-9a-f]{6}\b')


BLOCK = re.compile(r'^b\d+: preds=')


def clean(lines):
    out = []
    for l in lines:
        if BLOCK.match(l.strip()):
            continue
        l = re.sub(r'\) \((\d+(?:, \d+)*)\)\s*$', ') (S)', l)
        l = re.sub(r'phi\[b\d+:', 'phi[b:', l)
        out.append(l)
    return out


def shape(line: str) -> str:
    s = HASH.sub('H', line.strip())
    s = re.sub(r'@\d+', '@N', s)
    s = NUM.sub('N', s)
    return s[:110]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--scores', required=True)
    ap.add_argument('--recompiled', required=True)
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--max-ops', type=int, default=400)
    ap.add_argument('--min-score', type=float, default=0.0)
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--show')
    ap.add_argument('--allmax', type=int, default=6, help='count every hunk of functions with at most this many hunks')
    ap.add_argument('--out')
    a = ap.parse_args()
    sc = json.load(open(a.scores))
    o = Bytecode.from_path(a.original); oi = SearchIndex.build(o)
    r = Bytecode.from_path(a.recompiled); ri = SearchIndex.build(r)

    def ex(name):
        of, rf = oi._full.get(name), ri._full.get(name)
        if not of or not rf:
            return None
        try:
            return clean(explain(o, of[0]).split('\n')), clean(explain(r, rf[0]).split('\n'))
        except Exception as e:
            return None

    if a.show:
        res = ex(a.show)
        if not res:
            sys.exit('no explain for ' + a.show)
        print('\n'.join(difflib.unified_diff(res[0], res[1], 'orig', 'rec', lineterm='', n=2)))
        return
    names = [n for n, s in sc.items() if s['status'] == 'partial' and s['orig_ops'] <= a.max_ops and s['score'] >= a.min_score]
    names.sort(key=lambda n: -sc[n]['score'])
    if a.limit:
        names = names[:a.limit]
    first = collections.Counter(); fex = {}; nh = {}; unsup = 0; allh = collections.Counter(); aex = {}
    for n in names:
        res = ex(n)
        if not res:
            unsup += 1
            continue
        x, y = res
        sm = difflib.SequenceMatcher(None, x, y, autojunk=False)
        hunks = [t for t in sm.get_opcodes() if t[0] != 'equal']
        nh[n] = len(hunks)
        if len(hunks) <= a.allmax:
            seen = set()
            for tag, i1, i2, j1, j2 in hunks:
                k = (shape('\n'.join(x[i1:i2][:1])), shape('\n'.join(y[j1:j2][:1])))
                if k in seen:
                    continue
                seen.add(k)
                allh[k] += 1
                aex.setdefault(k, n)
        if hunks:
            tag, i1, i2, j1, j2 = hunks[0]
            key = (shape('\n'.join(x[i1:i2][:1])), shape('\n'.join(y[j1:j2][:1])))
            first[key] += 1
            fex.setdefault(key, n)
    dist = collections.Counter(min(v, 10) for v in nh.values())
    print(len(names), 'functions;', unsup, 'unsupported; hunks distribution:', sorted(dist.items()))
    for (p, q), c in first.most_common(40):
        print(f'{c:5d}  ORIG {p!r:95} | REC {q!r:95} e.g. {fex[(p, q)]}')
    print('--- all hunks of near-miss functions (<= %d hunks), by number of functions' % a.allmax)
    for (p, q), c in allh.most_common(60):
        print(f'{c:5d}  ORIG {p!r:90} | REC {q!r:90} e.g. {aex[(p, q)]}')
    if a.out:
        json.dump({'hunks': nh, 'first': {f'{p}|{q}': [c, fex[(p, q)]] for (p, q), c in first.items()}}, open(a.out, 'w'))


if __name__ == '__main__':
    main()
