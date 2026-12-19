#!/usr/bin/env python3
"""Move hoisted `var x: T;` declarations down to their first use.

The decompiler declares every temp at the top of a method.  Haxe allocates a
register when a local is declared, so hoisting shifts every later register
number relative to the original, which declared each local where it first
used it (and often inside a nested block).

For each bare declaration in the leading declaration block of a method, the
declaration is re-inserted immediately before the statement that contains the
name's first occurrence, in the smallest block that encloses all occurrences.

usage: sink_decls.py FILE... [--methods a,b]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

BARE = re.compile(r'[ \t]*var (\w+): ([^\n]*);[ \t]*\n')


def _blocks(s: str) -> list[tuple[int, int]]:
    """(open, close) index pairs for braces outside strings and comments."""
    pairs, stack, i, n = [], [], 0, len(s)
    while i < n:
        c = s[i]
        if c in '\'"':
            q = c
            i += 1
            while i < n and s[i] != q:
                i += 2 if s[i] == '\\' else 1
        elif c == '/' and i + 1 < n and s[i + 1] == '/':
            i = s.find('\n', i)
            if i < 0:
                break
        elif c == '/' and i + 1 < n and s[i + 1] == '*':
            i = s.find('*/', i) + 1
            if i <= 0:
                break
        elif c == '{':
            stack.append(i)
        elif c == '}' and stack:
            pairs.append((stack.pop(), i))
        i += 1
    return pairs


def _indent(line: str) -> int:
    return len(line) - len(line.lstrip(' \t'))


def sink_body(body: str) -> tuple[str, int]:
    """`body` is the braced method block `{ ... }`."""
    if not body.startswith('{'):
        return body, 0
    pos = body.index('\n') + 1 if '\n' in body else len(body)
    head, decls = body[:pos], []
    while True:
        m = BARE.match(body, pos)
        if not m or '=' in m.group(0):
            break
        decls.append((m.group(1), m.group(2)))
        pos = m.end()
    if not decls:
        return body, 0
    rest = body[pos:]
    full = head + rest  # method text without the hoisted block; indices below are into `full`
    off = len(head)
    pairs = sorted(_blocks(full))
    lines_start = [0] + [i + 1 for i, ch in enumerate(full) if ch == '\n']

    def line_start(p: int) -> int:
        return full.rfind('\n', 0, p) + 1

    def line_text(ls: int) -> str:
        e = full.find('\n', ls)
        return full[ls:e if e >= 0 else len(full)]

    inserts: list[tuple[int, int, str]] = []
    top_back: list[tuple[str, str]] = []
    count = 0
    for name, typ in decls:
        occ = [m.start() for m in re.finditer(r'\b' + re.escape(name) + r'\b', full)]
        if not occ:
            continue  # unused (drop_unused handles these)
        chains = [[pr for pr in pairs if pr[0] < p < pr[1]] for p in occ]
        common = chains[0]
        for ch in chains[1:]:
            k = 0
            while k < len(common) and k < len(ch) and common[k] == ch[k]:
                k += 1
            common = common[:k]
        first = chains[0]
        # a switch body only holds case arms: declare outside the whole switch
        while common and line_text(line_start(common[-1][0])).lstrip().startswith(('switch', '} switch')):
            common = common[:-1]
        target_open = common[-1][0] if common else 0
        # statement-level indent of the target block
        after = full.find('\n', target_open) + 1
        nl = after
        while nl < len(full) and not line_text(nl).strip():
            nl = full.find('\n', nl) + 1
        stmt_indent = _indent(line_text(nl))
        if len(first) > len(common):
            ls = line_start(first[len(common)][0])
        else:
            ls = line_start(occ[0])
        # walk up to the head of an if/else chain
        guard = 0
        while line_text(ls).lstrip().startswith('}') and guard < 200:
            prev = ls - 1
            ls = line_start(prev) if prev > 0 else 0
            while ls > 0 and (_indent(line_text(ls)) != stmt_indent or not line_text(ls).strip()):
                ls = line_start(ls - 1)
            guard += 1
            if _indent(line_text(ls)) == stmt_indent and not line_text(ls).lstrip().startswith('}'):
                break
        if _indent(line_text(ls)) != stmt_indent or ls < after:
            top_back.append((name, typ))
            continue
        inserts.append((ls, len(inserts), ' ' * stmt_indent + f'var {name}: {typ};\n'))
        count += 1
    out = full
    for ls, _, text in sorted(inserts, key=lambda x: (-x[0], -x[1])):
        out = out[:ls] + text + out[ls:]
    if top_back:
        ind = body[len(head):len(head) + _indent(body[len(head):])] if False else ''
        first_line = body[len(head):body.find('\n', len(head))] if '\n' in body[len(head):] else ''
        ind = ' ' * _indent(first_line)
        hoist = ''.join(f'{ind}var {n}: {t};\n' for n, t in top_back)
        out = out[:off] + hoist + out[off:]
    return out, count


def process_text(text: str, only: set[str] | None = None) -> tuple[str, int]:
    src = V.Source(text)
    edits, total = [], 0
    for cls in src.classes:
        for m in cls.methods:
            if only is not None and m.name not in only:
                continue
            body = text[m.body_start:m.end]
            nb, n = sink_body(body)
            if n:
                edits.append((m.body_start, m.end, nb))
                total += n
    for a, b, nb in sorted(edits, reverse=True):
        text = text[:a] + nb + text[b:]
    return text, total


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('files', nargs='+')
    ap.add_argument('--methods', default='')
    a = ap.parse_args()
    only = set(a.methods.split(',')) if a.methods else None
    for f in a.files:
        p = pathlib.Path(f)
        new, n = process_text(p.read_text(), only)
        if n:
            p.write_text(new)
        print(f'{p}: moved {n} declarations')


if __name__ == '__main__':
    main()
