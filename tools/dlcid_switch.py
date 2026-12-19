#!/usr/bin/env python3
"""DLCId installMask switch: rewrite `var x: Int = Type.enumIndex(tool.DLCId.E);
switch (x) { case 0..4: ... }` into an enum-typed switch.

The original bytecode switches on the enum value (`EnumIndex` load + `Switch`),
not on a folded `Int`.  Rewriting keeps a `tool.DLCId` local so the compiler
emits the same EnumIndex dispatch.  Case order 0..4 maps to DLCId declaration
order (RiseOfTheGiant, BadSeed, FatalFalls, TheQueenAndTheSea, Purple).

Idempotent: already-rewritten sites no longer match the pattern.
"""
import argparse, re, sys, pathlib

CASES = ["RiseOfTheGiant", "BadSeed", "FatalFalls", "TheQueenAndTheSea", "Purple"]

# var NAME: Int = Type.enumIndex(tool.DLCId.X);  <newline+indent>  switch (NAME) {
VAR_RE = re.compile(
    r'var (var\d+): Int = Type\.enumIndex\(tool\.DLCId\.(\w+)\);\s*\n(\s*)switch \(\1\) \{'
)
CASE_RE = re.compile(r'^(\s*)case (\d+):')


def rewrite(text: str) -> tuple[str, int]:
    out = []
    pos = 0
    n = 0
    for m in VAR_RE.finditer(text):
        body_start = m.end()          # just after '{'
        i = body_start
        depth = 1
        while i < len(text) and depth:
            c = text[i]
            if c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
            i += 1
        # text[body_start:i-1] is body, text[i-1] is '}'
        body = text[body_start:i - 1]
        lines = body.split('\n')
        chunks = {}
        order = []
        cur = None
        for ln in lines:
            cm = CASE_RE.match(ln)
            if cm:
                cur = int(cm.group(2))
                if cur not in chunks:
                    chunks[cur] = []
                    order.append(cur)
                chunks[cur].append(ln)
            elif cur is not None:
                chunks[cur].append(ln)
        if sorted(chunks) != [0, 1, 2, 3, 4]:
            continue
        indent = m.group(3)
        new_body_lines = []
        for k in range(5):
            for ln in chunks[k]:
                cm = CASE_RE.match(ln)
                if cm:
                    new_body_lines.append(cm.group(1) + 'case ' + CASES[k] + ':')
                else:
                    new_body_lines.append(ln)
        new_switch = (
            'var {0}: tool.DLCId = tool.DLCId.{1};\n{2}switch ({0}) {{\n{3}\n{2}}}'.format(
                m.group(1), m.group(2), indent, '\n'.join(new_body_lines))
        )
        out.append(text[pos:m.start()])
        out.append(new_switch)
        pos = i - 1   # keep the '}' for next iteration? no: we consumed it
        # Actually we must consume the '}' too: pos should be i (after '}')
        pos = i
        n += 1
    out.append(text[pos:])
    return ''.join(out), n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    total = 0
    for p in sorted(pathlib.Path(a.root).rglob('*.hx')):
        t = p.read_text()
        nt, c = rewrite(t)
        if c:
            total += c
            print(f'{p}: {c}')
            if not a.dry:
                p.write_text(nt)
    print('total rewrites:', total)


if __name__ == '__main__':
    main()
