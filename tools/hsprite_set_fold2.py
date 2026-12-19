#!/usr/bin/env python3
"""Fold expanded `HSprite.set(l, g, frame)` bodies back into `X.set(l, g, frame)` calls.

The decompiler inlines `HSprite.set` (and `HSpriteBE.set`-like shapes) at call sites.
Two families are recognised, both ending in the tell-tale tail
`if (!X.destroyed && X.lib != null && X.groupName != null) { ... X.setFrame(F); } else { X.setEmptyTexture(); }`:

  * `if (L != null) { if (L.pages == null || ...) throw "sprite sheet ..."; ... X.lib = L; ... }`
    -> `X.set(L, G, F)`   (L may be the literal `null`, a SpriteLib variable, or `this.field.lib`-style exprs we skip)

The `l` argument is recovered from the `if (L != null)` head; it must equal the
right-hand side of `X.lib = <expr>;` inside the block (or be `null` when the head is
`null` and the assignment is `X.lib = null;`).

`g` is recovered from the group-name section between the two blocks: the RHS of the
single `X.groupName = E;` assignment inside the trailing `if (...) { ... }` (covers
literal flips `X.groupName != "g"`, nullable vars `G != null && G != X.groupName`,
hoisted `tmp = X.groupName; if (tmp != "g")`, and the `g == null` -> `X.groupName = null`
case where the section's only assignment is `X.groupName = null`).

`frame` is recovered from `.frames[F]` / `X.setFrame(F)` inside the tail; literal `0`
is omitted (default). `stopAllAnims` is only emitted when the tail contains the
`stopWithoutStateAnims`/`get_anim` block.

Only blocks whose `if` head is a plain `L != null` (or `null != null`) with `L` a
simple identifier or `null` are folded; anything else is left untouched.
"""
import re, sys, pathlib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from variants import Source

THROW = 'sprite sheet has no backing texture'


def find_matching_brace(s, open_idx):
    depth = 0
    i = open_idx
    instr = False
    esc = False
    while i < len(s):
        c = s[i]
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == '"':
                instr = False
        else:
            if c == '"':
                instr = True
            elif c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
                if depth == 0:
                    return i
        i += 1
    return -1


def line_indent(text, pos):
    ls = text.rfind('\n', 0, pos) + 1
    prefix = text[ls:pos]
    if prefix.strip():
        return None
    return prefix


def cond_group_expr(cond, X):
    """Extract g from the group-name if-condition, or None if unrecognised."""
    c = cond.strip()
    # `null != null && X.groupName != null` -> g = null (Beholder clear case)
    if re.fullmatch(r'null != null && ' + re.escape(X) + r'\.groupName != null', c):
        return 'null'
    # `G != null && G != X.groupName` (or reversed) -> g = G
    m = re.fullmatch(r'(.+?) != null && \1 != ' + re.escape(X) + r'\.groupName', c)
    if m:
        return m.group(1).strip()
    m = re.fullmatch(re.escape(X) + r'\.groupName != (.+)', c)
    if m:
        return m.group(1).strip()
    m = re.fullmatch('(.+?) != ' + re.escape(X) + r'\.groupName', c)
    if m:
        return m.group(1).strip()
    return None


def split_statements(seg):
    """Split a whitespace/comment-free-of-braces segment into top-level statements."""
    # segments here contain no braces except the trailing if-block which we handle separately
    parts = []
    depth = 0
    cur = []
    instr = False
    esc = False
    i = 0
    while i < len(seg):
        c = seg[i]
        if instr:
            cur.append(c)
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == '"':
                instr = False
            i += 1
            continue
        if c == '"':
            instr = True
            cur.append(c)
            i += 1
            continue
        if c in '([{':
            depth += 1
        elif c in ')]}':
            depth -= 1
        if c == ';' and depth == 0:
            parts.append(''.join(cur).strip())
            cur = []
        else:
            cur.append(c)
        i += 1
    rest = ''.join(cur).strip()
    if rest:
        parts.append(rest)
    return parts


