#!/usr/bin/env python3
"""Lever: restore `++` (Incr opcode) that the decompiler expanded into `x = x + 1`.

Two rewrite families, both verified against Haxe 4.0.5 -> HashLink opcodes:

A) `__uid` init. Original source was `this.__uid = (SEQ << 24) | (++hxbit.Serializer.UID)`.
   Decompiled text:
       var varM: Int = hxbit.Serializer.UID + 1;
       hxbit.Serializer.UID = varM;
       this.__uid = varK | varM;        (or `varK = varK | varM;` then `this.__uid = varK;`)
   emits Field/Add/GetGlobal/SetField instead of Field/Incr/SetField.
   Rewrite: drop the two temp lines, replace the single `varM` use in the Or-expr
   with `(++hxbit.Serializer.UID)`.

B) `unserialize` byte reads. Original source was `input.get(__ctx.inPos++)`.
   Decompiled text (5 declaration shapes, all followed by a single `.get*(inPosN)` use):
       var inPosN: Int = __ctx.inPos;
       var varK: Int = inPosN;                  -- optional alias (always dead)
       __ctx.inPos = inPosN + 1;
       ... X.get(inPosN) ...
   emits Field/Int1/Add/SetField before the get; original is Field/Mov/Incr/SetField.
   Rewrite: drop the decl lines, replace `.get*(inPosN)` with `.get*(__ctx.inPos++)`.

Idempotent: patterns only match the expanded forms; running twice changes nothing.
"""
import re
import sys
import pathlib

DECL_UID = re.compile(
    r'[ \t]*var (\w+): Int = hxbit\.Serializer\.UID \+ 1;\n'
    r'[ \t]*hxbit\.Serializer\.UID = \1;\n'
)

# inPos declaration shapes -> (regex, group index of the inPos var name)
INPOS_PATTERNS = [
    # var inPosN: Int = __ctx.inPos;\n var varK: Int = inPosN;\n __ctx.inPos = inPosN + 1;
    (re.compile(
        r'[ \t]*var (inPos\w*): Int = __ctx\.inPos;\n'
        r'[ \t]*var (\w+): Int = \1;\n'
        r'[ \t]*__ctx\.inPos = \1 \+ 1;\n'
    ), 1),
    # var inPosN: Int = __ctx.inPos;\n __ctx.inPos = inPosN + 1;
    (re.compile(
        r'[ \t]*var (inPos\w*): Int = __ctx\.inPos;\n'
        r'[ \t]*__ctx\.inPos = \1 \+ 1;\n'
    ), 1),
    # var inPosN: Int;\n inPosN = __ctx.inPos;\n var varK: Int;\n varK = inPosN;\n __ctx.inPos = inPosN + 1;
    (re.compile(
        r'[ \t]*var (inPos\w*): Int;\n'
        r'[ \t]*\1 = __ctx\.inPos;\n'
        r'[ \t]*var (\w+): Int;\n'
        r'[ \t]*\2 = \1;\n'
        r'[ \t]*__ctx\.inPos = \1 \+ 1;\n'
    ), 1),
    # inPosN = __ctx.inPos;\n varK = inPosN;\n __ctx.inPos = inPosN + 1;   (plain assigns)
    (re.compile(
        r'[ \t]*(inPos\w*) = __ctx\.inPos;\n'
        r'[ \t]*\w+ = \1;\n'
        r'[ \t]*__ctx\.inPos = \1 \+ 1;\n'
    ), 1),
    # var inPosN: Int;\n inPosN = __ctx.inPos;\n __ctx.inPos = inPosN + 1;
    (re.compile(
        r'[ \t]*var (inPos\w*): Int;\n'
        r'[ \t]*\1 = __ctx\.inPos;\n'
        r'[ \t]*__ctx\.inPos = \1 \+ 1;\n'
    ), 1),
]

GET_USE = re.compile(r'\.get(\w*)\(')


def rewrite_uid(text: str) -> tuple[str, int]:
    """Apply the __uid ++ rewrite once per pass; loop inside."""
    count = 0
    while True:
        for m in DECL_UID.finditer(text):
            v = m.group(1)
            window = text[m.end():m.end() + 600]
            uses = [mm for mm in re.finditer(r'\b' + re.escape(v) + r'\b', window)]
            if len(uses) != 1:
                continue
            um = uses[0]
            # guard: the temp name must not be reused later in the function
            # (spine skeleton-parsing vars reuse decompiler temp names like var5/var6).
            if re.search(r'\b' + re.escape(v) + r'\b', text[m.end() + um.end():m.end() + um.end() + 40000]):
                continue
            ls = window.rfind('\n', 0, um.start()) + 1
            nl = window.find('\n', um.end())
            le = nl if nl != -1 else len(window)
            stmt = window[ls:le]
            # must be an Or-expression assignment mentioning v: 'X | v;' or 'v | X;'
            if not re.search(r'\|\s*' + re.escape(v) + r'\s*;|\b' + re.escape(v) + r'\s*\|', stmt):
                continue
            if not re.match(r'\s*\w', stmt):
                continue
            new_stmt = re.sub(r'\b' + re.escape(v) + r'\b', '(++hxbit.Serializer.UID)', stmt, count=1)
            s_abs = m.end() + ls
            e_abs = m.end() + le
            text = text[:m.start()] + text[m.end():s_abs] + new_stmt + text[e_abs:]
            count += 1
            break
        else:
            return text, count


def rewrite_inpos(text: str) -> tuple[str, int]:
    count = 0
    while True:
        progress = False
        for pat, gidx in INPOS_PATTERNS:
            for m in pat.finditer(text):
                v = m.group(gidx)
                window = text[m.end():m.end() + 3000]
                # the inPos var must be used exactly once in the window
                if len(re.findall(r'\b' + re.escape(v) + r'\b', window)) != 1:
                    continue
                um = re.search(r'\.get(\w*)\(' + re.escape(v) + r'\)', window)
                if not um:
                    continue
                abs_use = m.end() + um.start()
                g = um.group(1)
                text = (text[:m.start()] + text[m.end():abs_use]
                        + f'.get{g}(__ctx.inPos++)'
                        + text[abs_use + len(um.group(0)):])
                count += 1
                progress = True
                break
            if progress:
                break
        if not progress:
            return text, count


def process(path: pathlib.Path, dry: bool) -> tuple[int, int]:
    text = path.read_text(encoding='utf8', errors='replace')
    orig = text
    text, c1 = rewrite_uid(text)
    text, c2 = rewrite_inpos(text)
    if text != orig and not dry:
        path.write_text(text, encoding='utf8')
    return c1, c2


def main():
    args = [a for a in sys.argv[1:]]
    dry = '--dry' in args
    root = pathlib.Path('deadcells/src/game')
    if '--root' in args:
        root = pathlib.Path(args[args.index('--root') + 1])
    total_uid = total_inpos = 0
    files = sorted(root.rglob('*.hx'))
    for f in files:
        c1, c2 = process(f, dry)
        if c1 or c2:
            print(f'{f}: uid={c1} inpos={c2}')
        total_uid += c1
        total_inpos += c2
    print(f'TOTAL uid={total_uid} inpos={total_inpos}' + (' (dry)' if dry else ''))


if __name__ == '__main__':
    main()
