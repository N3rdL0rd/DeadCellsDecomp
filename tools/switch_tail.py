#!/usr/bin/env python3
"""Hoist identical trailing statement sequences out of `switch` case bodies.

For a `switch` where every case/default body ends with the same trailing
top-level statement sequence (optionally followed by `return;`), the original
Haxe likely had that sequence once after the switch (shared epilogue); the
decompiler pasted it into every case.  Rewrite to the hoisted form.

Safety:
  * >= 2 case segs; all agree on trailing `return;` presence.
  * The common suffix consists of >= 2 top-level SINGLE-LINE statements
    (stripped line ends with ';', no braces) so multi-line constructs are
    never mistaken for tail lines.
  * Tail stmts contain no return/break/continue/throw.
  * No case body has a TOP-LEVEL `continue;`/`break;` (early `return;` is
    fine: it exits before the tail exactly as before).
  * After the switch `}` the next meaningful line is `}` (noret) or `}` /
    `return;` (ret variant), so nothing after the switch is affected.

Idempotent.
"""
import re, glob, os

def match_brace(lines, start):
    depth = 0
    started = False
    for m in range(start, len(lines)):
        for ch in lines[m]:
            if ch == '{':
                depth += 1
                started = True
            elif ch == '}':
                depth -= 1
                if started and depth == 0:
                    return m
    return None

def split_cases(block):
    segs, cur = [], None
    for l2 in block:
        if re.match(r'^\s*(case\b[^:]*:|default\s*:)', l2):
            if cur is not None:
                segs.append(cur)
            cur = [l2]
        elif cur is not None:
            cur.append(l2)
    if cur is not None:
        segs.append(cur)
    return segs

def top_level_entries(body):
    """(idx, stripped) for lines at brace depth 0, non-blank, non-comment,
    not brace-only."""
    res = []
    depth = 0
    for idx, l in enumerate(body):
        s = l.strip()
        d0 = depth
        for ch in l:
            if ch == '{':
                depth += 1
            elif ch == '}':
                depth -= 1
        if d0 == 0 and s and not s.startswith('//'):
            if s.strip('{}').strip() == '':
                continue
            res.append((idx, s))
    return res

def is_single_stmt(s):
    return s.endswith(';') and '{' not in s and '}' not in s

def seg_entries(seg):
    """Return (entries, has_ret) where entries = list of (idx, s) top-level
    lines of the case body (seg[1:] trimmed of trailing blanks), and has_ret
    = whether the last top-level entry is 'return;'."""
    body = seg[1:]
    while body and not body[-1].strip():
        body = body[:-1]
    tl = top_level_entries(body)
    has_ret = bool(tl) and tl[-1][1] == 'return;'
    return tl, has_ret, body

def common_suffix(tails, maxlen=8):
    suf = 0
    for k in range(1, maxlen + 1):
        if all(len(t) >= k and t[-k] == tails[0][-k] for t in tails):
            suf = k
        else:
            break
    return suf

def is_trivial(stmts):
    return all(re.match(r'^var\s+\w+\s*=', s) for s in stmts)

def next_meaningful(lines, idx):
    j = idx + 1
    while j < len(lines):
        s = lines[j].strip()
        if s and not s.startswith('//'):
            return s
        j += 1
    return None

