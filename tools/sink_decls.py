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

CONST_INIT = re.compile(r'[ \t]*var (\w+): ([^\n=]+?) = (-?\d+(?:\.\d+)?|true|false|null|"[^"\n]*");[ \t]*\n')
SINK_CONST = False  # net negative on its own (see git log); kept for experiments
MERGE_INIT = True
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



def _balanced(body: str) -> bool:
    """The braced block must end exactly at the brace that closes its first `{`."""
    if not body.startswith('{'):
        return False
    return any(o == 0 and c == len(body.rstrip()) - 1 for o, c in _blocks(body))


def _indent(line: str) -> int:
    return len(line) - len(line.lstrip(' \t'))


def sink_body(body: str) -> tuple[str, int]:
    """`body` is the braced method block `{ ... }`."""
    if not _balanced(body):
        return body, 0
    pos = body.index('\n') + 1 if '\n' in body else len(body)
    head, decls = body[:pos], []
    while True:
        m = BARE.match(body, pos)
        if m and '=' not in m.group(0):
            decls.append((m.group(1), m.group(2), None))
            pos = m.end()
            continue
        m = CONST_INIT.match(body, pos) if SINK_CONST else None
        if not m:
            break
        decls.append((m.group(1), m.group(2), m.group(3)))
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
    merges: list[tuple[int, int, str]] = []
    top_back: list[tuple[str, str, str | None]] = []
    count = 0
    for name, typ, init in decls:
        occ = [m.start() for m in re.finditer(r'\b' + re.escape(name) + r'\b', full)]
        if not occ:
            continue  # unused (drop_unused handles these)
        if re.search(r'\bvar ' + re.escape(name) + r'\b', full) or re.search(r'[(,]\s*' + re.escape(name) + r'\s*:', full):
            top_back.append((name, typ, init))  # shadowed/redeclared in a nested scope: leave hoisted
            continue
        chains = [[pr for pr in pairs if pr[0] < p < pr[1]] for p in occ]
        common = chains[0]
        for ch in chains[1:]:
            k = 0
            while k < len(common) and k < len(ch) and common[k] == ch[k]:
                k += 1
            common = common[:k]
        first = chains[0]
        # a switch body only holds case arms: declare outside the whole switch
        def _opener(pr):
            return line_text(line_start(pr[0])).strip()
        while common and (re.search(r'\bswitch\b', _opener(common[-1])) or (
                init is not None and re.match(r'(?:\}\s*)?(?:while|for|do)\b', _opener(common[-1])))):
            common = common[:-1]  # switch arms hold no declarations; constants must not be re-initialised per iteration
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
            top_back.append((name, typ, init))
            continue
        # `x = expr;` as the first statement in the declaring block: declare it right there
        le = full.find('\n', ls)
        line = full[ls:le if le >= 0 else len(full)]
        am = re.match(r'([ \t]*)' + re.escape(name) + r' = (.+);$', line)
        if MERGE_INIT and am and not re.search(r'\b' + re.escape(name) + r'\b', am.group(2)) and len(first) == len(common) and ls == line_start(occ[0]) and occ[0] == ls + len(am.group(1)):
            merges.append((ls, le if le >= 0 else len(full), f'{am.group(1)}var {name}: {typ} = {am.group(2)};'))
        else:
            decl_text = f'var {name}: {typ} = {init};' if init is not None else f'var {name}: {typ};'
            inserts.append((ls, len(inserts), ' ' * stmt_indent + decl_text + '\n'))
        count += 1
    # one descending pass: positions refer to `full`, so later edits go first.
    # at equal start a merge (line replacement) is applied before inserts, which then land above it.
    edits = [(m[0], 0, 0, m[1], m[2]) for m in merges] + [(i[0], 1, -i[1], i[0], i[2]) for i in inserts]
    out = full
    for start, _, _, end, text in sorted(edits, key=lambda e: (-e[0], e[1], e[2])):
        out = out[:start] + text + out[end:]
    if top_back:
        ind = body[len(head):len(head) + _indent(body[len(head):])] if False else ''
        first_line = body[len(head):body.find('\n', len(head))] if '\n' in body[len(head):] else ''
        ind = ' ' * _indent(first_line)
        hoist = ''.join(f'{ind}var {n}: {t}' + (f' = {i}' if i is not None else '') + ';\n' for n, t, i in top_back)
        out = out[:off] + hoist + out[off:]
    return out, count


_BARE_ANY = re.compile(r'^([ \t]*)var (\w+): ([^\n=]*);[ \t]*\n', re.M)