def extract_group(gsec, X):
    """Return (g_expr, keep_statements) or None."""
    # gsec = statements between the `if (L != null) {...}` block and the
    # `if (!X.destroyed && ...)` guard. It ends with exactly one
    # `if (COND) { X.groupName = E; }` (possibly preceded by hoisted temp
    # assignments/decls). Everything before that if is `keep`.
    # Find the LAST top-level `if (` in gsec whose body is `{ X.groupName = E; }`.
    # Simplest robust approach: find `X.groupName = E;` occurrences; require exactly one.
    ams = list(re.finditer(re.escape(X) + r'\.groupName = ([^;]+);', gsec))
    if len(ams) != 1:
        return None
    am = ams[0]
    E = am.group(1).strip()
    # scan backwards from am for the enclosing `if (` at depth 0 of gsec
    # walk chars of gsec[:am.start()], tracking brace depth; find last 'if' at depth 0
    pre = gsec[:am.start()]
    depth = 0
    instr = False
    esc = False
    if_pos = -1
    i = 0
    while i < len(pre):
        c = pre[i]
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == '"':
                instr = False
            i += 1
            continue
        if c == '"':
            instr = True
        elif c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
        elif depth == 0 and pre.startswith('if', i) and (i == 0 or not (pre[i-1].isalnum() or pre[i-1] == '_')) \
                and i + 2 < len(pre) and pre[i+2] == ' ' and pre[i+3] == '(':
            if_pos = i
        i += 1
    if if_pos < 0:
        return None
    # match the ')' of the if condition
    j = if_pos + 3
    d = 0
    instr = False
    esc = False
    while j < len(pre):
        c = pre[j]
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == '"':
                instr = False
        else:
            if c == '"':
                instr = True
            elif c == '(':
                d += 1
            elif c == ')':
                d -= 1
                if d == 0:
                    break
        j += 1
    cond = pre[if_pos + 4:j].strip()
    between = pre[j + 1:]
    if between.strip() != '{':
        return None
    post = gsec[am.end():].lstrip()
    if not post.startswith('}'):
        return None
    # statements AFTER the group-if but before the guard: must be bare `var x: T;`
    mid = post[1:].strip()
    if mid:
        for st in split_statements(mid):
            if not re.fullmatch(r'var\s+[A-Za-z_]\w*(\s*:\s*[^=;]+)?', st):
                return None
    keep = pre[:if_pos].strip()
    return E, keep, cond



DYN_NULL_DECL = re.compile(r'var\s+([A-Za-z_]\w*)\s*:\s*Dynamic\s*=\s*null\s*;')


def dyn_null_names(text):
    """Names declared as `var NAME: Dynamic = null;` anywhere in the file."""
    return {m.group(1) for m in DYN_NULL_DECL.finditer(text)}


