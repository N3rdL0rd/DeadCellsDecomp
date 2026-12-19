#!/usr/bin/env python3
"""Restore individual method bodies from a baseline source tree.

Used after a tree-wide source transform: functions whose score dropped are
reverted to their baseline text, everything else keeps the transform.

usage: gate_methods.py --base BASE_SRC --new NEW_SRC --scores-base a.json --scores-new b.json [--min-drop 0.005]
       gate_methods.py --base BASE_SRC --new NEW_SRC --names names.txt
"""
import argparse, json, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V


def class_files(root: pathlib.Path) -> dict:
    files = {}
    for f in root.rglob('*.hx'):
        t = f.read_text(errors='ignore')
        m = re.search(r'^package\s+([\w.]*)\s*;', t, re.M)
        pkg = m.group(1) if m else ''
        for c in re.finditer(r'^(?:@[^\n]*\n)*\s*(?:private\s+|final\s+|extern\s+)*class\s+(\w+)', t, re.M):
            files.setdefault((pkg, c.group(1)), f)
    return files


def locate(name: str):
    static = '$' in name
    owner, _, meth = name.replace('$', '').rpartition('.')
    pkg, _, cls = owner.rpartition('.')
    return pkg, cls, ('new' if meth == '__constructor__' else meth), static


def revert(base: pathlib.Path, new: pathlib.Path, names: list[str]) -> int:
    files = class_files(new)
    by_file: dict[pathlib.Path, list[tuple[str, str, bool]]] = {}
    for n in names:
        pkg, cls, meth, static = locate(n)
        f = files.get((pkg, cls))
        if f:
            by_file.setdefault(f, []).append((cls, meth, static))
    done = 0
    for f, targets in by_file.items():
        bf = base / f.relative_to(new)
        if not bf.exists():
            continue
        nt, bt = f.read_text(errors='ignore'), bf.read_text(errors='ignore')
        ns, bs = V.Source(nt), V.Source(bt)
        edits = []
        for cls, meth, static in targets:
            try:
                _, nm = ns.target(cls, meth, static)
                _, bm = bs.target(cls, meth, static)
            except Exception:
                continue
            edits.append((nm.body_start, nm.end, bt[bm.body_start:bm.end]))
        for a, b, body in sorted(set(edits), reverse=True):
            nt = nt[:a] + body + nt[b:]
            done += 1
        f.write_text(nt)
    return done


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--base', required=True)
    ap.add_argument('--new', required=True)
    ap.add_argument('--scores-base')
    ap.add_argument('--scores-new')
    ap.add_argument('--names')
    ap.add_argument('--min-drop', type=float, default=0.005)
    a = ap.parse_args()
    if a.names:
        names = [l.strip() for l in open(a.names) if l.strip()]
    else:
        sb, sn = json.load(open(a.scores_base)), json.load(open(a.scores_new))
        m = lambda r: r['status'] in ('matched', 'equivalent')
        names = [n for n in sn if n in sb and ((m(sb[n]) and not m(sn[n])) or (not m(sb[n]) and not m(sn[n]) and sn[n]['score'] < sb[n]['score'] - a.min_drop))]
    print(len(names), 'functions to revert')
    print('reverted', revert(pathlib.Path(a.base), pathlib.Path(a.new), names), 'methods')


if __name__ == '__main__':
    main()
