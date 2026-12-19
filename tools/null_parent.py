#!/usr/bin/env python3
"""Restore dead `if (null != null) { ... }` blocks the recompiler folds away.

Two block shapes recur in initGfx/postUpdate-style code; the original bytecode
keeps `Null rP; JNull rP; NullCheck rP; CallMethod/SetField` for them while the
decompiled `if (null != null)` is constant-folded away:

1. `if (null != null) { null.<method>(args); }` — dead parent.addChild etc.
   (receiver is `null.`)
2. `if (null != null) { X.smooth = null; }` — dead guard writing a null local
   to h2d.Drawable.smooth (Null<Bool>).

Original code reused ONE null local per role per function (registers r31/r32
are reused across sites), so the codemod declares two shared locals once per
function — `__dcNp` (Null<h2d.Object<Dynamic>>) and `__dcNs` (Null<Bool>) —
inserted right after the enclosing function's opening brace, and rewrites the
blocks to use them. Functions without such blocks are untouched. Idempotent.
"""
import os, re, argparse

ROOT_DEFAULT = 'deadcells/src/game'
IF_RE = re.compile(r'^[ \t]*if \(null != null\) \{\s*$')
NULL_CALL_RE = re.compile(r'\bnull\.[A-Za-z_]\w*\s*\(')
SMOOTH_RE = re.compile(r'[ \t]*([\w.\[\]]+)\.smooth = null;')
FUNC_RE = re.compile(r'^[ \t]*(?:public|private|override|static|final|inline|macro|extern|function|new|var|final).*\bfunction\b[^\n{]*\{\s*$|^[ \t]*public function new\([^)]*\)[^{]*\{\s*$')

def find_blocks(lines):
    """Return list of (if_line_idx, close_idx, kind, recv) for dead blocks."""
    blocks = []
    i = 0
    while i < len(lines):
        if not IF_RE.match(lines[i]):
            i += 1; continue
        indent = re.match(r'^([ \t]*)', lines[i]).group(1)
        j = i + 1
        body = []
        depth = 1
        ok = False
        while j < len(lines):
            ln = lines[j]
            body.append(ln)
            depth += ln.count('{') - ln.count('}')
            if depth == 0:
                ok = True
                break
            j += 1
        if not ok:
            i += 1; continue
        inner = '\n'.join(body)
        # strip the final close line for analysis
        inner_body = '\n'.join(body[:-1])
        if NULL_CALL_RE.search(inner_body):
            blocks.append((i, j, 'nullrecv', None))
        else:
            sm = SMOOTH_RE.search(inner_body)
            if sm and inner_body.count(';') == 1:
                blocks.append((i, j, 'smooth', sm.group(1)))
        i = j + 1
    return blocks

METHOD_RE = re.compile(
    r'^[ \t]*(?:(?:public|private|override|static|final|inline|macro|extern)\s+)*'
    r'(?:function\s+\w+|function\s+new)\s*\(')

def find_func_start(lines, idx):
    """Walk backwards to the method declaration line whose body contains idx."""
    depth = 0
    for k in range(idx, -1, -1):
        ln = lines[k]
        depth += ln.count('}') - ln.count('{')
        if METHOD_RE.match(ln) and ln.rstrip().endswith('{'):
            # candidate; verify it's the enclosing method by brace depth
            return k
    return 0

def process(text):
    lines = text.split('\n')
    blocks = find_blocks(lines)
    if not blocks:
        return text, 0
    # map each line to its enclosing method start via forward brace scan
    line2method = {}
    stack = []  # (brace_depth_at_entry, method_start_line or None)
    cur_method = None
    depth = 0
    for idx, ln in enumerate(lines):
        stripped = ln.strip()
        opens = ln.count('{')
        closes = ln.count('}')
        is_method = bool(METHOD_RE.match(ln)) and ln.rstrip().endswith('{')
        # a method header line itself: record before processing its '{'
        if is_method:
            cur_method = idx
        line2method[idx] = cur_method
        depth += opens - closes
        if depth <= 0 and cur_method is not None and closes > 0 and not is_method:
            cur_method = None
    funcs = {}
    for (i, j, kind, recv) in blocks:
        fs = line2method.get(i) or 0
        funcs.setdefault(fs, []).append((i, j, kind, recv))
    # compute insertion line = fs+1, but process insertions bottom-up
    inserts = {}  # line_idx -> list of decl lines
    rewrites = {} # if_idx -> replacement lines
    for fs, bl in funcs.items():
        need_p = any(k == 'nullrecv' for (_, _, k, _) in bl)
        need_s = any(k == 'smooth' for (_, _, k, _) in bl)
        decls = []
        if need_p:
            decls.append('        var __dcNp: Null<h2d.Object<Dynamic>> = null;')
        if need_s:
            decls.append('        var __dcNs: Null<Bool> = null;')
        inserts.setdefault(fs + 1, []).extend(decls)
    for fs, bl in funcs.items():
        for (i, j, kind, recv) in bl:
            indent = re.match(r'^([ \t]*)', lines[i]).group(1)
            if kind == 'nullrecv':
                new = [f'{indent}if (__dcNp != null) {{']
                for ln in lines[i + 1:j]:
                    new.append(re.sub(r'\bnull\.', '__dcNp.', ln))
                new.append(lines[j])
                rewrites[i] = new
            else:
                rewrites[i] = [
                    f'{indent}if (__dcNs != null) {{',
                    f'{indent}    {recv}.smooth = __dcNs;',
                    lines[j],
                ]
    # apply bottom-up
    out = list(lines)
    for idx in sorted(set(list(inserts) + list(rewrites)), reverse=True):
        if idx in rewrites:
            # find original span: if_idx..close_idx — need close idx; store separately
            pass
    # simpler: rebuild via splice using recorded (i,j)
    # collect all edits as (start, end_exclusive, new_lines)
    edits = []
    for fs, bl in funcs.items():
        for (i, j, kind, recv) in bl:
            edits.append((i, j + 1, rewrites[i]))
    for idx, decls in inserts.items():
        edits.append((idx, idx, decls))
    edits.sort(key=lambda e: e[0], reverse=True)
    for (s, e, new) in edits:
        out[s:e] = new
    return '\n'.join(out), len(blocks)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default=ROOT_DEFAULT)
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    total = 0
    files = 0
    for dp, _, fns in os.walk(a.root):
        for fn in fns:
            if not fn.endswith('.hx'):
                continue
            p = os.path.join(dp, fn)
            s = open(p, encoding='utf8', errors='replace').read()
            ns, c = process(s)
            if c:
                files += 1
                total += c
                if not a.dry:
                    open(p, 'w', encoding='utf8').write(ns)
    print(f'{"would change" if a.dry else "changed"} {total} blocks in {files} files')

if __name__ == '__main__':
    main()
