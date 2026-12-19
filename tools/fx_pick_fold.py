#!/usr/bin/env python3
"""Fold exploded `arr[Std.random(arr.length)]` picks back into one expression.

The decompiler materialises each evaluation of `E._fxX` in
`E._fxX[Std.random(E._fxX.length)]` as its own temp:

    var A: Array<T> [= cast E._fxX;]
    var B: Array<T> [= cast E._fxX;]
    var R: Int [=] Std.random(E._fxX.length);
    ... A[R] ...            (B is dead)

The original evaluated the field twice (two loads + two nullchecks), while the
temp form compiles to a single load.  Rewrite `A[R]` as
`E._fxX[Std.random(E._fxX.length)]` and drop the three declarations when the
names have no other use in the enclosing block.

usage: fx_pick_fold.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

CAST_SAME = re.compile(r'^\s*(?:var\s+)?(\w+)\s*(?::\s*Array<[^;=]*>)?\s*=\s*cast\s+([\w.]+)\s*;\s*$')
TYPE_ONLY = re.compile(r'^\s*var\s+(\w+)\s*:\s*Array<[^;=]*>\s*;\s*$')
RND_INLINE = re.compile(r'^\s*var\s+(\w+)\s*:\s*Int\s*=\s*Std\.random\(([\w.]+)\.length\)\s*;\s*$')
RND_SPLIT_T = re.compile(r'^\s*var\s+(\w+)\s*:\s*Int\s*;\s*$')
RND_SPLIT_A = re.compile(r'^\s*(\w+)\s*=\s*Std\.random\(([\w.]+)\.length\)\s*;\s*$')
USE = re.compile(r'\b(\w+)\s*\[\s*(\w+)\s*\]')


def indent(s):
    return len(s) - len(s.lstrip())


def scope_end(lines, start, ind):
    """First line after `start` whose indent is < ind (end of enclosing block)."""
    j = start
    while j < len(lines):
        s = lines[j]
        if s.strip() and indent(s) < ind:
            return j
        j += 1
    return j


def var_uses(lines, a, b, name):
    n = 0
    for k in range(a, b):
        n += len(re.findall(r'\b' + re.escape(name) + r'\b', lines[k]))
    return n


def process(lines):
    out_del = set()
    repl = {}
    n = 0
    i = 0
    while i < len(lines):
        m = RND_INLINE.match(lines[i]) or RND_SPLIT_A.match(lines[i])
        i += 1
        if not m:
            continue
        # random var name and the picked-array expr (E._fxX)
        if RND_INLINE.match(lines[i - 1]):
            rname, expr = m.group(1), m.group(2)
            rnd_lines = [i - 1]
        else:
            # split form: 'var R: Int;' precedes; verify
            rname, expr = m.group(1), m.group(2)
            if i < 2 or not RND_SPLIT_T.match(lines[i - 2]) or RND_SPLIT_T.match(lines[i - 2]).group(1) != rname:
                continue
            rnd_lines = [i - 2, i - 1]
        if '.' not in expr:
            continue
        ind = indent(lines[i - 1])
        # collect the cast decls for `expr` in the few lines above the random decl
        decl_lines = {}   # varname -> list of line indexes forming its decl
        j = rnd_lines[0] - 1
        while j >= 0 and rnd_lines[0] - j <= 12:
            s = lines[j]
            if s.strip() and indent(s) < ind:
                break
            cm = CAST_SAME.match(s)
            if cm and cm.group(2) == expr:
                v = cm.group(1)
                dl = [j]
                # if the type was declared on the previous line, mark it too
                if j - 1 >= 0:
                    tm = TYPE_ONLY.match(lines[j - 1])
                    if tm and tm.group(1) == v:
                        dl = [j - 1, j]
                decl_lines[v] = dl
            elif TYPE_ONLY.match(s):
                pass
            j -= 1
        if len(decl_lines) < 2:
            continue
        # the two decls must be adjacent pairs (A decl, B decl) with nothing
        # but optional type-only lines between them and the random decl
        flat = sorted(x for dl in decl_lines.values() for x in dl)
        if flat[-1] != rnd_lines[0] - 1:
            continue
        # find the single indexed use V[R] after the random decl, before scope end
        end = scope_end(lines, i, ind)
        use = None
        for k in range(i, end):
            for um in USE.finditer(lines[k]):
                if um.group(2) == rname and um.group(1) in decl_lines:
                    if use is not None:
                        use = 'MULTI'
                        break
                    use = (k, um.group(1))
            if use == 'MULTI':
                break
        if not use or use == 'MULTI':
            continue
        uk, uv = use
        # every decl var must be used exactly once (the picked one) or zero times
        # within the scope, excluding its own decl lines and the use line's pick
        ok = True
        all_del = set()
        for v, dl in decl_lines.items():
            all_del.update(dl)
            all_del.update(rnd_lines)
            # count occurrences in scope
            cnt = 0
            for k in range(rnd_lines[-1] + 1, end):
                cnt += len(re.findall(r'\b' + re.escape(v) + r'\b', lines[k]))
            # the picked var also appears in its decl? no: decls are 'V = cast' or
            # 'var V: T = cast' / 'var V: T;' — the 'var V: T;' type line contains V.
            # decl lines themselves are before rnd_lines[-1], not counted above.
            expected = 1 if v == uv else 0
            # on the use line, V appears once inside V[R]; after replacement it's gone
            if cnt != expected:
                ok = False
                break
        # also R must appear exactly once after its decl (inside V[R])
        rcnt = 0
        for k in range(rnd_lines[-1] + 1, end):
            rcnt += len(re.findall(r'\b' + re.escape(rname) + r'\b', lines[k]))
        if rcnt != 1:
            ok = False
        if not ok:
            continue
        # replace V[R] on the use line
        newline = re.sub(r'\b' + re.escape(uv) + r'\s*\[\s*' + re.escape(rname) + r'\s*\]',
                         expr + '[Std.random(' + expr + '.length)]', lines[uk], count=1)
        repl[uk] = newline
        out_del.update(all_del)
        n += 1
    out = []
    for k, l in enumerate(lines):
        if k in out_del:
            continue
        out.append(repl.get(k, l))
    return out, n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    ap.add_argument('--files', nargs='*', help='restrict to these files')
    a = ap.parse_args()
    tot = files = 0
    paths = [pathlib.Path(f) for f in a.files] if a.files else sorted(pathlib.Path(a.root).rglob('*.hx'))
    for f in paths:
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
    print(f'{tot} picks folded in {files} files' + (' (dry)' if a.dry else ''))


if __name__ == '__main__':
    main()
