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


def process_text(text, fname, counts):
    """Return (new_text, n_replacements). Edits collected then applied."""
    # never fold inside the HSprite/HSpriteBE definitions themselves
    if fname.endswith(('slib/HSprite.hx', 'slib/HSpriteBE.hx')):
        return text, 0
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
        # head must be `null` or a simple identifier equal to L
        if head != 'null':
            if head != L or not re.fullmatch(r'[A-Za-z_]\w*', head):
                pos = start + 1
                continue
        # l-arg: 'null' when head=='null' else head
        if head == 'null':
            if L != 'null':
                pos = start + 1
                continue
            l_arg = 'null'
        else:
            l_arg = head
        # tail
        tail_start = end + 1
        tail = text[tail_start:tail_start + 12000]
        dm = re.search(r'if \(!' + re.escape(X) + r'\.destroyed && ' + re.escape(X) +
                       r'\.lib != null && ' + re.escape(X) + r'\.groupName != null\) \{', tail)
        if not dm:
            pos = start + 1
            continue
        se = re.search(r'\} else \{\s*' + re.escape(X) + r'\.setEmptyTexture\(\);\s*\}', tail)
        if not se:
            pos = start + 1
            continue
        tail_end = tail_start + se.end()
        gsec = tail[:dm.start()]
        body = tail[dm.start():se.end()]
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
    # apply edits right-to-left
    for s, e, r in sorted(edits, reverse=True):
        text = text[:s] + r + text[e:]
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
