#!/usr/bin/env python3
"""Replace inlined HSprite.set(null, g, f) expansions with `X.set(null, g, f)` calls.

The expansion is the decompiled body of `HSprite.set` with l=null inlined by the
decompiler. Signature: a statement `if (null != null) {` whose body contains
`null.pages == null` throw and ends with `X.lib = null;`, followed by the
`if (G != null && G != X.groupName)` / `if (!X.destroyed ...)` tail ending in
`} else { X.setEmptyTexture(); }`.

We locate the `X.lib = null;` assignment, walk back to the `if (null != null) {`,
extract X (the receiver, e.g. `outlineDummy2`), G (group expr), F (frame expr),
then brace-match to the end of the whole set() body and replace with
`X.set(null, G, F);`.
"""
import re, sys, pathlib

def find_matching_brace(s, open_idx):
    depth = 0
    i = open_idx
    instr = False
    esc = False
    while i < len(s):
        c = s[i]
        if instr:
            if esc: esc = False
            elif c == '\\': esc = True
            elif c == '"': instr = False
        else:
            if c == '"': instr = True
            elif c == '{': depth += 1
            elif c == '}':
                depth -= 1
                if depth == 0: return i
        i += 1
    return -1

def process(text):
    out = []
    pos = 0
    changed = 0
    while True:
        # find `if (null != null) {`
        m = re.search(r'if \(null != null\) \{', text[pos:])
        if not m:
            out.append(text[pos:])
            break
        start = pos + m.start()
        brace = pos + m.end() - 1  # index of '{'
        # check body contains the pages throw and `.lib = null;`
        end = find_matching_brace(text, brace)
        if end < 0:
            out.append(text[pos:start+1]); pos = start+1; continue
        body = text[brace:end]
        if 'pages == null || null.pages.length == 0' not in body or '.lib = null;' not in body:
            out.append(text[pos:end+1]); pos = end+1; continue
        # Extract receiver X from `X.lib = null;`
        mm = re.search(r'([A-Za-z_][\w.\[\]]*)\.lib = null;', body)
        if not mm:
            out.append(text[pos:end+1]); pos = end+1; continue
        X = mm.group(1)
        # The tail after the first `}` (end of if-null block) continues with
        # `if (G != null && G != X.groupName)` ... `} else { X.setEmptyTexture(); }`
        tail_start = end + 1
        # find `X.setEmptyTexture();` within next ~4000 chars, then its enclosing `} else {`
        seg = text[tail_start:tail_start+6000]
        sm = re.search(r'\} else \{\s*' + re.escape(X) + r'\.setEmptyTexture\(\);\s*\}', seg)
        if not sm:
            out.append(text[pos:end+1]); pos = end+1; continue
        tail_end = tail_start + sm.end()
        # Extract G: from `if (G != null && G != X.groupName)` in seg
        gm = re.search(r'if \(([^;{}]+?) != null && \1 != ' + re.escape(X) + r'\.groupName\)', seg[:sm.start()])
        G = None
        if gm:
            G = gm.group(1).strip()
        else:
            # fallback: `if (G == null) { X.groupName = null;` inside first block
            gm2 = re.search(r'if \(([^;{}]+?) == null\) \{\s*' + re.escape(X) + r'\.groupName = null;', body)
            if gm2: G = gm2.group(1).strip()
        # Extract F: from `frames[F]` or `setFrame(F)` in seg
        fm = re.search(r'\.frames\[([^\]]+)\]', seg[:sm.start()])
        F = fm.group(1).strip() if fm else '0'
        if G is None:
            out.append(text[pos:end+1]); pos = end+1; continue
        # Build replacement: `X.set(null, G, F);` — but need to keep indentation of `if (null...`
        indent = re.match(r'[ \t]*', text[pos:start]).group(0)
        # Actually `start` is at `if`, indent is before it; find line start
        line_start = text.rfind('\n', 0, start) + 1
        indent = text[line_start:start]
        repl = f'{indent}{X}.set(null, {G}, {F});'
        out.append(text[pos:start])
        out.append(repl)
        pos = tail_end
        changed += 1
    return ''.join(out), changed

def main():
    total = 0
    for f in pathlib.Path('deadcells/src/game').rglob('*.hx'):
        t = f.read_text(errors='ignore')
        nt, c = process(t)
        if c:
            f.write_text(nt)
            total += c
            print(f'{f}: {c}')
    print('TOTAL', total)

if __name__ == '__main__':
    main()
