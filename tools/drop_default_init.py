#!/usr/bin/env python3
"""Remove literal default initializers from local declarations: `var x: T = 0;` -> `var x: T;`.

The decompiler writes defaults for variables it could not prove definitely-assigned; the original source
usually had no initializer, and the extra Int/String/Null op shifts every later register.  Haxe rejects the
removal where the variable really can be read unassigned: `restore` reverts exactly those declarations.

usage: drop_default_init.py drop [--root DIR]           # strip all candidates
       drop_default_init.py restore BUILD_LOG [--root DIR]   # re-add initializers Haxe complained about
"""
import argparse, json, pathlib, re, sys

DECL = re.compile(r'^(?P<i>[ \t]+)var (?P<n>\w+): (?P<t>[^=;]+?) = (?P<v>""|0|0\.0|false|null);[ \t]*$')
ERR = re.compile(r'^(?P<f>\S+\.hx):(?P<l>\d+): characters [\d-]+ : Local variable (?P<n>\w+) used without being initialized')


def drop(root: pathlib.Path, stash: pathlib.Path) -> None:
    removed = {}
    for f in sorted(root.rglob('*.hx')):
        lines = f.read_text(errors='ignore').split('\n')
        out = []
        for i, l in enumerate(lines):
            m = DECL.match(l)
            if m:
                out.append(f"{m['i']}var {m['n']}: {m['t']};")
                removed.setdefault(str(f.relative_to(root)), {})[str(i)] = l
            else:
                out.append(l)
        if str(f.relative_to(root)) in removed:
            f.write_text('\n'.join(out))
    stash.write_text(json.dumps(removed))
    print('dropped', sum(len(v) for v in removed.values()), 'initializers in', len(removed), 'files')


def restore(root: pathlib.Path, stash: pathlib.Path, log: pathlib.Path) -> int:
    removed = json.loads(stash.read_text())
    n = 0
    byfile = {}
    for l in log.read_text(errors='ignore').split('\n'):
        m = ERR.match(l.strip())
        if m:
            byfile.setdefault(m['f'], []).append((int(m['l']) - 1, m['n']))
    for rel, errs in byfile.items():
        cand = [k for k in removed if k.endswith(rel)]
        if not cand:
            continue
        key = cand[0]
        f = root / key
        lines = f.read_text(errors='ignore').split('\n')
        for ln, name in errs:
            # nearest earlier removed declaration of `name`
            best = None
            for k, orig in removed[key].items():
                k = int(k)
                if k <= ln and re.search(rf'\bvar {re.escape(name)}\b', orig):
                    if best is None or k > best:
                        best = k
            if best is not None and lines[best] != removed[key][str(best)]:
                lines[best] = removed[key][str(best)]
                n += 1
        f.write_text('\n'.join(lines))
    print('restored', n)
    return n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cmd', choices=['drop', 'restore'])
    ap.add_argument('log', nargs='?')
    ap.add_argument('--root', default='deadcells/src')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    stash = root.parent / 'drop_default_init.json'
    if a.cmd == 'drop':
        drop(root / 'game', stash)
    else:
        restore(root, stash, pathlib.Path(a.log))


if __name__ == '__main__':
    main()
