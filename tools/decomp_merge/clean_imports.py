#!/usr/bin/env python3
"""Remove crashlink's generated `import path as Pkg_...` aliases and unused imports.

Also keeps an alias only when a real short-name collision exists (declared type
or another import with the same simple name).
"""
from __future__ import annotations

import os
import re
import sys
from pathlib import Path

SRC = Path(sys.argv[1])
DRY = "--dry-run" in sys.argv

VENDOR = {"h2d", "h3d", "hxd", "hxsl", "hxbit", "hscript", "format", "cdb", "steam", "sdl"}

IMPORT_RE = re.compile(r"^(\s*)import\s+([A-Za-z_][\w.]*(?:\.\*)?)(?:\s+as\s+([A-Za-z_]\w*))?\s*;\s*$")
DECL_RE = re.compile(
    r"^\s*(?:(?:private|public|extern|final)\s+)*"
    r"(?:(?:enum\s+abstract)|class|enum|interface|typedef|abstract)\s+([A-Za-z_]\w*)"
)
IDENT_RE = re.compile(r"(?<![A-Za-z0-9_$])([A-Za-z_$][\w$]*)(?![A-Za-z0-9_$])")


def code_mask(text: str) -> bytearray:
    """Mark Haxe code positions, including `${...}` expressions inside single-quoted strings."""
    mask = bytearray(len(text))
    stack = [{"kind": "code", "stop": False, "depth": 0}]
    i = 0
    n = len(text)
    while i < n:
        fr = stack[-1]
        c = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if fr["kind"] == "code":
            if c == "/" and nxt == "/":
                j = text.find("\n", i + 2)
                if j == -1:
                    break
                mask[j] = 1
                i = j + 1
                continue
            if c == "/" and nxt == "*":
                j = text.find("*/", i + 2)
                i = n if j == -1 else j + 2
                continue
            if c == '"':
                stack.append({"kind": "str", "quote": '"'})
                i += 1
                continue
            if c == "'":
                stack.append({"kind": "str", "quote": "'"})
                i += 1
                continue
            if c == "{" and fr["stop"]:
                fr["depth"] += 1
            elif c == "}" and fr["stop"]:
                if fr["depth"] == 0:
                    stack.pop()
                    i += 1
                    continue
                fr["depth"] -= 1
            mask[i] = 1
            i += 1
        else:
            q = fr["quote"]
            if c == "\\":
                i += 2
                continue
            if c == q:
                stack.pop()
                i += 1
                continue
            if q == "'" and c == "$" and nxt == "{":
                stack.append({"kind": "code", "stop": True, "depth": 0})
                i += 2
                continue
            i += 1
    return mask

def collect_package_types(root: Path) -> dict[str, set[str]]:
    visible: dict[str, set[str]] = {}
    for dp, _dn, fns in os.walk(root):
        rel_dir = os.path.relpath(dp, root)
        if rel_dir != "." and rel_dir.split(os.sep)[0] in VENDOR:
            continue
        for fn in fns:
            if not fn.endswith(".hx"):
                continue
            p = Path(dp) / fn
            text = p.read_text(errors="ignore")
            mask = code_mask(text)
            masked = "".join(ch if (mask[i] or ch == "\n") else " " for i, ch in enumerate(text))
            pm = re.search(r"(?m)^\s*package\s+([\w.]+)\s*;", masked)
            pkg = pm.group(1) if pm else ""
            stem = p.stem
            if re.search(r"(?<![.\w$])(?:class|enum|abstract|interface|typedef)\s+" + re.escape(stem) + r"\b", masked):
                full = (pkg + "." if pkg else "") + stem
                visible.setdefault(stem, set()).add(full)
    return visible


