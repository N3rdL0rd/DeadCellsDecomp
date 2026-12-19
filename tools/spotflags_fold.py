#!/usr/bin/env python3
"""Fold expanded SpotFlags bit-tests into the original opcode shape.

Decompiler output at each site:

    if (SF != null) {
        var BITS: Int = (K > 31 ? SF.high : SF.low);   // or (31 < K ? ...)
        B = BITS & 1 << K != 0;
    } else {
        B = false;
    }

The original bytecode evaluates `SF != null && (K>31 ? high : low) & 1<<K != 0`
as ONE condition: JNull -> shared Bool False, JSGte 31,k / Shl 1,k kept dynamic,
JEq materializing the Bool.  Haxe emits that shape for the && form, not for the
nested if/else expansion (which yields JNotEq or extra Bool writes), and it
constant-folds literal K unless K is routed through a local variable.

Rewrite to:

    var spotK: Int = K;                                          // literal K only
    if (SF != null && (KEXPR > 31 ? SF.high : SF.low) & 1 << KEXPR != 0) {
        B = true;
    } else {
        B = false;
    }

or single-line `if (...) { B = true; } else { B = false; }`.

Idempotent: rewritten sites no longer match the two-line pattern.
"""

import argparse
import re
from pathlib import Path

IFNULL = re.compile(r'^(?P<indent>\s*)if \((?P<sf>\w+) != null\) \{\s*$')
# if/else-statement bits select:
#   if (COND) { BITS = SF.high; } else { BITS = SF.low; }
IF_BITS = re.compile(r'^(?P<indent>\s*)if \((?P<cond>[^()]*?)\) \{\s*$')
BITS_HIGH = re.compile(r'^\s*(?P<bits>\w+)\s*=\s*(?P<sf>\w+)\.high;\s*$')
BITS_LOW = re.compile(r'^\s*(?P<bits2>\w+)\s*=\s*(?P<sf2>\w+)\.low;\s*$')
TERNARY = re.compile(
    r'^(?P<indent>\s*)var\s+(?P<bits>\w+)\s*:\s*Int\s*=\s*\((?P<cond>[^()]*?)\?\s*(?P<sf2>\w+)\.high\s*:\s*(?P=sf2)\.low\);\s*$'
)
ASSIGN = re.compile(
    r'^(?P<indent>\s*)(?P<lhs>[\w\.]+)\s*=\s*(?P<bits>\w+)\s*&\s*1\s*<<\s*(?P<k>[^;]+?)\s*!=\s*0;\s*$'
)
ELSE_OPEN = re.compile(r'^\s*\} else \{\s*$')
FALSE_ASSIGN = re.compile(r'^\s*(?P<lhs>[\w\.]+)\s*=\s*false;\s*$')
CLOSE_BRACE = re.compile(r'^\s*\}\s*$')
COND_K = re.compile(r'^(?:31\s*<\s*(?P<k1>[\w\.]+)|(?P<k2>[\w\.]+)\s*>\s*31)$')


def k_of(cond: str):
    m = COND_K.match(cond.strip())
    return (m.group('k1') or m.group('k2')).strip() if m else None


def is_literal(k: str) -> bool:
    return re.fullmatch(r'\d+', k.strip()) is not None


def next_code(lines, i):
    j = i + 1
    while j < len(lines) and not lines[j].strip():
        j += 1
    return j