def try_rewrite(lines, i):
    l = lines[i]
    n = len(lines)
    k = i
    while k < n and '{' not in lines[k]:
        k += 1
    if k >= n:
        return None
    end = match_brace(lines, k)
    if end is None:
        return None
    block = lines[k + 1:end]
    segs = split_cases(block)
    if len(segs) < 2:
        return None
    infos = []
    for s in segs:
        tl, hr, body = seg_entries(s)
        # top-level continue/break disqualifies
        for idx, st in tl:
            if st in ('continue;', 'break;'):
                return None
        infos.append((tl, hr, body))
    rets = {x[1] for x in infos}
    if len(rets) != 1:
        return None
    has_ret = infos[0][1]
    # stmt text lists = top-level entries minus trailing return
    tails = []
    for tl, hr, body in infos:
        ents = tl[:-1] if hr else tl
        tails.append(tuple(s for _, s in ents))
    suf = common_suffix(tails)
    if suf < 2:
        return None
    # the last suf entries of each seg must be single-line stmts
    for tl, hr, body in infos:
        ents = tl[:-1] if hr else tl
        if len(ents) < suf:
            return None
        for _, s in ents[-suf:]:
            if not is_single_stmt(s):
                return None
    common = tails[0][-suf:]
    if is_trivial(common):
        return None
    if any(re.search(r'\b(return|break|continue|throw)\b', s) for s in common):
        return None
    after = next_meaningful(lines, end)
    ok = (after == '}') or (has_ret and after == 'return;')
    if not ok:
        return None
    if not has_ret:
        # definite-assignment: locals declared `var X: T;` (no init) before the switch and
        # assigned only inside cases would be "used without being initialized" after hoisting.
        # Skip when a tail stmt references such a name.
        fn_start = i
        while fn_start > 0 and not re.search(r'\bfunction\s+\w+\s*\(', lines[fn_start]):
            fn_start -= 1
        uninit = set()
        for j in range(fn_start, i):
            m = re.match(r'^\s*var\s+(\w+)\s*:\s*[^=;]+;', lines[j])
            if m:
                uninit.add(m.group(1))
        if uninit:
            tailtext = ' '.join(common)
            for name in uninit:
                if re.search(r'\b' + re.escape(name) + r'\b', tailtext):
                    return None
    # rebuild: cut last suf stmt lines + trailing return from each case
    new_block = []
    for seg, (tl, hr, body) in zip(segs, infos):
        raw = seg[1:]
        while raw and not raw[-1].strip():
            raw = raw[:-1]
        # find cut index in raw: the body passed to seg_entries was trimmed of
        # trailing blanks; tl indices refer to that trimmed body.  Recompute
        # trimmed body length.
        tbody = raw[:]
        while tbody and not tbody[-1].strip():
            tbody = tbody[:-1]
        # tl indices are relative to tbody; cut at tl entry index -(suf+hr)
        ents_count = len(tl)
        ncut_entries = suf + (1 if hr else 0)
        if ents_count < ncut_entries:
            return None
        cut_idx = tl[-ncut_entries][0]
        new_raw = tbody[:cut_idx]
        while new_raw and not new_raw[-1].strip():
            new_raw = new_raw[:-1]
        new_block += [seg[0]] + new_raw
    # hoisted tail from last seg's raw lines
    last_seg = segs[-1]
    raw = last_seg[1:]
    while raw and not raw[-1].strip():
        raw = raw[:-1]
    tbody = raw[:]
    while tbody and not tbody[-1].strip():
        tbody = tbody[:-1]
    tl, hr, _ = seg_entries(last_seg)
    ents = tl[:-1] if hr else tl
    tail_idxs = [t[0] for t in ents[-suf:]]
    tail_raw = [tbody[x] for x in tail_idxs]
    sw_indent = re.match(r'^(\s*)', lines[i]).group(1)
    desired = sw_indent + '    '
    tail_lines = [desired + t.strip() for t in tail_raw]
    if has_ret:
        tail_lines.append(desired + 'return;')
    lines[k + 1:end] = new_block
    delta = len(new_block) - (end - (k + 1))
    end2 = end + delta
    lines[end2 + 1:end2 + 1] = tail_lines
    return lines

def process_file(path, dry=False):
    lines = open(path, encoding='utf8').read().split('\n')
    changed = 0
    while True:
        did = False
        for i in range(len(lines)):
            if not re.search(r'\bswitch\s*\(', lines[i]):
                continue
            new = try_rewrite(lines, i)
            if new is not None:
                lines = new
                changed += 1
                did = True
                break
        if not did:
            break
        if dry:
            break
    if changed and not dry:
        open(path, 'w', encoding='utf8').write('\n'.join(lines))
    return changed

def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    ap.add_argument('files', nargs='*')
    a = ap.parse_args()
    files = a.files or glob.glob(os.path.join(a.root, '**/*.hx'), recursive=True)
    total = 0
    for f in files:
        c = process_file(f, dry=a.dry)
        if c:
            print(f'{c} switch(es) hoisted in {f}')
            total += c
    print(f'total: {total}')

if __name__ == '__main__':
    main()
