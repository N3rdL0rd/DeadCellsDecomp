#!/usr/bin/env python3
"""Fix the Fx-style function-helper prelude: restore dropped/duplicated `pow`/`rad` decls.

The decompiler prints a per-function block of function-alias locals
(`var wrap = MLib.fwrap; var sqrt = Math.sqrt; ... var rad = MLib.toRad;
var mod = MLib.sMod; ...`).  In the original bytecode the alias list always
contains `std.math_pow` between `toRad` and `sMod`; the decompiler sometimes
(1) drops the `var pow` line entirely, or (2) emits `var rad` twice around it
(`rad; pow; rad; mod`).  Both produce a StaticClosure order that never matches.

This codemod, inside every function body of every .hx file:
  * if the prelude has `var rad ... toRad;` then `var mod ... sMod;` but NO
    `var pow ... Math.pow;`, insert `var pow: ((Float, Float) -> Float) = Math.pow;`
    right after the LAST `var rad` line before `var mod`.
  * if the prelude has `var rad; var pow; var rad; var mod` (duplicate rad),
    delete the SECOND `var rad` line.

Idempotent: a second run finds `var pow` present / no duplicate rad and changes
nothing.  Only touches lines matching the exact helper-alias decl text.

usage: fx_pow_rad.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

RAD = 'var rad: ((Float) -> Float) = MLib.toRad;'
POW = 'var pow: ((Float, Float) -> Float) = Math.pow;'
MOD = 'var mod: ((Float, Float) -> Float) = MLib.sMod;'
# a "prelude" alias line: `        var NAME: TYPE = EXPR;` where EXPR mentions MLib/Math/Lib/Color/MathEx
ALIAS = re.compile(r'^(\s*)var \w+: [^;=]+= [^;]*(?:MLib|Math\.|Lib\.|Color\.|MathEx\.)[^;]*;\s*$')


def fix_function(lines, start, end):
    """Return (new_lines, n_inserted, n_removed) for body lines[start:end]."""
    body = lines[start:end]
    # locate the contiguous-ish alias prelude: alias lines among first 80 lines
    alias_idx = [i for i, l in enumerate(body[:90]) if ALIAS.match(l)]
    if not alias_idx:
        return lines, 0, 0
    # restrict to the leading run of alias decls; the run may contain a few
    # non-alias local decls (e.g. `var int = (v)->v`, `var assetsFxTile = ...`)
    # interleaved, so just take alias indices up to the first big gap (>6 lines)
    # or up to where a non-var statement appears.
    run = []
    prev = alias_idx[0] - 1
    for i in alias_idx:
        if i - prev <= 8:
            run.append(i)
            prev = i
        else:
            break
    if not run:
        return lines, 0, 0
    # drop run entries that come after the first non-var/non-alias statement
    # inside the span (keeps the prelude contiguous)
    first_bad = None
    for j in range(run[0], run[-1] + 1):
        st = body[j].strip()
        if st and not st.startswith('var ') and not st.startswith('//'):
            first_bad = j
            break
    if first_bad is not None:
        run = [i for i in run if i < first_bad]
        if not run:
            return lines, 0, 0
    texts = [body[i].strip() for i in run]
    has_rad = any(t == RAD for t in texts)
    has_pow = any(t == POW for t in texts)
    has_mod = any(t == MOD for t in texts)
    if not (has_rad and has_mod):
        return lines, 0, 0
    inserted = removed = 0
    out = list(body)
    if has_pow:
        # remove duplicate rad lines inside the run (keep first)
        seen_rad = False
        for i in reversed(run):
            if out[i].strip() == RAD:
                if seen_rad:
                    del out[i]
                    removed += 1
                    run.remove(i)
                    # indices after i shift; adjust run entries > i
                    run = [j - 1 if j > i else j for j in run]
                else:
                    seen_rad = True
        return lines[:start] + out + lines[end:], 0, removed
    # no pow: insert after last rad before first mod
    rad_positions = [i for i in run if out[i].strip() == RAD]
    mod_positions = [i for i in run if out[i].strip() == MOD]
    if not rad_positions or not mod_positions:
        return lines, 0, 0
    last_rad = max(p for p in rad_positions if p < min(mod_positions))
    indent = re.match(r'^(\s*)', out[last_rad]).group(1)
    out.insert(last_rad + 1, indent + POW)
    inserted = 1
    return lines[:start] + out + lines[end:], inserted, removed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    total_ins = total_rem = 0
    files_changed = 0
    for path in sorted(root.rglob('*.hx')):
        lines = path.read_text().split('\n')
        # function starts: lines at indent-4 'function name('
        starts = []
        for i, l in enumerate(lines):
            if re.match(r'    (?:public|private|protected|static|override|inline|final|\s)*function \w+\s*\(', l):
                starts.append(i)
        starts.append(len(lines))
        new_lines = lines
        ins = rem = 0
        # process from last to first so indices stay valid
        for k in range(len(starts) - 2, -1, -1):
            s, e = starts[k], starts[k + 1]
            new_lines, i2, r2 = fix_function(new_lines, s, e)
            ins += i2; rem += r2
        if ins or rem:
            files_changed += 1
            total_ins += ins; total_rem += rem
            print(f'{path}: +{ins} pow, -{rem} dup rad')
            if not a.dry:
                path.write_text('\n'.join(new_lines))
    print(f'{files_changed} files, {total_ins} pow inserted, {total_rem} dup rad removed')


if __name__ == '__main__':
    main()