def try_rewrite(lines, i, spotk_used):
    """If lines[i] starts a spot-test block, return (new_lines, next_i) else None."""
    m_if = IFNULL.match(lines[i].rstrip('\n'))
    if not m_if:
        return None
    indent = m_if.group('indent')
    sf = m_if.group('sf')
    j = next_code(lines, i)
    if j >= len(lines):
        return None
    m_t = TERNARY.match(lines[j].rstrip('\n'))
    if m_t and m_t.group('sf2') == sf:
        bits = m_t.group('bits')
        cond_k = k_of(m_t.group('cond'))
        k = next_code(lines, j)
    else:
        # optional `var BITS: Int;` declaration first
        decl_bits = None
        m_decl = re.match(r'^\s*var\s+(\w+)\s*:\s*Int\s*;\s*$', lines[j])
        if m_decl:
            decl_bits = m_decl.group(1)
            j = next_code(lines, j)
            if j >= len(lines):
                return None
        # if/else-statement bits select: `if (COND) { BITS = SF.high; } else { BITS = SF.low; }`
        m_ifb = IF_BITS.match(lines[j].rstrip('\n'))
        if not m_ifb:
            return None
        h = next_code(lines, j)
        if h >= len(lines):
            return None
        m_h = BITS_HIGH.match(lines[h])
        if not m_h or m_h.group('sf') != sf:
            return None
        e1 = next_code(lines, h)
        if e1 >= len(lines) or lines[e1].strip() != '} else {':
            return None
        l = next_code(lines, e1)
        if l >= len(lines):
            return None
        m_l = BITS_LOW.match(lines[l])
        if not m_l or m_l.group('bits2') != m_h.group('bits') or m_l.group('sf2') != sf:
            return None
        if decl_bits is not None and decl_bits != m_h.group('bits'):
            return None
        cb = next_code(lines, l)
        if cb >= len(lines) or lines[cb].strip() != '}':
            return None
        bits = m_h.group('bits')
        cond_k = k_of(m_ifb.group('cond'))
        k = next_code(lines, cb)
    if k >= len(lines):
        return None
    m_a = ASSIGN.match(lines[k].rstrip('\n'))
    if not m_a or m_a.group('bits') != bits:
        return None
    lhs = m_a.group('lhs')
    shift_k = m_a.group('k').strip()
    if cond_k is None or cond_k != shift_k:
        return None
    # expect `} else {` / `X = false;` / `}`
    e = next_code(lines, k)
    if e >= len(lines) or not ELSE_OPEN.match(lines[e]):
        return None
    f1 = next_code(lines, e)
    if f1 >= len(lines):
        return None
    m_f = FALSE_ASSIGN.match(lines[f1])
    if not m_f or m_f.group('lhs') != lhs:
        return None
    c = next_code(lines, f1)
    if c >= len(lines) or not CLOSE_BRACE.match(lines[c]):
        return None
    # k expr
    if is_literal(shift_k):
        name = 'spotK'
        n = 2
        while name in spotk_used:
            name = f'spotK{n}'
            n += 1
        spotk_used.add(name)
        kexpr = name
        decl = f'{indent}var {name}: Int = {shift_k};\n'
    else:
        kexpr = shift_k
        decl = ''
    test = f'({kexpr} > 31 ? {sf}.high : {sf}.low) & 1 << {kexpr} != 0'
    # single-line form keeps it compact; multi-line matches surrounding style
    new = [decl] if decl else []
    new.append(f'{indent}if ({sf} != null && {test}) {{ {lhs} = true; }} else {{ {lhs} = false; }}\n')
    return new, c + 1


def rewrite_file(path: Path, dry: bool) -> int:
    text = path.read_text(errors='replace')
    lines = text.splitlines(keepends=True)
    out = []
    i = 0
    changed = 0
    spotk_used = set()
    while i < len(lines):
        r = try_rewrite(lines, i, spotk_used)
        if r:
            new, ni = r
            out.extend(new)
            i = ni
            changed += 1
        else:
            out.append(lines[i])
            i += 1
    if changed and not dry:
        path.write_text(''.join(out))
    return changed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = Path(a.root)
    total = 0
    touched = 0
    for f in sorted(root.rglob('*.hx')):
        c = rewrite_file(f, a.dry)
        if c:
            touched += 1
            total += c
    print(f'{"would change" if a.dry else "changed"} {total} sites in {touched} files')


if __name__ == '__main__':
    main()