def process_be(text, fname):
    """Fold expanded `X.set(l, g, f)` bodies of HSpriteBE (changed-flag form).

    Shape (decompiler output of inlined HSpriteBE.set):

        var CH: Bool = false;               (or `var CH: Bool;` + `CH = false;`)
        if (L != null && X.lib != L) { ...; X.lib = L; ...; X.updateTile(); }
        if (G != null && G != X.groupName) { CH = true; X.groupName = G; }
        if (F != X.frame) { CH = true; X.frame = F; }
        if (!X.destroyed && X.groupName != null && CH) {
            ... X.updateTile(); if (X.onFrameChange != null) { X.onFrameChange(); }
        }

    -> `X.set(L, G[, F])`, dropping the CH decl/assignments.
    """
    if fname.endswith(('slib/HSprite.hx', 'slib/HSpriteBE.hx')):
        return text, 0
    edits = []
    n = 0
    pos = 0
    dyn_nulls = dyn_null_names(text)
    head_re = re.compile(r'if \(([^{}()\n]+?) != null && ([A-Za-z_]\w*)\.lib != ([^{}()\n]+?)\) \{')
    while True:
        m = head_re.search(text, pos)
        if not m:
            break
        start = m.start()
        head = m.group(1).strip()
        X = m.group(2)
        lib_cmp = m.group(3).strip()
        brace = m.end() - 1
        end = find_matching_brace(text, brace)
        if end < 0:
            pos = start + 1
            continue
        blk = text[brace:end]
        lm = re.search(re.escape(X) + r'\.lib = ([^;]+);', blk)
        if not lm or 'updateTile' not in blk:
            pos = start + 1
            continue
        L = lm.group(1).strip()
        if L != head:
            pos = start + 1
            continue
        # the `X.lib != <expr>` operand must be the same lib expr (or `null`
        # when head is a Dynamic-null decl, which the decompiler prints as null)
        if lib_cmp != head and not (head in dyn_nulls and lib_cmp == 'null'):
            pos = start + 1
            continue
        if head in dyn_nulls:
            l_arg = 'null'
        elif re.fullmatch(r'[A-Za-z_][\w.\[\]()]*', head):
            l_arg = head
        else:
            pos = start + 1
            continue
        tail_start = end + 1
        tail = text[tail_start:tail_start + 12000]
        gm = re.search(r'if \(([^{}()\n]+?) != null && \1 != ' + re.escape(X) +
                       r'\.groupName\) \{[^{}]*' + re.escape(X) + r'\.groupName = [^;]+;\s*\}', tail)
        G = None
        gsec_end = None
        fm2 = None
        if gm:
            G = gm.group(1).strip()
            gsec_end = gm.end()
        else:
            fm2 = re.search(r'if \(' + re.escape(X) + r'\.groupName != ([^;{}]+?)\) \{'
                            r'[^{}]*' + re.escape(X) + r'\.groupName = [^;]+;\s*\}', tail)
            if fm2:
                G = fm2.group(1).strip()
                gsec_end = fm2.end()
        if G is None or gsec_end is None or re.search(r'[;{}]', G):
            pos = start + 1
            continue
        rest = tail[gsec_end:gsec_end + 4000]
        F = None
        fr_end = None
        ffm = re.search(r'if \(([^{}()\n]+?) != ' + re.escape(X) + r'\.frame\) \{'
                        r'[^{}]*' + re.escape(X) + r'\.frame = [^;]+;\s*\}', rest)
        if ffm:
            F = ffm.group(1).strip()
            fr_end = ffm.end()
        else:
            ffm = re.search(r'if \(' + re.escape(X) + r'\.frame != ([^;{}\n]+?)\) \{\s*'
                        r'(?:[A-Za-z_]\w*\s*=\s*true\s*;\s*)?' + re.escape(X) +
                        r'\.frame = [^;]+;\s*\}', rest)
            if ffm:
                fv = ffm.group(1).strip()
                F = fv if fv != '0' else None
                fr_end = ffm.end()
        gmbody = (gm.group(0) if gm else (fm2.group(0) if fm2 else ''))
        chm = re.search(r'([A-Za-z_]\w*)\s*=\s*true\s*;', gmbody)
        if chm is None:
            pos = start + 1
            continue
        CH = chm.group(1)
        after = rest[fr_end:] if fr_end is not None else rest
        gm2 = re.search(r'if \(!' + re.escape(X) + r'\.destroyed && ' + re.escape(X) +
                        r'\.groupName != null && ' + re.escape(CH) + r'\) \{', after)
        if not gm2:
            pos = start + 1
            continue
        gend = find_matching_brace(after, after.index('{', gm2.end() - 1))
        if gend < 0:
            pos = start + 1
            continue
        guard_end = gend + 1
        gbody = after[gm2.end():gend]
        if 'updateTile' not in gbody or 'onFrameChange' not in gbody:
            pos = start + 1
            continue
        tail_end = tail_start + gsec_end + (fr_end or 0) + gend + 1
        pre = text[:start]
        ch_start = start
        dm = list(re.finditer(r'[ \t]*var\s+' + re.escape(CH) +
                              r'\s*:\s*Bool\s*=\s*false\s*;\s*\n', pre))
        if dm and not pre[dm[-1].end():start].strip():
            ch_start = dm[-1].start()
        else:
            dm2 = list(re.finditer(r'[ \t]*var\s+' + re.escape(CH) +
                                   r'\s*:\s*Bool\s*;\s*\n[ \t]*' + re.escape(CH) +
                                   r'\s*=\s*false\s*;\s*\n', pre))
            if dm2 and not pre[dm2[-1].end():start].strip():
                ch_start = dm2[-1].start()
        indent = line_indent(text, start)
        if indent is None:
            pos = start + 1
            continue
        args = [l_arg, G]
        if F is not None and F != '0':
            args.append(F)
        call = f'{X}.set(' + ', '.join(args) + ');'
        edits.append((ch_start, tail_end, indent + call + '\n'))
        pos = tail_end
        n += 1
        if head in dyn_nulls:
            rest = text[:start] + text[tail_end:]
            decl_spans = [mm.span() for mm in re.finditer(
                r'var\s+' + re.escape(head) + r'\s*:\s*Dynamic\s*=\s*null\s*;', rest)]
            other = [mm for mm in re.finditer(r'\b' + re.escape(head) + r'\b', rest)
                     if not any(s <= mm.start() < e for s, e in decl_spans)]
            if not other:
                cands = list(re.finditer(r'[ \t]*var\s+' + re.escape(head) +
                                         r'\s*:\s*Dynamic\s*=\s*null\s*;\s*\n', text[:start]))
                if cands:
                    edits.append((cands[-1].start(), cands[-1].end(), ''))
    for s, e, r in sorted(edits, reverse=True):
        text = text[:s] + r + text[e:]
    return text, n


