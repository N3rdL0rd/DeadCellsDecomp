#!/usr/bin/env python3
"""Rewrite the materialized-bool wall/collision chain

    X < 0 || X >= M.wid || Y < 0 || Y >= M.hei || M.collisions[X + Y * M.wid] & 1 != 0

into a call to a new `inline` helper on level.LevelMap:

    M.hasColl(X, Y)

The original source used an inline helper whose body is

    if (x >= 0 && x < wid && y >= 0 && y < hei) return collisions[x + y*wid] & 1 != 0;
    return true;

which compiles the chain as a materialized Bool with THREE Bool writes
(the `!= 0` comparison materializes, then the if/else merge writes again),
whereas the expanded `||` chain only produces two.

The helper is appended at the END of the LevelMap class body (member order
in bytecode depends on declaration order).

Idempotent: sites already rewritten contain `.hasColl(` and no longer match
the chain pattern; the helper insertion is guarded.
"""
import re
import sys
import pathlib

CHAIN = re.compile(
    r'([A-Za-z0-9_.\)\]\?]+)\s*<\s*0\s*\|\|\s*'
    r'\1\s*>=\s*([A-Za-z0-9_.\)\]\?]+)\.wid\s*\|\|\s*'
    r'([A-Za-z0-9_.\)\]\?]+)\s*<\s*0\s*\|\|\s*'
    r'\3\s*>=\s*\2\.hei\s*\|\|\s*'
    r'\2\.collisions\[\s*\1\s*\+\s*\3\s*\*\s*\2\.wid\s*\]\s*&\s*1\s*!=\s*0'
)

HELPER = '''
    public inline function hasColl(cx: Int, cy: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & 1 != 0;
        }
        return true;
    }
'''

# class LevelMap ends right before `abstract CollisionData` in this file;
# insert the helper there, NOT before `class CustomStack` (that lands inside
# the CollisionData abstract).
CLASS_END_MARKER = '\n}\n\nabstract CollisionData'


def patch_level_map(path: pathlib.Path) -> int:
    text = path.read_text(encoding='utf8')
    if 'function hasColl(' in text:
        return 0
    idx = text.find(CLASS_END_MARKER)
    if idx < 0:
        raise SystemExit(f'{path}: cannot locate LevelMap class end')
    text = text[:idx] + '\n' + HELPER.rstrip('\n') + text[idx:]
    path.write_text(text, encoding='utf8')
    return 1


def patch_file(path: pathlib.Path, dry: bool) -> int:
    text = path.read_text(encoding='utf8')
    n = 0

    def rep(m):
        nonlocal n
        n += 1
        return f'{m.group(2)}.hasColl({m.group(1)}, {m.group(3)})'

    new = CHAIN.sub(rep, text)
    if n and not dry:
        path.write_text(new, encoding='utf8')
    return n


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
        added = patch_level_map(lm) if not dry else (0 if 'function hasColl(' in lm.read_text() else 1)
        print(f'{lm}: helper {"added" if added else "present"}')
    print(f'TOTAL {total} sites in {files} files' + (' (dry)' if dry else ''))


if __name__ == '__main__':
    main()
