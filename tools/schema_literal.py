#!/usr/bin/env python3
"""Rewrite decompiled `hl.NativeArray` schema-field tables into array literals.

The original source wrote PropTypeDesc.PObj([...]) with an inline array literal of
anonymous structs; the decompiler materialized it as

    var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> =
        new hl.NativeArray<...>(N);
    var8[0] = cast { name: "x", opt: false, type: ... };
    ...
    ... PObj(cast hl.types.ArrayObj.alloc(var8)) ...

which compiles to the same ops except the `schema.fieldsTypes` receiver nullcheck
lands after the array build instead of before it.  A literal inside PObj(...) puts
the receiver load first, matching the original.

Handles nested tables: an element may be a `var v: {...} = cast {};` object whose
`.type` is itself `PObj(cast hl.types.ArrayObj.alloc(inner))` with `inner` another
NativeArray table (recursively inlined).  Only rewrites a table when every index
0..N-1 is assigned exactly once inside the same function, every referenced temp
is used solely for that table, and the table is only consumed via
`hl.types.ArrayObj.alloc(name)`.

usage: schema_literal.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from variants import Source

DECL_RE = re.compile(
    r'var (\w+): hl\.NativeArray<\{ var name: String; var opt: Bool; var type: hxbit\.PropTypeDesc; \}> = '
    r'new hl\.NativeArray<\{ var name: String; var opt: Bool; var type: hxbit\.PropTypeDesc; \}>\((\d+)\);')
ASSIGN_RE = re.compile(r'^(\w+)\[(\d+)\] = (.+);$')
OBJDECL_RE = re.compile(
    r'^var (\w+): \{ var name: String; var opt: Bool; var type: hxbit\.PropTypeDesc; \} = cast \{\};$')
FIELD_RE = re.compile(r'^(\w+)\.(name|opt|type) = (.+);$')
ALLOC_RE = re.compile(r'(?:cast\s+)?hl\.types\.ArrayObj\.alloc\((\w+)\)')
WORD = lambda n: re.compile(r'\b' + re.escape(n) + r'\b')


def line_spans(text):
    """(start,end) char offsets of each line (end excludes newline)."""
    spans = []
    pos = 0
    for l in text.split('\n'):
        spans.append((pos, pos + len(l)))
        pos += len(l) + 1
    return spans


def method_of(offset, methods):
    for m in methods:
        if m.body_start <= offset <= m.end:
            return m
    return None


def process(text):
    src = Source(text)
    methods = [m for c in src.classes for m in c.methods]
    spans = line_spans(text)
    lines = text.split('\n')

    # decls -> table records, scoped per method
    tabs = {}   # name -> dict (unique per method? names like var7 repeat across methods!)
    # key by (method_end, name)
    def key(m, name):
        return (m.end if m else -1, name)

    for i, l in enumerate(lines):
        m = DECL_RE.search(l)
        if not m:
            continue
        off = spans[i][0]
        meth = method_of(off, methods)
        if meth is None:
            continue
        lo, hi = meth.body_start, meth.end
        tabs[key(meth, m.group(1))] = {
            'decl_line': i, 'n': int(m.group(2)), 'name': m.group(1),
            'lo': lo, 'hi': hi, 'entries': {}, 'meth': meth}
    if not tabs:
        return text, 0

    objs = {}
    for i, l in enumerate(lines):
        s = l.strip()
        off = spans[i][0]
        meth = method_of(off, methods)
        if meth is None:
            continue
        lo, hi = meth.body_start, meth.end
        m2 = OBJDECL_RE.match(s)
        if m2:
            objs[key(meth, m2.group(1))] = {'decl_line': i, 'fields': {}, 'lo': lo, 'hi': hi}
        m3 = FIELD_RE.match(s)
        if m3:
            k = key(meth, m3.group(1))
            if k in objs:
                objs[k]['fields'].setdefault(m3.group(2), []).append((i, m3.group(3)))

    for i, l in enumerate(lines):
        s = l.strip()
        m = ASSIGN_RE.match(s)
        if m:
            off = spans[i][0]
            meth = method_of(off, methods)
            if meth is None:
                continue
            k = key(meth, m.group(1))
            if k in tabs:
                tabs[k]['entries'].setdefault(int(m.group(2)), []).append((i, m.group(3)))

    def uses_in(name, lo, hi):
        w = WORD(name)
        return [i for i, l in enumerate(lines)
                if lo <= spans[i][0] <= hi and w.search(l)]

    def subst_expr(expr, k, consumed, depth):
        """Replace alloc(V) inside expr; returns (new_expr, extra_consumed) or (None, None)."""
        out = expr
        extra = set()
        for m in list(ALLOC_RE.finditer(expr)):
            vn = m.group(1)
            cand = [kk for kk in tabs if kk[1] == vn and tabs[kk]['meth'] is tabs[k]['meth']]
            if not cand:
                return None, None
            lit, cons = build_literal(cand[0], consumed | extra, depth + 1)
            if lit is None:
                return None, None
            extra |= cons
            out = out.replace(m.group(0), '(' + lit + ')', 1)
        return out, extra

    def build_literal(tk, consumed, depth):
        if depth > 8:
            return None, 'deep'
        t = tabs[tk]
        n = t['n']
        entries = t['entries']
        if sorted(entries.keys()) != list(range(n)):
            return None, 'indices'
        mycons = {t['decl_line']}
        elems = []
        for idx in range(n):
            lst = entries[idx]
            if len(lst) != 1:
                return None, 'dup'
            li, rhs = lst[0]
            mycons.add(li)
            rhs = rhs.strip()
            mo = re.match(r'^cast \{ name: (.*), opt: (.*), type: (.*) \}$', rhs)
            if mo:
                te, tex = subst_expr(mo.group(3), tk, consumed | mycons, depth)
                if te is None:
                    return None, 'subst'
                mycons |= tex
                elems.append('{ name: %s, opt: %s, type: %s }' % (mo.group(1), mo.group(2), te))
                continue
            mv = re.match(r'^(\w+)$', rhs)
            if mv:
                ov = mv.group(1)
                ok = key(t['meth'], ov)
                info = objs.get(ok)
                if info is None:
                    return None, 'noobj'
                flds = info['fields']
                if set(flds.keys()) != {'name', 'opt', 'type'} or any(len(v) != 1 for v in flds.values()):
                    return None, 'fields'
                u = uses_in(ov, t['lo'], t['hi'])
                allowed = {info['decl_line'], li}
                for fl in flds.values():
                    allowed.add(fl[0][0])
                if set(u) != allowed:
                    return None, 'objuse'
                mycons.add(info['decl_line'])
                for fl in flds.values():
                    mycons.add(fl[0][0])
                ne = flds['name'][0][1].strip()
                oe = flds['opt'][0][1].strip()
                te = flds['type'][0][1].strip()
                te, tex = subst_expr(te, tk, consumed | mycons, depth)
                if te is None:
                    return None, 'subst2'
                mycons |= tex
                elems.append('{ name: %s, opt: %s, type: %s }' % (ne, oe, te))
                continue
            return None, 'rhs'
        lit = '[' + ', '.join(elems) + ']'
        # table var must be used only in consumed lines + alloc sites
        extra_ok = True
        for i in uses_in(t['name'], t['lo'], t['hi']):
            if i in mycons:
                continue
            if not ALLOC_RE.search(lines[i]):
                return None, 'tabuse'
        return lit, mycons

    # top-level: for each alloc site, try to build literal for that table
    replacements = {}
    consumed_lines = set()
    done = set()
    changed = 0
    for i, l in enumerate(lines):
        for m in ALLOC_RE.finditer(l):
            vn = m.group(1)
            off = spans[i][0]
            meth = method_of(off, methods)
            if meth is None:
                continue
            tk = key(meth, vn)
            if tk not in tabs or tk in done:
                continue
            lit, cons = build_literal(tk, set(), 0)
            if lit is None:
                continue
            done.add(tk)
            changed += 1
            consumed_lines |= cons
            # replace ALL alloc(vn) occurrences inside this method
            for j in range(len(lines)):
                if not (tabs[tk]['lo'] <= spans[j][0] <= tabs[tk]['hi']):
                    continue
                for mm in ALLOC_RE.finditer(lines[j]):
                    if mm.group(1) == vn:
                        replacements.setdefault(j, []).append((mm.start(), mm.end(), lit))
    if not changed:
        return text, 0

    out = []
    for i, l in enumerate(lines):
        if i in consumed_lines:
            continue
        if i in replacements:
            for s, e, txt in sorted(replacements[i], key=lambda r: -r[0]):
                l = l[:s] + txt + l[e:]
        out.append(l)
    return '\n'.join(out), changed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_text(errors='ignore')
        nt, n = process(t)
        if n:
            tot += n
            files += 1
            if not a.dry:
                f.write_text(nt)
            print(f'{f}: {n} tables')
    print('rewrote', tot, 'tables in', files, 'files')


if __name__ == '__main__':
    main()
