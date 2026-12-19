#!/usr/bin/env python3
"""Fold decompiler-expanded Tweenie Dynamic-closure temporaries into inline closures.

Original source passed `function(): Dynamic { ... }` / `function(_setV: Dynamic): Void { ... }`
directly as getter/setter args of `create_` / `terminate_` / `Tweenie.inlineL*`.  Haxe wraps
them (Dynamic->Float / Dynamic-param adapters) at the call site, producing the
`InstanceClosure; JNotNull; Null; JAlways; InstanceClosure` pairs seen in the original bytecode.

The decompiler printed those closures as named temporaries:

    var G: (Void -> Dynamic) = () -> EXPR;
    var W: (Void -> Float) = (G == null ? null : () -> cast(G(), Float));   // or if/else
    var S: ((Dynamic) -> Void) = (_setV) -> BODY;
    var T: ((Float) -> Void);
    T = S;
    ... create_(W, T, ...)          // or Tweenie.inlineL357(tw, W, T, ...)

or the shorter form where the Dynamic-typed temps are passed straight to the call:

    var getter1: (Void -> Dynamic) = () -> cast this.root.y;
    var setter1: ((Dynamic) -> Void) = function(_setV: Dynamic) { ... };
    tw.create_(getter1, setter1, ...)

This rewrites the call args to inline `function(): Dynamic { ... }` /
`function(_setV: Dynamic): Void { ... }` and removes the temporaries when unused.

usage: tween_fold.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

CALL_RX = re.compile(r'(?:[\w.\)\]]+\.(?:create_|terminate_)|Tweenie\.inlineL\d+|\binlineL\d+)\s*\(')

TYPE_F_GET = r'\(?\s*Void\s*->\s*Float\s*\)?'
TYPE_F_SET = r'\(\s*\(\s*Float\s*\)\s*->\s*Void\s*\)'


def _split_args(s: str):
    depth = 0
    cur = ''
    instr = None
    i = 0
    while i < len(s):
        c = s[i]
        if instr:
            cur += c
            if c == '\\':
                if i + 1 < len(s):
                    cur += s[i + 1]
                    i += 1
            elif c == instr:
                instr = None
        elif c in '"\'':
            instr = c
            cur += c
        elif c in '([{':
            depth += 1
            cur += c
        elif c in ')]}':
            depth -= 1
            cur += c
        elif c == ',' and depth == 0:
            yield cur
            cur = ''
        else:
            cur += c
        i += 1
    if cur.strip():
        yield cur


def _find_stmt_end(text: str, start: int) -> int:
    """Index just past the `;` terminating the statement starting at `start`."""
    depth = 0
    instr = None
    i = start
    while i < len(text):
        c = text[i]
        if instr:
            if c == '\\':
                i += 1
            elif c == instr:
                instr = None
        elif c in '"\'':
            instr = c
        elif c in '([{':
            depth += 1
        elif c in ')]}':
            depth -= 1
        elif c == ';' and depth == 0:
            return i + 1
        i += 1
    return len(text)


def _decl_at(text: str, pos: int):
    """If `var NAME: TYPE = EXPR;` starts at pos, return info."""
    m = re.match(r'var\s+(\w+)\s*:\s*([^=;\n]+?)\s*=\s*', text[pos:])
    if not m:
        return None
    name = m.group(1)
    typ = ' '.join(m.group(2).split())
    expr_start = pos + m.end()
    expr_end = _find_stmt_end(text, expr_start)
    expr = text[expr_start:expr_end - 1].strip()
    return {'name': name, 'type': typ, 'expr': expr,
            'start': pos, 'end': expr_end}


def _norm_type(t: str) -> str:
    return re.sub(r'\s+', '', t)


def _is_dyn_get(t: str) -> bool:
    return _norm_type(t) in ('Void->Dynamic', '(Void->Dynamic)')


def _is_dyn_set(t: str) -> bool:
    return _norm_type(t) in ('((Dynamic)->Void)', '(Dynamic)->Void')


def _arrow_to_function(expr: str, rettype: str) -> str:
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
    if rettype == 'Void' and params:
        params = ', '.join(
            (p.split(':')[0].strip() + ': Dynamic') if ':' not in p else p
            for p in arglist)
    if body.startswith('{'):
        return 'function(%s): %s %s' % (params, rettype, body)
    if rettype == 'Void':
        return 'function(%s): Void { %s; }' % (params, body)
    return 'function(%s): %s { return %s; }' % (params, rettype, body)


def _call_args(text: str, open_paren: int):
    depth = 0
    instr = None
    i = open_paren
    argstart = open_paren + 1
    args = []
    while i < len(text):
        c = text[i]
        if instr:
            if c == '\\':
                i += 1
            elif c == instr:
                instr = None
        elif c in '"\'':
            instr = c
        elif c == '(':
            depth += 1
        elif c == ')':
            depth -= 1
            if depth == 0:
                args.append(text[argstart:i])
                return [a.strip() for a in args], i + 1
        elif c == ',' and depth == 1:
            args.append(text[argstart:i])
            argstart = i + 1
        i += 1
    return None, open_paren


def fold_body(body: str, stats: dict) -> str:
    for _round in range(10):
        # ---------- collect var declarations (with init) ----------
        # Names repeat across nested closures in one method body; keep ALL decls
        # and resolve a use to the nearest preceding decl at lookup time.
        all_decls = []    # every decl, in source order
        for m in re.finditer(r'(?m)^[ \t]*var\s+\w+\s*:', body):
            vpos = body.index('var', m.start())
            d = _decl_at(body, vpos)
            if not d:
                continue
            all_decls.append(d)

        # brace depth at each position (approx: count {} ignoring strings/comments)
        _depths = None
        def _depth(pos: int) -> int:
            nonlocal _depths
            if _depths is None:
                _depths = [0] * (len(body) + 1)
                d = 0
                instr = None
                i = 0
                while i < len(body):
                    c = body[i]
                    if instr:
                        if c == '\\':
                            i += 1
                        elif c == instr:
                            instr = None
                    elif c in '"\'':
                        instr = c
                    elif c == '{':
                        d += 1
                    elif c == '}':
                        d -= 1
                    _depths[i + 1] = d
                    i += 1
            return _depths[pos]

        def _same_scope(a: int, b: int) -> bool:
            # true if no brace closes below depth(a) between a and b
            bd = _depth(a)
            i = a
            while i < b:
                if _depths[i + 1] < bd:
                    return False
                i += 1
            return True

        def _lookup(name: str, before: int):
            # nearest preceding decl at the SAME brace depth (same block scope)
            best = None
            bd = _depth(before)
            for d in all_decls:
                if d['name'] == name and d['start'] < before \
                        and _depth(d['start']) == bd \
                        and _same_scope(d['start'], before):
                    if best is None or d['start'] > best['start']:
                        best = d
            return best

        # `var G: (Void -> Dynamic);` decl + later `G = EXPR;` assign
        dyn_get_decls = []  # (pos, name, span)
        for m in re.finditer(r'var\s+(\w+)\s*:\s*\(?\s*Void\s*->\s*Dynamic\s*\)?\s*;', body):
            dyn_get_decls.append((m.start(), m.group(1), (m.start(), m.end())))
        dyn_get_assigns = []  # (pos, name, expr, span)
        for m in re.finditer(r'(?m)^[ \t]*(\w+)\s*=\s*', body):
            n = m.group(1)
            st = m.end()
            en = _find_stmt_end(body, st)
            expr = body[st:en - 1].strip()
            dyn_get_assigns.append((m.start(), n, expr, (m.start(), en)))
        # `var S: ((Dynamic) -> Void);` + `S = EXPR;`
        dyn_set_decls = []
        for m in re.finditer(r'var\s+(\w+)\s*:\s*\(\s*\(\s*Dynamic\s*\)\s*->\s*Void\s*\)\s*;', body):
            dyn_set_decls.append((m.start(), m.group(1), (m.start(), m.end())))
        dyn_set_assigns = []
        for m in re.finditer(r'(?m)^[ \t]*(\w+)\s*=\s*', body):
            n = m.group(1)
            st = m.end()
            en = _find_stmt_end(body, st)
            expr = body[st:en - 1].strip()
            dyn_set_assigns.append((m.start(), n, expr, (m.start(), en)))

        # ---------- collect wrap / alias statements ----------
        # wraps[w] = g ; extra_spans[w] = list of (start,end) covering decl+wrap text
        wraps = {}
        aliases = {}
        extra_spans = {}   # name -> list of (start,end)

        wrap_list = []   # (pos, w, g, span)
        for m in re.finditer(
                r'var\s+(\w+)\s*:\s*' + TYPE_F_GET + r'\s*=\s*'
                r'\(\s*(\w+)\s*==\s*null\s*\?\s*null\s*:\s*'
                r'\(\s*\)\s*->\s*cast\s*\(\s*\2\s*\(\s*\)\s*,\s*Float\s*\)\s*\)\s*;',
                body):
            w, g = m.group(1), m.group(2)
            wrap_list.append((m.start(), w, g, (m.start(), m.end())))
            extra_spans.setdefault(w, []).append((m.start(), m.end()))

        alias_list = []  # (pos, t, s, span)

        # if/else getter wrap (W may be declared far earlier; if-block is what matters):
        #   if (G == null) { W = null; } else { W = () -> cast(G(), Float); }
        for m in re.finditer(
                r'if\s*\(\s*(\w+)\s*==\s*null\s*\)\s*\{\s*\n'
                r'[ \t]*(\w+)\s*=\s*null\s*;\s*\n'
                r'[ \t]*\}\s*else\s*\{\s*\n'
                r'[ \t]*(\w+)\s*=\s*\(\s*\)\s*->\s*cast\s*\('
                r'\s*\1\s*\(\s*\)\s*,\s*Float\s*\)\s*;\s*\n'
                r'[ \t]*\}',
                body):
            g, w1, w2 = m.group(1), m.group(2), m.group(3)
            if w1 == w2:
                wrap_list.append((m.start(), w1, g, (m.start(), m.end())))
                # mark W's `var W: (Void->Float);` decl for deletion too
                for dp, tname, dspan in [
                        (mm.start(), mm.group(1), (mm.start(), mm.end()))
                        for mm in re.finditer(
                            r'var\s+(\w+)\s*:\s*' + TYPE_F_GET + r'\s*;', body)]:
                    if tname == w1:
                        extra_spans.setdefault(w1, []).append(dspan)

        # separated decl+assign lookups: return (expr, decl_span, assign_span)
        def _lookup_dg(name: str, before: int):
            # init-form decl
            d = _lookup(name, before)
            if d and _is_dyn_get(d['type']):
                return (d['expr'], (d['start'], d['end']), None)
            # decl `var G: (Void->Dynamic);` + nearest assign before `before`
            dd = None
            bd = _depth(before)
            for dp, n, span in dyn_get_decls:
                if n == name and dp < before and _depth(dp) == bd \
                        and _same_scope(dp, before):
                    if dd is None or dp > dd[0]:
                        dd = (dp, n, span)
            if dd is None:
                return None
            aa = None
            for ap, n, expr, span in dyn_get_assigns:
                if n == name and ap < before and ap > dd[0] and _depth(ap) == bd \
                        and _same_scope(ap, before):
                    if aa is None or ap > aa[0]:
                        aa = (ap, n, expr, span)
            if aa is None:
                return None
            return (aa[2], dd[2], aa[3])

        def _lookup_ds(name: str, before: int):
            d = _lookup(name, before)
            if d and _is_dyn_set(d['type']):
                return (d['expr'], (d['start'], d['end']), None)
            dd = None
            bd = _depth(before)
            for dp, n, span in dyn_set_decls:
                if n == name and dp < before and _depth(dp) == bd \
                        and _same_scope(dp, before):
                    if dd is None or dp > dd[0]:
                        dd = (dp, n, span)
            if dd is None:
                return None
            aa = None
            for ap, n, expr, span in dyn_set_assigns:
                if n == name and ap < before and ap > dd[0] and _depth(ap) == bd \
                        and _same_scope(ap, before):
                    if aa is None or ap > aa[0]:
                        aa = (ap, n, expr, span)
            if aa is None:
                return None
            return (aa[2], dd[2], aa[3])

        # setter alias: `var T: ((Float) -> Void);` decl (possibly far from use)
        # plus a later `T = S;` assignment, or adjacent two-line form, or
        # one-line `var T: ((Float) -> Void) = S;`.
        fset_decls = []   # (pos, name, span) for `var T: ((Float)->Void);`
        for m in re.finditer(
                r'var\s+(\w+)\s*:\s*' + TYPE_F_SET + r'\s*;', body):
            fset_decls.append((m.start(), m.group(1), (m.start(), m.end())))
        assigns = []      # (pos, lhs, rhs, span) for `T = S;` statements
        for m in re.finditer(r'(?m)^[ \t]*(\w+)\s*=\s*(\w+)\s*;', body):
            assigns.append((m.start(), m.group(1), m.group(2), (m.start(), m.end())))
        # adjacent two-line (decl immediately followed by assign) -> one span
        for m in re.finditer(
                r'var\s+(\w+)\s*:\s*' + TYPE_F_SET + r'\s*;\s*\n'
                r'[ \t]*(\w+)\s*=\s*(\w+)\s*;', body):
            t, lhs, s = m.group(1), m.group(2), m.group(3)
            if lhs == t:
                alias_list.append((m.start(), t, s, (m.start(), m.end())))
                extra_spans.setdefault(t, []).append((m.start(), m.end()))
        # one-line decl+init
        for m in re.finditer(
                r'var\s+(\w+)\s*:\s*' + TYPE_F_SET + r'\s*=\s*(\w+)\s*;', body):
            t, s = m.group(1), m.group(2)
            alias_list.append((m.start(), t, s, (m.start(), m.end())))
            extra_spans.setdefault(t, []).append((m.start(), m.end()))
        # separated: for each `T = S;` assign where S is a dyn-set decl name and
        # T has an earlier `var T: ((Float)->Void);` decl, record alias T->S with
        # the ASSIGN span (decl span deleted separately via all_decls? no —
        # `var T: type;` has no init so _decl_at skips it. Track its span here.)
        for ap, lhs, rhs, span in assigns:
            # is rhs a simple name?
            for dp, tname, dspan in fset_decls:
                if tname == lhs and dp < ap:
                    # check there's no other assign to lhs between dp and ap? keep simple
                    alias_list.append((ap, lhs, rhs, span))
                    extra_spans.setdefault(lhs, []).append(dspan)
                    extra_spans.setdefault(lhs, []).append(span)
                    break

        # untyped alias `var T = S;` handled via decls? _decl_at requires ':' so no.
        # Also `T = S;` where T declared earlier untyped-typed? covered above.

        # ---------- find tween calls ----------
        call_edits = []   # (start, end, newtext)
        consumed = {}     # name -> 'get'/'set'

        for m in CALL_RX.finditer(body):
            head = m.group(0)[:m.group(0).index('(')].strip()
            if not (head.endswith('create_') or head.endswith('terminate_')
                    or 'inlineL' in head):
                continue
            open_paren = body.index('(', m.end() - 1)
            args, end = _call_args(body, open_paren)
            if args is None:
                continue
            _ck0 = set(consumed.keys())
            newargs = []
            touched = False
            touched_names = set()
            # instance `x.create_(g, s, ...)` / `x.terminate_(g, s, b)`:
            #   getter=arg0, setter=arg1.
            # static `Tweenie.inlineL*(tw, g, s, ...)`:
            #   getter=arg1, setter=arg2.
            is_static = ('inlineL' in head) or head.startswith('Tweenie')
            goff = 1 if is_static else 0
            for aidx, a in enumerate(args):
                an = a.strip()
                rep = None
                want_get = (aidx == goff)
                want_set = (aidx == goff + 1)
                if re.fullmatch(r'\w+', an) and (want_get or want_set):
                    pos = m.start()
                    # nearest wrap decl for this name before the call
                    wdef = None
                    bd = _depth(pos)
                    for wp, w, g, span in wrap_list:
                        if w == an and wp < pos and _depth(wp) == bd \
                                and _same_scope(wp, pos):
                            if wdef is None or wp > wdef[0]:
                                wdef = (wp, w, g, span)
                    if want_get and wdef is not None:
                        gname = wdef[2]
                        gd = _lookup_dg(gname, wdef[0])
                        if gd and gd[0] != 'null':
                            rep = _arrow_to_function(gd[0], 'Dynamic')
                            consumed[(gname, gd[1][0])] = ('get', gd[1][0], gd[1][1])
                            if gd[2]:
                                consumed[(gname, gd[2][0])] = ('get', gd[2][0], gd[2][1])
                            consumed[(an, wdef[0])] = ('get', wdef[3][0], wdef[3][1])
                            # if/else wrap: also delete `var W: (Void -> Float);` decl
                            for dm in re.finditer(
                                    r'var\s+' + re.escape(an) +
                                    r'\s*:\s*' + TYPE_F_GET + r'\s*;', body):
                                if dm.start() < wdef[0]:
                                    consumed[(an, dm.start())] = \
                                        ('get', dm.start(), dm.end())
                    elif want_get:
                        gd = _lookup_dg(an, pos)
                        if gd and gd[0] != 'null':
                            rep = _arrow_to_function(gd[0], 'Dynamic')
                            consumed[(an, gd[1][0])] = ('get', gd[1][0], gd[1][1])
                            if gd[2]:
                                consumed[(an, gd[2][0])] = ('get', gd[2][0], gd[2][1])
                    # setter: resolve alias chain (nearest alias before call)
                    if want_set and rep is None:
                        sname = an
                        seen = set()
                        chain = []
                        while sname not in seen:
                            seen.add(sname)
                            adf = None
                            for ap, t, s, span in alias_list:
                                if t == sname and ap < pos and _depth(ap) == _depth(pos) \
                                        and _same_scope(ap, pos):
                                    if adf is None or ap > adf[0]:
                                        adf = (ap, t, s, span)
                            if adf is None:
                                break
                            chain.append(adf)
                            sname = adf[2]
                        cand = sname
                        sd = _lookup_ds(cand, pos)
                        if sd and sd[0] != 'null':
                            rep = _arrow_to_function(sd[0], 'Void')
                            consumed[(cand, sd[1][0])] = ('set', sd[1][0], sd[1][1])
                            if sd[2]:
                                consumed[(cand, sd[2][0])] = ('set', sd[2][0], sd[2][1])
                            for ap, t, s, span in chain:
                                consumed[(t, ap)] = ('set', span[0], span[1])
                            ad_an = _lookup(an, pos)
                            if ad_an is not None and _is_dyn_set(ad_an['type']):
                                consumed[(an, ad_an['start'])] = ('set', ad_an['start'], ad_an['end'])
                            elif ad_an is None:
                                # `var T: ((Float)->Void);` decl-only consumed via chain
                                for dp, tname, dspan in fset_decls:
                                    if tname == an and _depth(dp) == _depth(pos) \
                                            and _same_scope(dp, pos):
                                        consumed[(an, dp)] = ('set', dspan[0], dspan[1])
                                        break
                if rep is not None:
                    newargs.append(rep)
                    touched = True
                else:
                    newargs.append(a)
            if touched:
                newcall = body[m.start():open_paren + 1] + ', '.join(newargs) + ')'
                call_edits.append((m.start(), end, newcall,
                                   set(consumed.keys()) - _ck0))

        if not call_edits:
            break

        # ---------- apply edits + delete consumed decls ----------
        # Deletion spans (original coords): for each consumed name, its init-decl
        # span(s) plus extra wrap/alias spans. Only delete a name's decls if the
        # name is not referenced anywhere else in the ORIGINAL body outside:
        #   - its own decl/wrap/alias spans
        #   - the call arg occurrences we are replacing
        # Simplest correct approach: build new body = original minus call_edits
        # minus decl spans; then verify no consumed name remains. If a name
        # remains (used elsewhere), we must NOT have replaced it — but we already
        # decided per-arg. To stay safe, pre-check: count occurrences of each
        # candidate name in body; occurrences inside decl spans of OTHER consumed
        # temps are ok (e.g. G inside W's wrap expr). We handle by deleting ALL
        # consumed spans together then checking leftovers.

        # consumed maps (name, decl_pos) -> (kind, start, end): exact spans to
        # delete. call_edits now carry the consumed keys they used so a bad
        # call can be dropped without losing the good ones.
        # First pass: per-name leftover check, dropping offending calls.
        remaining_calls = list(call_edits)
        for _attempt in range(20):
            del_spans = []
            used_names = set()
            for a, b, t, ckeys in remaining_calls:
                for ck in ckeys:
                    kind, da, db = consumed[ck]
                    del_spans.append((da, db))
                    used_names.add(ck[0])
            del_spans = sorted(set(del_spans))
            merged = []
            for a, b in del_spans:
                if merged and a <= merged[-1][1]:
                    merged[-1] = (merged[-1][0], max(merged[-1][1], b))
                else:
                    merged.append((a, b))
            del_spans = merged

            mask = [False] * len(body)
            for a, b in del_spans:
                for i in range(a, min(b, len(body))):
                    mask[i] = True
            for a, b, _, _ in remaining_calls:
                for i in range(a, min(b, len(body))):
                    mask[i] = True
            masked = ''.join(' ' if mask[i] else c for i, c in enumerate(body))
            bad_names = set()
            for n in used_names:
                for mm in re.finditer(r'\b' + re.escape(n) + r'\b', masked):
                    pre = masked[max(0, mm.start() - 8):mm.start()]
                    if re.search(r'var\s+$', pre):
                        continue
                    bad_names.add(n)
                    break
            if not bad_names:
                break
            # drop calls whose consumed names intersect bad_names
            newcalls = [c for c in remaining_calls
                        if not (set(k[0] for k in c[3]) & bad_names)]
            if len(newcalls) == len(remaining_calls):
                stats['skipped'] = stats.get('skipped', 0) + 1
                break
            stats['dropped'] = stats.get('dropped', 0) + \
                (len(remaining_calls) - len(newcalls))
            remaining_calls = newcalls
        else:
            pass
        if not remaining_calls:
            break

        all_edits = [(a, b, '') for a, b in del_spans] + \
                    [(a, b, t) for a, b, t, _ in remaining_calls]
        all_edits.sort(key=lambda e: e[0], reverse=True)
        nb = body
        for a, b, t in all_edits:
            nb = nb[:a] + t + nb[b:]
        body = nb
        stats['folded'] += len(remaining_calls)
    return body


def fold_text(text: str, stats: dict) -> str:
    src = V.Source(text)
    for cls in src.classes:
        for meth in cls.methods:
            b = text[meth.body_start:meth.end]
            nb = fold_body(b, stats)
            if nb != b:
                text = text[:meth.body_start] + nb + text[meth.end:]
    return text


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    stats = {'folded': 0}
    changed = []
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = f.read_text(errors='ignore')
        nt = fold_text(t, stats)
        if nt != t:
            changed.append(str(f))
            if not a.dry:
                f.write_text(nt)
    print('folded', stats.get('folded', 0), 'call groups in', len(changed), 'files;',
          'skipped', stats.get('skipped', 0))
    for c in changed[:40]:
        print(' ', c)


if __name__ == '__main__':
    main()