def process_text(text, fname, counts):
    """Return (new_text, n_replacements). Edits collected then applied."""
    # never fold inside the HSprite/HSpriteBE definitions themselves
    if fname.endswith(('slib/HSprite.hx', 'slib/HSpriteBE.hx')):
        return text, 0
    dyn_nulls = dyn_null_names(text)
    edits = []
    pos = 0
    n = 0
    while True:
        m = re.search(r'if \(([^{}()\n]+?) != null\) \{', text[pos:])
        if not m:
            break
        start = pos + m.start()
        head = m.group(1).strip()
        brace = pos + m.end() - 1
        end = find_matching_brace(text, brace)
        if end < 0:
            pos = start + 1
            continue
        blk = text[brace:end]
        if THROW not in blk:
            pos = start + 1
            continue
        lm = re.search(r'([A-Za-z_]\w*)\.lib = ([^;]+);', blk)
        if not lm:
            pos = start + 1
            continue
        X, L = lm.group(1), lm.group(2).strip()
        # head must be `null`, a simple identifier equal to L, or a
        # `var NAME: Dynamic = null;` decl (inlined set(null,...) where the
        # decompiler materialised the null literal as a Dynamic local)
        dyn_decl = None
        if head != 'null':
            if head == L and re.fullmatch(r'[A-Za-z_]\w*', head):
                l_arg = head
            elif head in dyn_nulls and L == head:
                l_arg = 'null'
                dyn_decl = head
            else:
                pos = start + 1
                continue
        else:
            if L != 'null':
                pos = start + 1
                continue
            l_arg = 'null'
        # tail
        tail_start = end + 1
        tail = text[tail_start:tail_start + 12000]
        dm = re.search(r'if \(!' + re.escape(X) + r'\.destroyed && ' + re.escape(X) +
                       r'\.lib != null && ' + re.escape(X) + r'\.groupName != null\) \{', tail)
        if dm:
            se = re.search(r'\} else \{\s*' + re.escape(X) + r'\.setEmptyTexture\(\);\s*\}', tail)
            if not se:
                pos = start + 1
                continue
            tail_end = tail_start + se.end()
            gsec = tail[:dm.start()]
            body = tail[dm.start():se.end()]
        else:
            # nested variant: `if (!X.destroyed) { if (X.lib != null) { if (X.groupName != null) {...} else setEmpty } else setEmpty } else setEmpty`
            nm = re.search(r'if \(!' + re.escape(X) + r'\.destroyed\) \{\s*if \(' +
                           re.escape(X) + r'\.lib != null\) \{\s*if \(' + re.escape(X) +
                           r'\.groupName != null\) \{', tail)
            if not nm:
                pos = start + 1
                continue
            dm_start = nm.start()
            # the nested if ends with THREE `} else { X.setEmptyTexture(); }` closers
            # (group/lib/destroyed); take the LAST one's end within the next 8k chars
            # but bounded: the outermost else is followed by a non-else statement.
            elses = list(re.finditer(r'\}\s*else\s*\{\s*' + re.escape(X) +
                                     r'\.setEmptyTexture\(\);\s*\}', tail[nm.end():nm.end() + 8000]))
            if len(elses) < 3:
                pos = start + 1
                continue
            # outermost else = the one whose match ends the whole statement;
            # it is the LAST of the three consecutive closers. Take the 3rd match
            # only if the text right after it does not continue the pattern.
            e3 = elses[2]
            nest_end = nm.end() + e3.end()
            # verify nothing but whitespace/comments between the 3 closers' nesting:
            # cheap check: the substring between e2.end and e3.start must be only
            # closing braces + whitespace (the `} else {` of outer levels)
            between = tail[nm.end() + elses[1].end():nm.end() + elses[2].start()]
            if re.sub(r'[}\s]', '', between):
                pos = start + 1
                continue
            between2 = tail[nm.end() + elses[0].end():nm.end() + elses[1].start()]
            if re.sub(r'[}\s]', '', between2):
                pos = start + 1
                continue
            tail_end = tail_start + nest_end
            gsec = tail[:dm_start]
            body = tail[dm_start:nest_end]
        # frame expr
        fm = re.search(r'\.frames\[([^\]]+)\]', body)
        F = fm.group(1).strip() if fm else None
        if F is None:
            sfm = re.search(re.escape(X) + r'\.setFrame\(([^)]*)\)', body)
            F = sfm.group(1).strip() if sfm else None
        # stopAllAnims?
        stop = ('stopWithoutStateAnims' in body) or ('get_anim' in body) or ('_animManager' in body)
        # group expr
        g = extract_group(gsec, X)
        if g is None:
            pos = start + 1
            continue
        E_rhs, keep, cond = g
        G = cond_group_expr(cond, X)
        if G is None:
            # fall back to the assignment RHS (covers `tmp != E` hoisted forms)
            G = E_rhs
            # hoisted form assigns the SAME expr to groupName; but verify cond
            # mentioned a temp != E — accept only simple conds
            if not re.fullmatch(r'[A-Za-z_]\w* != [^;{}]+', cond) and \
               not re.fullmatch(r'[^;{}]+ != [A-Za-z_]\w*', cond):
                pos = start + 1
                continue
        # sanity: G should be 'null', a literal, or an identifier/expression without ';{}'
        if re.search(r'[;{}]', G):
            pos = start + 1
            continue
        # indentation
        indent = line_indent(text, start)
        if indent is None:
            pos = start + 1
            continue
        args = [l_arg, G]
        if F is not None and F != '0':
            args.append(F)
        if stop:
            args.append('true')
        call = f'{X}.set(' + ', '.join(args) + ');'
        replacement = ''
        if keep:
            for st in split_statements(keep):
                if not st.endswith(';'):
                    st += ';'
                replacement += indent + st + '\n'
        replacement += indent + call + '\n'
        # replace from line start? keep preceding whitespace: start is at 'if'
        edits.append((start, tail_end, replacement.rstrip('\n')))
        pos = tail_end
        n += 1
        if dyn_decl:
            # delete the `var NAME: Dynamic = null;` decl if the name has no
            # other uses outside the replaced region (decl occurrences excluded)
            rest = text[:start] + text[tail_end:]
            decl_spans = [mm.span() for mm in re.finditer(
                r'var\s+' + re.escape(dyn_decl) + r'\s*:\s*Dynamic\s*=\s*null\s*;', rest)]
            other = [mm for mm in re.finditer(r'\b' + re.escape(dyn_decl) + r'\b', rest)
                     if not any(s <= mm.start() < e for s, e in decl_spans)]
            if not other:
                cands = list(re.finditer(r'[ \t]*var\s+' + re.escape(dyn_decl) +
                                         r'\s*:\s*Dynamic\s*=\s*null\s*;\s*\n', text[:start]))
                if cands:
                    dd = cands[-1]
                    edits.append((dd.start(), dd.end(), ''))
    # apply edits right-to-left
    for s, e, r in sorted(edits, reverse=True):
        text = text[:s] + r + text[e:]
    text, nbe = process_be(text, fname)
    n += nbe
    # second pass: already-folded `X.set(NAME, ...)` sites where NAME is a
    # `var NAME: Dynamic = null;` decl -> literal null arg + drop the decl
    dyn_nulls = dyn_null_names(text)
    for name in sorted(dyn_nulls, key=len, reverse=True):
        pat = re.compile(r'\.set\(\s*' + re.escape(name) + r'\s*(,|\))')
        newtext = pat.sub(lambda mm: '.set(null' + mm.group(1), text)
        if newtext == text:
            continue
        decl_spans = [mm.span() for mm in re.finditer(
            r'var\s+' + re.escape(name) + r'\s*:\s*Dynamic\s*=\s*null\s*;', newtext)]
        ok = True
        for um in re.finditer(r'\b' + re.escape(name) + r'\b', newtext):
            if not any(s <= um.start() < e for s, e in decl_spans):
                ok = False
                break
        if not ok:
            continue
        newtext = re.sub(r'[ \t]*var\s+' + re.escape(name) +
                         r'\s*:\s*Dynamic\s*=\s*null\s*;\s*\n', '', newtext)
        text = newtext
        n += 1
    return text, n


def main():
    root = pathlib.Path(sys.argv[sys.argv.index('--root') + 1]) if '--root' in sys.argv else pathlib.Path('deadcells/src/game')
    dry = '--dry' in sys.argv
    total = 0
    files_changed = 0
    for f in sorted(root.rglob('*.hx')):
        t = f.read_text(errors='ignore')
        try:
            src = Source(t)
        except Exception:
            src = None
        new, c = process_text(t, str(f), None)
        if c:
            # sanity: parse result
            if src is not None:
                try:
                    Source(new)
                except Exception as ex:
                    print(f'SKIP {f}: result does not parse: {ex}')
                    continue
            files_changed += 1
            total += c
            print(f'{f}: {c}')
            if not dry:
                f.write_text(new)
    print('TOTAL', total, 'files', files_changed, 'dry' if dry else '')


if __name__ == '__main__':
    main()
