#!/usr/bin/env python3
"""Fold the decompiler-expanded body of `libs.Cooldown._setCd(k, frames, null)` back into the call.

Expanded form:
    var F: Float = Math.ffloor(ARG * 1000.0) / 1000.0;
    var I: CdInst = CD._getCdObject(K);
    if (I != null && F < I.frames && false) {
    } else {
        ... if (null != null) { ... 'cannot bind onComplete' ... }
    }
becomes `CD._setCd(K, ARG, null);`.  Skipped when F or I are read after the block.

usage: setcd_fold.py [--root deadcells/src/game] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

IFHEAD = re.compile(
    r'^(?P<i>[ \t]*)if \((?P<iv>\w+) != null && (?P<fv>\w+) < (?P=iv)\.frames && false\) \{\n'
    r'[ \t]*\} else \{\n', re.M)
FRAMES = re.compile(r'^[ \t]*(?:var (\w+): Float = |(\w+) = )Math\.ffloor\((?P<arg>.+) \* 1000\.0\) / 1000\.0;$')
INST_B = re.compile(r'^[ \t]*(?:var (\w+): [\w.]+ = |(\w+) = )(?P<cd>[\w.$]+)\.fastCheck\.get\((?P<k>.+)\);$')
INST = re.compile(r'^[ \t]*(?:var (\w+): (?:[\w.]+\.)?CdInst = |(\w+) = )(?P<cd>[\w.$]+)\._getCdObject\((?P<k>.+)\);$')
BARE = re.compile(r'^[ \t]*var \w+: [\w.<>]+;$')
SIMPLE_ASSIGN = re.compile(r'^[ \t]*(?:var (\w+): [\w.<>]+ = |(\w+) = )(?P<e>.+);$')


def match_brace(t, i):
    d, instr, k = 0, None, i
    while k < len(t):
        c = t[k]
        if instr:
            if c == '\\':
                k += 1
            elif c == instr:
                instr = None
        elif c in '"\'':
            instr = c
        elif c == '{':
            d += 1
        elif c == '}':
            d -= 1
            if d == 0:
                return k
        k += 1
    return -1


def line_starts(t):
    st = [0]
    for m in re.finditer('\n', t):
        st.append(m.end())
    return st


def process(t):
    try:
        src = V.Source(t)
    except Exception:
        return t, 0
    edits = []
    for c in src.classes:
        for m in c.methods:
            body_end = m.end
            for h in IFHEAD.finditer(t, m.body_start, body_end):
                iv, fv = h.group('iv'), h.group('fv')
                ob = h.end() - 2
                cb = match_brace(t, ob)
                if cb < 0 or cb > body_end:
                    continue
                inner = t[ob:cb]
                libs = 'if (null != null) {' in inner and 'cannot bind onComplete' in inner
                tool_ = 'onComplete' not in inner and 'fastCheck.set(' in inner and 'cdList.push(' in inner
                if not (libs or tool_):
                    continue
                # walk up over preceding lines
                pre = t[m.body_start:h.start()].split('\n')
                if pre and pre[-1] == '':
                    pre.pop()
                idx = len(pre) - 1
                if idx < 0:
                    continue
                im = (INST if libs else INST_B).match(pre[idx])
                if not im or (im.group(1) or im.group(2)) != iv:
                    continue
                idx -= 1
                while idx >= 0 and BARE.match(pre[idx]):
                    idx -= 1
                if idx < 0:
                    continue
                fm = FRAMES.match(pre[idx])
                if not fm or (fm.group(1) or fm.group(2)) != fv:
                    continue
                arg = fm.group('arg')
                frames_idx = idx
                pull = None
                if arg == fv:
                    # frames temp assigned just above: `FV = EXPR;`
                    j = idx - 1
                    while j >= 0 and (BARE.match(pre[j]) or pre[j].strip() == ''):
                        j -= 1
                    sm = SIMPLE_ASSIGN.match(pre[j]) if j >= 0 else None
                    if not sm or (sm.group(1) or sm.group(2)) != fv:
                        continue
                    arg = sm.group('e')
                    pull = j
                # absolute offsets
                starts = [0]
                for ln in pre:
                    starts.append(starts[-1] + len(ln) + 1)
                base = m.body_start
                start = base + starts[frames_idx]
                after = t[cb + 1:body_end]
                names = set([fv, iv]) | set(re.findall(r'var (\w+)\b', inner))
                bad = False
                for n in names:
                    pr = re.search(r'\bvar %s\b' % re.escape(n), after)
                    seg = after[:pr.start()] if pr else after
                    if re.search(r'\b%s\b' % re.escape(n), seg):
                        bad = True
                        break
                if bad:
                    continue
                k = im.group('k')
                if libs:
                    call = '%s%s._setCd(%s, %s, false, null);' % (h.group('i'), im.group('cd'), k, arg)
                else:
                    call = '%s%s._setF(%s, %s, false);' % (h.group('i'), im.group('cd'), k, arg)
                if pull is not None:
                    edits.append((base + starts[pull], base + starts[pull + 1], ''))
                edits.append((start, cb + 1, call))
    for s_, e, r in sorted(edits, reverse=True):
        t = t[:s_] + r + t[e:]
    return t, len(edits)


def fix_calls(t):
    out, pos = [], 0
    for m in re.finditer(r'\._setCd\(', t):
        if m.start() < pos:
            continue
        po = m.end() - 1
        d, instr, k, parts, cur = 0, None, po, [], po + 1
        while k < len(t):
            c = t[k]
            if instr:
                if c == '\\':
                    k += 1
                elif c == instr:
                    instr = None
            elif c in '"\'':
                instr = c
            elif c in '([{':
                d += 1
            elif c in ')]}':
                d -= 1
                if d == 0:
                    parts.append((cur, k))
                    break
            elif c == ',' and d == 1:
                parts.append((cur, k)); cur = k + 1
            k += 1
        if len(parts) == 3 and t[parts[2][0]:parts[2][1]].strip() == 'null':
            out.append(t[pos:parts[2][0]])
            out.append(' false,' + t[parts[2][0]:parts[2][1]])
            pos = parts[2][1]
    out.append(t[pos:])
    return ''.join(out)


def upgrade_helper(root):
    """`_setCd(k, frames, cb)` -> `_setCd(k, frames, onlyIfLonger, cb)`; the bytecode keeps `&& false` for a literal flag."""
    f = root / 'libs' / 'Cooldown.hx'
    t = f.read_text(errors='surrogateescape')
    t = t.replace('public inline function _setCd(k: Int, frames: Float, cb: (Void -> Void)): Void {',
                  'public inline function _setCd(k: Int, frames: Float, onlyIfLonger: Bool, cb: (Void -> Void)): Void {')
    t = t.replace('if (inst != null && frames < inst.frames && cb != null) {', 'if (inst != null && frames < inst.frames && onlyIfLonger) {')
    f.write_text(t, errors='surrogateescape')
    n = 0
    for g in root.rglob('*.hx'):
        u = g.read_bytes().decode('utf-8', 'surrogateescape')
        v = fix_calls(u)
        if v != u:
            g.write_bytes(v.encode('utf-8', 'surrogateescape')); n += 1
    print('helper upgraded; call files rewritten:', n)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    if not a.dry:
        upgrade_helper(pathlib.Path(a.root))
    tot = files = 0
    for f in sorted(pathlib.Path(a.root).rglob('*.hx')):
        if f.name == 'Cooldown.hx':
            continue
        t = f.read_bytes().decode('utf-8', 'surrogateescape')
        nt, n = process(t)
        if n:
            tot += n; files += 1
            if not a.dry:
                f.write_bytes(nt.encode('utf-8', 'surrogateescape'))
    print('folded', tot, '_setCd blocks in', files, 'files')


if __name__ == '__main__':
    main()