def merge_body(body: str) -> tuple[str, int]:
    """`var x: T;` + the next statement `x = e;` in the same block  ->  `var x: T = e;`."""
    if not _balanced(body):
        return body, 0
    pairs = sorted(_blocks(body))

    def chain(p: int):
        return tuple(pr for pr in pairs if pr[0] < p < pr[1])

    edits, n = [], 0
    for m in _BARE_ANY.finditer(body):
        indent, name, typ = m.group(1), m.group(2), m.group(3)
        occ = re.search(r'\b' + re.escape(name) + r'\b', body[m.end():])
        if not occ:
            continue
        p = m.end() + occ.start()
        ls = body.rfind('\n', 0, p) + 1
        le = body.find('\n', p)
        line = body[ls:le if le >= 0 else len(body)]
        am = re.match(r'([ \t]*)' + re.escape(name) + r' = (.+);$', line)
        if not am or am.group(1) != indent or p != ls + len(indent):
            continue
        if chain(m.start()) != chain(p):
            continue
        edits.append((m.start(), m.end(), ''))
        edits.append((ls, le, f'{indent}var {name}: {typ} = {am.group(2)};'))
        n += 1
    for a, b, text in sorted(edits, reverse=True):
        body = body[:a] + text + body[b:]
    return body, n


def process_merge(text: str) -> tuple[str, int]:
    src = V.Source(text)
    edits, total = [], 0
    for cls in src.classes:
        for m in cls.methods:
            body = text[m.body_start:m.end]
            nb, n = merge_body(body)
            if n:
                edits.append((m.body_start, m.end, nb))
                total += n
    for a, b, nb in sorted(edits, reverse=True):
        text = text[:a] + nb + text[b:]
    return text, total


_TERN = re.compile(
    r'^(?P<i>[ \t]*)if \((?P<c>[^\n]+)\) \{\n'
    r'(?P=i)    (?P<n>\w+) = (?P<a>[^\n]+);\n'
    r'(?P=i)\} else \{\n'
    r'(?P=i)    (?P=n) = (?P<b>[^\n]+);\n'
    r'(?P=i)\}\n', re.M)


def ternary_body(body: str) -> tuple[str, int]:
    """`var x: T;` + `if (c) { x = a; } else { x = b; }`  ->  `var x: T = (c ? a : b);`

    The original wrote `var x = c ? a : b`, which allocates x before the condition's temporaries."""
    if not _balanced(body):
        return body, 0
    edits, n = [], 0
    for m in _TERN.finditer(body):
        indent, name = m.group('i'), m.group('n')
        # the declaration must sit in the run of declaration lines directly above the `if`
        pos, decl = m.start(), None
        while True:
            prev_end = pos - 1
            if prev_end < 0:
                break
            ps = body.rfind('\n', 0, prev_end) + 1
            line = body[ps:pos]
            dm = re.match(r'([ \t]*)var (\w+): ([^\n=]*);[ \t]*\n$', line)
            if dm and dm.group(1) == indent:
                if dm.group(2) == name:
                    decl = (ps, pos, dm.group(3))
                    break
            elif not re.match(re.escape(indent) + r'var \w+: [^\n]*;[ \t]*\n$', line):
                break
            pos = ps
        if not decl or re.search(r'\b' + re.escape(name) + r'\b', m.group('c')):
            continue
        cond = m.group('c')
        edits.append((decl[0], decl[1], ''))
        edits.append((m.start(), m.end(), f"{indent}var {name}: {decl[2]} = ({cond} ? {m.group('a')} : {m.group('b')});\n"))
        n += 1
    for a, b, text in sorted(edits, reverse=True):
        body = body[:a] + text + body[b:]
    return body, n


def process_ternary(text: str) -> tuple[str, int]:
    src = V.Source(text)
    edits, total = [], 0
    for cls in src.classes:
        for m in cls.methods:
            body = text[m.body_start:m.end]
            nb, n = ternary_body(body)
            if n:
                edits.append((m.body_start, m.end, nb))
                total += n
    for a, b, nb in sorted(edits, reverse=True):
        text = text[:a] + nb + text[b:]
    return text, total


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
    ap.add_argument('--merge-only', action='store_true', help='only merge `var x: T;` + `x = e;` pairs')
    ap.add_argument('--ternary', action='store_true', help='turn declaration + two-branch assignment into a ternary initializer')
    a = ap.parse_args()
    only = set(a.methods.split(',')) if a.methods else None
    for f in a.files:
        p = pathlib.Path(f)
        new, n = (process_ternary(p.read_text()) if a.ternary else process_merge(p.read_text()) if a.merge_only else process_text(p.read_text(), only))
        if n:
            p.write_text(new)
        print(f'{p}: moved {n} declarations')


if __name__ == '__main__':
    main()
