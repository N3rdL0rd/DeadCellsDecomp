#!/usr/bin/env python3
"""Fold decompiler-expanded Tweenie Dynamic-closure wrappers back into inline closures.

Original source passed `function(): Dynamic { return EXPR; }` and
`function(_setV: Dynamic): Void { BODY }` directly as getter/setter args of
`create_` / `terminate_` / `inlineL*` (params are `(Void -> Float)` / `((Float) -> Void)`,
so Haxe emits one JNotNull/InstanceClosure adapter per arg at the call site).

The decompiler printed those adapters as explicit locals:

    var G: (Void -> Dynamic) = () -> EXPR;
    var W: (Void -> Float) = (G == null ? null : () -> cast(G(), Float));
    var S: ((Dynamic) -> Void) = (_setV) -> BODY;
    var T: ((Float) -> Void);
    T = S;
    ... call(W, T, ...)

This removes the four declarations and rewrites the call args to inline
`function(): Dynamic { ... }` / `function(_setV: Dynamic): Void { ... }`.

usage: tween_closure_fold.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

GET_DYN = re.compile(
    r'^(?P<i>[ \t]*)var (?P<g>\w+): \(Void -> Dynamic\) = (?P<ge>.+);\n', re.M)
GET_WRAP = re.compile(
    r'^[ \t]*var (?P<w>\w+): \(Void -> Float\) = \((?P<g2>\w+) == null \? null : \(\) -> cast\((?P=g2)\(\), Float\)\);\n', re.M)
SET_DYN = re.compile(
    r'^(?P<i>[ \t]*)var (?P<s>\w+): \(\(Dynamic\) -> Void\) = (?P<se>.+);\n', re.M)
SET_ALIAS = re.compile(
    r'^[ \t]*var (?P<t>\w+): \(\(Float\) -> Void\);\n[ \t]*\1 = (?P<s2>\w+);\n', re.M)
# if/else getter-wrap variant:
#   var W: (Void -> Float);
#   if (G == null) { W = null; } else { W = () -> cast(G(), Float); }
GET_WRAP_IF = re.compile(
    r'^[ \t]*var (?P<w>\w+): \(Void -> Float\);\n'
    r'[ \t]*if \((?P<g2>\w+) == null\) \{\n'
    r'[ \t]*(?P=w) = null;\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*(?P=w) = \(\) -> cast\((?P=g2)\(\), Float\);\n'
    r'[ \t]*\}\n', re.M)


def _split_args(s: str):
    depth = 0
    cur = ''
    for c in s:
        if c in '([{':
            depth += 1
        elif c in ')]}':
            depth -= 1
        if c == ',' and depth == 0:
            yield cur
            cur = ''
        else:
            cur += c
    if cur.strip():
        yield cur


def _arrow_to_function(expr: str, rettype: str) -> str:
    """`() -> body` / `(a,b) -> body` / `function(...): T { ... }` -> function() form."""
    expr = expr.strip()
    if expr.startswith('function'):
        return expr
    m = re.match(r'^\((?P<args>[^()]*)\)\s*->\s*(?P<body>.+)$', expr, re.S)
    if not m:
        return expr
    args = m.group('args').strip()
    body = m.group('body').strip()
    arglist = [a.strip() for a in _split_args(args)] if args else []
    params = ', '.join(arglist)
    # strip existing type annotations inside params? keep them; Haxe allows `function(_setV: Dynamic)`.
    # Our arg strings may be like `_setV` (untyped) — need Dynamic type for setter.
    if rettype == 'Void' and params and ':' not in params:
        params = ', '.join(p.split(':')[0].strip() + ': Dynamic' if ':' not in p else p for p in arglist)
    if body.startswith('{'):
        return 'function(%s): %s %s' % (params, rettype, body)
    if rettype == 'Void':
        return 'function(%s): Void { %s; }' % (params, body)
    return 'function(%s): %s { return %s; }' % (params, rettype, body)


def _find_decl(text: str, rx: dict, name: str, before: int, after: int = 200):
    """Find `var name: TYPE = expr;` declaration near `before` offset."""
    best = None
    for m in rx.finditer(text):
        nm = m.groupdict().get('g') or m.groupdict().get('s') or m.groupdict().get('w') or m.groupdict().get('t')
        # generic: use last named group that is an identifier
        d = m.groupdict()
        ident = d.get('g') or d.get('s') or d.get('w') or d.get('t') or d.get('s2')
        if ident == name and before - 400 < m.start() < before + after:
            best = m
    return best


def fold_method(body: str, stats: dict) -> str:
    for _ in range(6):
        m_wrap = GET_WRAP.search(body)
        m_wrap_if = GET_WRAP_IF.search(body)
        if m_wrap_if and (not m_wrap or m_wrap_if.start() < m_wrap.start()):
            m_wrap = m_wrap_if
        if not m_wrap:
            return body
        g = m_wrap.group('g2')
        w = m_wrap.group('w')
        # GET_DYN for g must be the immediately preceding decl
        pre = body[:m_wrap.start()]
        m_g = None
        for mm in GET_DYN.finditer(pre):
            if mm.group('g') == g:
                m_g = mm
        if m_g is None:
            # try removing just this wrap? no — skip by advancing
            return body
        # SET_DYN + SET_ALIAS after wrap
        post_start = m_wrap.end()
        post = body[post_start:]
        m_s = SET_DYN.search(post)
        m_t = SET_ALIAS.search(post)
        if m_s is None or m_t is None:
            return body
        if m_s.group('s') != m_t.group('s2'):
            return body
        s, t = m_s.group('s'), m_t.group('t')
        ge = m_g.group('ge').strip()
        se = m_s.group('se').strip()
        # fold call in tail after alias
        tail = body[post_start + m_t.end():]
        new_tail, n = _fold_call(tail, w, t, ge, se, stats)
        if n == 0:
            return body
        # rebuild: keep everything before GET_DYN, then everything from SET_DYN end? No:
        # remove GET_DYN line, GET_WRAP line, SET_DYN line, SET_ALIAS(2 lines).
        # body = pre_of_g + middle(between g end and wrap start? none) ... simplest:
        # delete spans [m_g.start,m_g.end), [m_wrap.start,m_wrap.end), [m_s_abs.start,m_s_abs.end), [m_t_abs.start,m_t_abs.end)
        s_abs = post_start + m_s.start()
        t_abs = post_start + m_t.start()
        t_end = post_start + m_t.end()
        # apply deletions right-to-left
        spans = sorted([(s_abs, s_abs + len(m_s.group(0))),
                        (t_abs, t_end),
                        (m_wrap.start(), m_wrap.end()),
                        (m_g.start(), m_g.end())], reverse=True)
        nb = body
        for a, b in spans:
            nb = nb[:a] + nb[b:]
        # re-find tail in nb: the folded call is somewhere after; easier: rebuild tail separately
        # Instead: apply same deletions to `tail` is wrong since tail was post-alias.
        # Simpler approach: reconstruct = body[:m_g.start()] + new_tail_after_removing_decls
        # We already have new_tail = folded tail (after alias). But there may be text between
        # m_t.end() and where new_tail starts — new_tail IS body[post_start+m_t.end():] folded.
        # And text between m_wrap.end() and m_s.start() (usually nothing) plus between decls.
        # Reconstruct: head = body[:m_g.start()]; middle = body[m_g.end():m_wrap.start()] + body[m_wrap.end():s_abs] + body[t_end:]
        # but new_tail already = folded body[t_end:]? No: tail=body[post_start+m_t.end():] = body[t_end:]
        # new_tail corresponds to body[t_end:] with call folded. So:
        head = body[:m_g.start()]
        mid = body[m_g.end():m_wrap.start()] + body[m_wrap.end():s_abs] + body[s_abs + len(m_s.group(0)):t_abs]
        body = head + mid + new_tail
        stats['folded'] = stats.get('folded', 0) + 1
    return body


def _fold_call(tail: str, w: str, t: str, ge: str, se: str, stats: dict):
    gfun = _arrow_to_function(ge, 'Dynamic')
    sfun = _arrow_to_function(se, 'Void')
    for m in re.finditer(r'(?:Tweenie\.inlineL\d+|[\w.]+\.(?:create_|terminate_))\(', tail):
        start = m.start()
        i = tail.index('(', m.end() - 1)
        depth = 0
        j = i
        instr = None
        while j < len(tail):
            c = tail[j]
            if instr:
                if c == '\\':
                    j += 1
                elif c == instr:
                    instr = None
            elif c in '"\'':
                instr = c
            elif c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
                if depth == 0:
                    break
            j += 1
        call = tail[start:j + 1]
        if re.search(r'\b%s\b' % re.escape(w), call) and re.search(r'\b%s\b' % re.escape(t), call):
            newcall = re.sub(r'\b%s\b' % re.escape(w), lambda _: gfun, call, count=1)
            newcall = re.sub(r'\b%s\b' % re.escape(t), lambda _: sfun, newcall, count=1)
            stats['calls'] = stats.get('calls', 0) + 1
            return tail[:start] + newcall + tail[j + 1:], 1
    return tail, 0


def fold_text(text: str, stats: dict) -> str:
    src = V.Source(text)
    for cls in src.classes:
        for meth in cls.methods:
            b = text[meth.body_start:meth.end]
            nb = fold_method(b, stats)
            if nb != b:
                text = text[:meth.body_start] + nb + text[meth.end:]
    return text


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    stats = {}
    changed = []
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_text(errors='ignore')
        nt = fold_text(t, stats)
        if nt != t:
            changed.append(str(f))
            if not a.dry:
                f.write_text(nt)
    print('folded', stats.get('calls', 0), 'calls in', len(changed), 'files')
    for c in changed[:20]:
        print(' ', c)


if __name__ == '__main__':
    main()
