#!/usr/bin/env python3
"""Rewrite materialized-bool collision chains on level.LevelMap into inline helper calls.

The original source used inline helpers on LevelMap; the decompiler printed their
expanded `||` / `&&` bodies.  The expanded `||` chain used directly as a branch
condition compiles to short-circuit jumps WITHOUT the three Bool materializations
the helper body produces, so every such site mismatches.

Forms rewritten (map = any expr with .wid/.hei/.collisions, x/y = simple exprs
like `cx`, `cx2`, `cy + 1`, `(var8 + 1)`):

    X < 0 || X >= M.wid || Y < 0 || Y >= M.hei || M.collisions[X + Y*M.wid] & 1 != 0
        -> M.hasColl(X, Y)
    ... & N != 0   (N != 1)
        -> M.hasCollMask(X, Y, N)
    ... & N == V
        -> M.hasCollEq(X, Y, N, V)

Helpers are appended at the END of the LevelMap class body (member order in
bytecode depends on declaration order).  Idempotent: rewritten sites contain
`.hasColl`/`.hasCollMask`/`.hasCollEq` and no longer match; helper insertion is
guarded.
"""
import re
import sys
import pathlib

# x / y expressions: identifier/dotted path optionally followed by ` + N` / ` - N`
# (also parenthesized forms are tolerated via the idx check below).
EXPR = r'[A-Za-z_][A-Za-z0-9_.]*(?:\s*[+\-]\s*\d+)?'

CHAIN = re.compile(
    r'(?P<x>' + EXPR + r')\s*<\s*0\s*\|\|\s*'
    r'(?P=x)\s*>=\s*(?P<m>[A-Za-z_][A-Za-z0-9_.?\)\]]*)\.wid\s*\|\|\s*'
    r'(?P<y>' + EXPR + r')\s*<\s*0\s*\|\|\s*'
    r'(?P=y)\s*>=\s*(?P=m)\.hei\s*\|\|\s*'
    r'(?P=m)\.collisions\[(?P<idx>[^\]\n]+)\]\s*&\s*'
    r'(?P<mask>\d+)\s*(?P<op>==|!=)\s*(?P<val>\d+)'
)


def norm(s: str) -> str:
    return re.sub(r'[\s()]+', '', s)


def expected_idx(x: str, y: str, m: str) -> str:
    return norm(f'{x}+{y}*{m}.wid')


def patch_file(path: pathlib.Path, dry: bool) -> int:
    text = path.read_text(encoding='utf8')
    n = 0

    def rep(m):
        nonlocal n
        x, y, mm = m.group('x'), m.group('y'), m.group('m')
        idx = norm(m.group('idx'))
        # accept `x + y * m.wid` modulo parens/spaces; also bare `x+y*m.wid`
        if idx != expected_idx(x, y, mm) and idx != norm(f'{x}+{y}*{mm}.wid'):
            return m.group(0)
        mask, op, val = int(m.group('mask')), m.group('op'), int(m.group('val'))
        xs, ys = x.strip(), y.strip()
        if op == '!=' and val == 0:
            if mask == 1:
                call = f'{mm}.hasColl({xs}, {ys})'
            else:
                call = f'{mm}.hasCollMask({xs}, {ys}, {mask})'
        elif op == '==':
            call = f'{mm}.hasCollEq({xs}, {ys}, {mask}, {val})'
        else:
            return m.group(0)
        n += 1
        return call

    new = CHAIN.sub(rep, text)
    if n and not dry:
        path.write_text(new, encoding='utf8')
    return n


HELPERS = '''
    public inline function hasCollMask(cx: Int, cy: Int, mask: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask != 0;
        }
        return true;
    }

    public inline function hasCollEq(cx: Int, cy: Int, mask: Int, v: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask == v;
        }
        return true;
    }
'''

CLASS_END_MARKER = '\n}\n\nabstract CollisionData'


def patch_level_map(path: pathlib.Path, dry: bool) -> int:
    text = path.read_text(encoding='utf8')
    if 'function hasCollMask(' in text:
        return 0
    idx = text.find(CLASS_END_MARKER)
    if idx < 0:
        raise SystemExit(f'{path}: cannot locate LevelMap class end')
    if not dry:
        text = text[:idx] + HELPERS.rstrip('\n') + text[idx:]
        path.write_text(text, encoding='utf8')
    return 1


def main():
    root = pathlib.Path(sys.argv[sys.argv.index('--root') + 1] if '--root' in sys.argv else 'deadcells/src/game')
    dry = '--dry' in sys.argv
    total = 0
    files = 0
    for p in sorted(root.rglob('*.hx')):
        c = patch_file(p, dry)
        if c:
            files += 1
            total += c
            print(f'{p}: {c}')
    lm = root / 'level' / 'LevelMap.hx'
    if lm.exists():
        added = patch_level_map(lm, dry)
        print(f'{lm}: helpers {"added" if added else "present"}')
    print(f'TOTAL {total} sites in {files} files' + (' (dry)' if dry else ''))


if __name__ == '__main__':
    main()