def process_file(path: Path, rel: str, stats: dict, package_types: dict[str, set[str]]):
    text = path.read_text()
    lines = text.splitlines(keepends=True)
    pkg_m = re.search(r"(?m)^\s*package\s+([\w.]+)\s*;", text)
    pkg = pkg_m.group(1) if pkg_m else ""
    visible_paths: dict[str, set[str]] = {}
    parts = pkg.split(".") if pkg else []
    ancestors = [""] + [".".join(parts[:i]) for i in range(1, len(parts) + 1)]
    for q in ancestors:
        prefix = (q + ".") if q else ""
        for nm, paths in package_types.items():
            for fp in paths:
                if prefix == "" and "." not in fp:
                    visible_paths.setdefault(nm, set()).add(fp)
                elif q and fp.startswith(prefix) and "." not in fp[len(prefix):]:
                    visible_paths.setdefault(nm, set()).add(fp)
    offsets = []
    pos = 0
    for ln in lines:
        offsets.append(pos)
        pos += len(ln)
    import_idxs = []
    import_spans = []
    parsed_imports = []
    for idx, ln in enumerate(lines):
        m = IMPORT_RE.match(ln.rstrip("\r\n"))
        if m:
            import_idxs.append(idx)
            import_spans.append((offsets[idx], offsets[idx] + len(ln)))
            parsed_imports.append((idx, m.group(1), m.group(2), m.group(3)))
    if not parsed_imports:
        return

    mask = code_mask(text)
    import_line_set = set(import_idxs)
    # identifiers actually used outside import lines and outside strings/comments
    used_idents = set()
    for m in IDENT_RE.finditer(text):
        if not mask[m.start()]:
            continue
        # skip if inside import line
        if any(a <= m.start() < b for a, b in import_spans):
            continue
        used_idents.add(m.group(1))

    declared = set()
    for ln in lines:
        dm = DECL_RE.match(ln)
        if dm:
            declared.add(dm.group(1))

    is_import_hx = rel.endswith("import.hx")
    taken = set(declared)
    path_seen = {}
    plan = {}  # line index -> line or None
    rename = {}

    # pass 1: imports that already expose their simple name (or wildcard)
    pass1 = []
    pass2 = []
    for item in parsed_imports:
        idx, indent, ipath, alias = item
        short = ipath.split(".")[-1]
        if ipath.endswith(".*"):
            pass1.append(item)
        elif alias is None or alias == short:
            pass1.append(item)
        else:
            pass2.append(item)

    def register(item, alias_mode):
        idx, indent, ipath, alias = item
        short = ipath.split(".")[-1]
        orig_visible = alias if alias else short
        if not is_import_hx and orig_visible not in used_idents:
            stats["removed_unused"] += 1
            return None
        if ipath in path_seen:
            existing = path_seen[ipath]
            if existing != orig_visible:
                rename[orig_visible] = existing
                stats["dealiased"] += 1
            return None
        if ipath.endswith(".*"):
            path_seen[ipath] = short
            return f"{indent}import {ipath};"
        if alias_mode == "plain":
            visible = short
        else:
            other_visible = {p for p in visible_paths.get(short, set()) if p != ipath}
            if short not in taken and not (short in declared and short != orig_visible) and not other_visible:
                visible = short
                if orig_visible != visible:
                    rename[orig_visible] = visible
                    stats["dealiased"] += 1
            else:
                visible = alias if alias else short
                stats["kept_alias"] += 1
        path_seen[ipath] = visible
        taken.add(visible)
        if visible == short:
            return f"{indent}import {ipath};"
        return f"{indent}import {ipath} as {visible};"

    for item in pass1:
        line = register(item, "plain")
        plan[item[0]] = line
    for item in pass2:
        line = register(item, "alias")
        plan[item[0]] = line

    # replace renamed aliases in code (never import lines/strings/comments)
    if rename:
        keys = sorted(rename, key=len, reverse=True)
        pat = re.compile(r"(?<![A-Za-z0-9_$])(" + "|".join(re.escape(k) for k in keys) + r")(?![A-Za-z0-9_$])")
        out = []
        last = 0

        def inside_import(pos_):
            return any(a <= pos_ < b for a, b in import_spans)

        for m in pat.finditer(text):
            if not mask[m.start()] or inside_import(m.start()):
                continue
            out.append(text[last:m.start()])
            out.append(rename[m.group(1)])
            last = m.end()
        out.append(text[last:])
        text = "".join(out)
        lines = text.splitlines(keepends=True)
        # import line count/positions unchanged because replacements add/remove no newlines
        stats["files_changed"] += 1 if rename else 0

    # rewrite / drop import lines
    changed_lines = []
    any_import_change = False
    for idx, ln in enumerate(lines):
        if idx in plan:
            new = plan[idx]
            if new is None:
                any_import_change = True
                continue
            newline = new + ("\r\n" if ln.endswith("\r\n") else "\n")
            if newline != ln:
                any_import_change = True
            changed_lines.append(newline)
        else:
            changed_lines.append(ln)
    new_text = "".join(changed_lines)
    if any_import_change:
        stats["files_changed"] += 1
    if not DRY and new_text != text:
        path.write_text(new_text)


def main():
    stats = {"files_changed": 0, "dealiased": 0, "removed_unused": 0, "kept_alias": 0}
    package_types = collect_package_types(SRC)
    for dp, _dn, fns in os.walk(SRC):
        rel = os.path.relpath(dp, SRC)
        if rel != "." and rel.split(os.sep)[0] in VENDOR:
            continue
        for fn in fns:
            if not fn.endswith(".hx"):
                continue
            p = Path(dp) / fn
            process_file(p, p.relative_to(SRC).as_posix(), stats, package_types)
    print(stats)


if __name__ == "__main__":
    main()
