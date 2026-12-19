#!/usr/bin/env python3
"""Whole-tree codemod: `(cast ownerN : Entity).bump(...)` for weapon-template
locals.

In `tool/weap/**` (and a few others) the decompiler emits the weapon-template
local `var ownerN: en.Hero = this.owner;` and later `ownerN.bump(dx, dy, ig)`.
The original bytecode dispatches that call with `CallMethod` proto field#53
(virtual bump); the en.Hero-typed local makes Haxe emit a devirtualized
`Call4 en.Hero.bump`.  Casting the receiver to Entity at the call site restores
CallMethod.  Verified in toylab: `(cast e : Entity).bump` emits a bare
CallMethod with no SafeCast and no extra ops.

Scope: every method that declares `var ownerN: en.Hero = this.owner` AND calls
`ownerN.bump(` on it.  `this.owner.bump` and `e.bump` (Entity-typed params)
are untouched.  Every method matching this pattern in the tree is currently
unmatched, so the rewrite can only fix or leave unchanged the bump hunk;
methods that regress for other reasons are handled by gate_methods.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from variants import Source

ROOT = Path(__file__).resolve().parent.parent / 'deadcells' / 'src' / 'game'

HERO_DECL_RE = re.compile(r'var\s+(\w+)\s*:\s*en\.Hero\s*=\s*this\.owner')


def rewrite_method(text, method):
    body = text[method.body_start:method.end]
    hero_vars = set(HERO_DECL_RE.findall(body))
    if not hero_vars:
        return text, 0
    pat = re.compile(
        r'\b(' + '|'.join(re.escape(v) for v in sorted(hero_vars, key=len, reverse=True)) + r')\s*\.\s*bump\s*\(')
    newbody, n = pat.subn(lambda m: f'(cast {m.group(1)} : Entity).bump(', body)
    if not n:
        return text, 0
    return text[:method.body_start] + newbody + text[method.end:], n


def main():
    root = Path(sys.argv[sys.argv.index('--root') + 1]) if '--root' in sys.argv else ROOT
    dry = '--dry' in sys.argv
    total_calls = total_methods = 0
    for path in sorted(root.rglob('*.hx')):
        text = path.read_text()
        if '.bump(' not in text or 'this.owner' not in text:
            continue
        try:
            src = Source(text)
        except Exception:
            continue
        changed = False
        for c in src.classes:
            for m in c.methods:
                if not m.braced:
                    continue
                text, n = rewrite_method(text, m)
                if n:
                    changed = True
                    total_calls += n
                    total_methods += 1
                    print(f'{path.relative_to(root)} {c.name}.{m.name}: {n} call(s)')
        if changed and not dry:
            path.write_text(text)
    print(f'{total_methods} methods, {total_calls} calls rewritten' + (' (dry)' if dry else ''))


if __name__ == '__main__':
    main()
