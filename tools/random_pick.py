#!/usr/bin/env python3
"""Fold the hoisted random array pick back into one index expression.

Decompiled:
    var A: Array<T> = cast P;
    var B: Array<T> = cast P;
    var randomN: Int = Std.random(P.length);
    ... A[randomN] ...
Original (one expression; both array null checks precede the call):
    ... P[Std.random(P.length)] ...

usage: random_pick.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re

RND = re.compile(r'^(\s*)var (random\d*): Int = Std\.random\(([\w.]+)\.length\);\s*$')
DECL = re.compile(r'^\s*var (\w+): Array<[^=]*> = cast ([\w.]+);\s*$')


def process(lines):
    out_del = set()
    repl = {}
    n = 0
    for i, l in enumerate(lines):
        m = RND.match(l)
        if not m:
            continue
        rn, p = m.group(2), m.group(3)
        decls = []
        for k in range(max(0, i - 4), i):
            d = DECL.match(lines[k])
            if d and d.group(2) == p:
                decls.append((k, d.group(1)))
        if len(decls) != 2:
            continue
        use = None
        for k in range(i + 1, min(len(lines), i + 9)):
            for d in decls:
                if re.search(r'\b' + re.escape(d[1]) + r'\[' + rn + r'\]', lines[k]):
                    use = (k, d[1])
                    break
            if use:
                break
        if not use:
            continue
        # the other variable and the random temp must have no further use in the next 60 lines
        names = [d[1] for d in decls] + [rn]
        window = '\n'.join(lines[i + 1:i + 61])
        total = {nm: len(re.findall(r'\b' + re.escape(nm) + r'\b', window)) for nm in names}
        a = use[1]
        if total[rn] != 1 or total[a] != 1 or any(total[nm] != 0 for nm in names if nm not in (rn, a)):
            continue
        k, a = use
        repl[k] = lines[k].replace(f'{a}[{rn}]', f'{p}[Std.random({p}.length)]')
        out_del.update([i] + [d[0] for d in decls])
        n += 1
    out = []
    for i, l in enumerate(lines):
        if i in out_del:
            continue
        out.append(repl.get(i, l))
    return out, n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        if 'Std.random(' not in t:
            continue
        lines = t.split('\n')
        nl, n = process(lines)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_bytes('\n'.join(nl).encode('utf-8', 'surrogateescape'))
    print('folded', tot, 'random picks in', files, 'files')


if __name__ == '__main__':
    main()
