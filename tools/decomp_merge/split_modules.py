#!/usr/bin/env python3
"""Split crashlink's merged module files into one module per @:native class.

crashlink "project" puts unrelated classes together in one .hx module (e.g.
tool/Cooldown.hx has 627 types / 454k lines).  That single module makes the
Haxe 4.3 compiler run out of memory.  Each real game class already carries
@:native("package.Class"), so we can move it to package/Class.hx, rewrite all
references from the old module-qualified path, and leave only closure-context
helper enums in the old module.
"""
from __future__ import annotations

import os
import re
import shutil
import sys
from pathlib import Path

SRC = Path(sys.argv[1] if len(sys.argv) > 1 else "/tmp/dc_mig/src")
OUT = Path(sys.argv[2] if len(sys.argv) > 2 else "/tmp/dc_split/src")

VENDOR = {"h2d", "h3d", "hxd", "hxsl", "hxbit", "hscript", "format", "cdb", "steam", "sdl"}

DECL_RE = re.compile(
    r"^\s*(?:(?:private|public|extern|final)\s+)*"
    r"(?:(?P<ea>enum\s+abstract)|(?P<kind>class|enum|interface|typedef|abstract))\s+"
    r"(?P<name>[A-Za-z_]\w*)"
)
NATIVE_RE = re.compile(r'@:native\("([^"]+)"\)')
PACKAGE_RE = re.compile(r"^\s*package\s+([\w.]+)\s*;\s*$")
IMPORT_RE = re.compile(r"^\s*import\s+(.+?)\s*;\s*$")
USING_RE = re.compile(r"^\s*using\s+.+;\s*$")
ANNOT_RE = re.compile(r"^\s*@")
PRIVATE_TYPE_RE = re.compile(r'(?m)^(\s*)private\s+(?=(?:enum\s+abstract|enum|class|typedef|abstract|interface)\s)')


def publicize_types(text: str) -> str:
    return PRIVATE_TYPE_RE.sub(r"\1", text)


def line_info(text: str):
    """Return (lines, start_depth, starts_in_comment_or_string)."""
    lines = text.splitlines(keepends=True)
    depths = []
    blocked = []
    depth = 0
    state = "normal"
    i = 0
    n = len(text)
    line_start_depth = 0
    line_start_state = state
    for _line in lines:
        depths.append(line_start_depth)
        blocked.append(line_start_state != "normal")
        line_end = i + len(_line)
        while i < line_end:
            c = text[i]
            nxt = text[i + 1] if i + 1 < n else ""
            if state == "normal":
                if c == "/" and nxt == "/":
                    state = "line"; i += 2; continue
                if c == "/" and nxt == "*":
                    state = "block"; i += 2; continue
                if c == '"':
                    state = "double"; i += 1; continue
                if c == "'":
                    state = "single"; i += 1; continue
                if c == "{":
                    depth += 1
                elif c == "}":
                    depth -= 1
                i += 1
            elif state == "line":
                if c == "\n":
                    state = "normal"
                i += 1
            elif state == "block":
                if c == "*" and nxt == "/":
                    state = "normal"; i += 2
                else:
                    i += 1
            elif state == "double":
                if c == "\\":
                    i += 2
                else:
                    if c == '"':
                        state = "normal"
                    elif c == "\n":
                        state = "normal"
                    i += 1
            elif state == "single":
                if c == "\\":
                    i += 2
                else:
                    if c == "'":
                        state = "normal"
                    elif c == "\n":
                        state = "normal"
                    i += 1
        if state == "line":
            state = "normal"
        line_start_depth = depth
        line_start_state = state
    return lines, depths, blocked


def code_mask(text: str) -> bytearray:
    """Mark Haxe code positions, including `${...}` expressions inside single-quoted strings."""
    mask = bytearray(len(text))
    # frames: {"kind":"code","stop":bool,"depth":int} or {"kind":"str","quote":str}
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

def rewrite_paths(text: str, pattern, mapping: dict[str, str]) -> str:
    if not pattern or not mapping:
        return text
    mask = code_mask(text)
    out = []
    last = 0
    for m in pattern.finditer(text):
        if not mask[m.start()]:
            continue
        out.append(text[last:m.start()])
        out.append(mapping[m.group(0)])
        last = m.end()
    out.append(text[last:])
    return "".join(out)


DECL_ANY_RE = re.compile(
    r"(?<![.\w$])(?:(?P<ea>enum\s+abstract)\s+|(?P<kind>class|enum|interface|typedef|abstract)\s+)"
    r"(?P<name>[A-Za-z_]\w*)"
)


def replace_ident_code(text: str, old: str, new: str) -> str:
    mask = code_mask(text)
    pat = re.compile(r"(?<![A-Za-z0-9_$])" + re.escape(old) + r"(?![A-Za-z0-9_$])")
    out = []
    last = 0
    for m in pat.finditer(text):
        if not mask[m.start()]:
            continue
        out.append(text[last:m.start()])
        out.append(new)
        last = m.end()
    out.append(text[last:])
    return "".join(out)


def find_chunks(text: str):
    """Return list of (start_offset, end_offset, kind, name, native, start_line, end_line)."""
    lines, depths, blocked = line_info(text)
    offsets = []
    pos = 0
    for ln in lines:
        offsets.append(pos)
        pos += len(ln)
    # Mask out strings/comments so declaration keywords inside metadata strings
    # or comments are ignored (some crashlink lines are `@indexes(...) class X {`).
    raw_mask = code_mask(text)
    masked_lines = []
    for idx, ln in enumerate(lines):
        a = offsets[idx]
        b = a + len(ln)
        masked_lines.append("".join(ch if (raw_mask[a + k] or ch == "\n") else " " for k, ch in enumerate(ln)))
    chunks = []
    i = 0
    nlines = len(lines)
    while i < nlines:
        line = lines[i]
        if blocked[i] or depths[i] != 0:
            i += 1
            continue
        mline = masked_lines[i]
        matches = list(DECL_ANY_RE.finditer(mline))
        if not matches:
            i += 1
            continue
        # Usually only one declaration per line; if a metadata macro contains
        # the keyword in code, the real declaration is the last match.
        m = matches[-1]
        kind = "enum abstract" if m.group("ea") else m.group("kind")
        name = m.group("name")
        kw = "enum" if m.group("ea") else m.group("kind")
        start_line = i
        j = i - 1
        while j >= 0 and NOT_IMPORT_OR_BLANK(lines[j]) and ANNOT_RE.match(lines[j]):
            j -= 1
        start_line = j + 1
        decl_off = offsets[i] + m.start()
        # scan for end of type
        depth = 0
        seen_curly = False
        state = "normal"
        end_off = None
        k = decl_off
        n = len(text)
        while k < n:
            c = text[k]
            nxt = text[k + 1] if k + 1 < n else ""
            if state == "normal":
                if c == "/" and nxt == "/":
                    state = "line"; k += 2; continue
                if c == "/" and nxt == "*":
                    state = "block"; k += 2; continue
                if c == '"':
                    state = "double"; k += 1; continue
                if c == "'":
                    state = "single"; k += 1; continue
                if c == "{":
                    depth += 1
                    seen_curly = True
                elif c == "}":
                    depth -= 1
                    if seen_curly and depth == 0:
                        k += 1
                        while k < n and text[k] in " \t":
                            k += 1
                        if k < n and text[k] == ";":
                            k += 1
                        end_off = k
                        break
                elif c == ";" and not seen_curly and depth == 0:
                    k += 1
                    end_off = k
                    break
                k += 1
            elif state == "line":
                if c == "\n":
                    state = "normal"
                k += 1
            elif state == "block":
                if c == "*" and nxt == "/":
                    state = "normal"; k += 2
                else:
                    k += 1
            elif state in ("double", "single"):
                quote = '"' if state == "double" else "'"
                if c == "\\":
                    k += 2
                else:
                    if c == quote:
                        state = "normal"
                    k += 1
        if end_off is None:
            raise RuntimeError(f"could not find end of {kind} {name} at line {i+1}")
        line_end_off = text.find("\n", end_off)
        if line_end_off == -1:
            line_end_off = n
        else:
            line_end_off += 1
        end_line = text.count("\n", 0, end_off)
        # include annotation metadata in prefix
        start_off = offsets[start_line]
        prefix = text[start_off:decl_off]
        nm = NATIVE_RE.search(prefix)
        native = nm.group(1) if nm else None
        chunks.append(
            {
                "start": start_off,
                "end": line_end_off,
                "decl_off": decl_off,
                "kind": kind,
                "name": name,
                "native": native,
                "start_line": start_line,
                "end_line": end_line,
            }
        )
        i = end_line + 1
    return lines, offsets, chunks


def NOT_IMPORT_OR_BLANK(line: str) -> bool:
    s = line.strip()
    return bool(s) and not s.startswith("import ") and not s.startswith("package ")


def main():
    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)

    game_files = []
    for dp, _dn, fns in os.walk(SRC):
        rel = os.path.relpath(dp, SRC)
        if rel != "." and rel.split(os.sep)[0] in VENDOR:
            continue
        for fn in fns:
            if not fn.endswith(".hx"):
                continue
            if rel == "." and fn == "import.hx":
                continue
            game_files.append(Path(dp) / fn)

    texts = {path.relative_to(SRC): path.read_text() for path in game_files}

    # Rename duplicate closure-context helper enums that share a simple name in
    # the same package across different modules (Haxe runtime type-name clash
    # once they are made public). References are local to the module.
    closure_defs = re.compile(r"^\s*private\s+enum\s+(__ClosureCtx_\d+)", re.M)
    seen_closure = {}
    existing_names = set()
    for rel, text in texts.items():
        for m in DECL_RE.finditer(text) if False else []:
            pass
        for m in re.finditer(r"(?m)^\s*(?:(?:private|public|extern|final)\s+)*(?:(?:enum\s+abstract|class|enum|interface|typedef|abstract))\s+([A-Za-z_]\w*)", text):
            existing_names.add((rel.parent.as_posix(), m.group(1)))
    for rel in sorted(texts, key=lambda p: p.as_posix()):
        text = texts[rel]
        pkg_dir = rel.parent.as_posix()
        for m in list(closure_defs.finditer(text)):
            old = m.group(1)
            key = (pkg_dir, old)
            if key not in seen_closure:
                seen_closure[key] = rel
                continue
            stem = rel.stem
            cand = f"{old}_{stem}"
            idx = 2
            while (pkg_dir, cand) in existing_names and cand != old:
                cand = f"{old}_{stem}_{idx}"; idx += 1
            text = replace_ident_code(text, old, cand)
            existing_names.add((pkg_dir, cand))
        texts[rel] = text

    parsed = {}
    all_type_entries = []  # (name, new_ref, package, moved, rel)
    mapping: dict[str, str] = {}
    moved_info = []
    type_owner = {}  # new_ref -> old_ref
    output_targets = {}
    for path in game_files:
        rel = path.relative_to(SRC)
        text = texts[rel]
        lines, offsets, chunks = find_chunks(text)
        pkg = ""
        for line in lines[: max(1, len(lines))]:
            pm = PACKAGE_RE.match(line)
            if pm:
                pkg = pm.group(1)
                break
            if line.strip() and not line.strip().startswith("//") and not line.strip().startswith("/*") and not line.strip().startswith("*"):
                if not DECL_RE.match(line) and not line.strip().startswith("@"):
                    pass
            if chunks and offsets and lines and line.strip().startswith("package "):
                break
        # package could be absent; find via header
        stem = path.stem
        mod = (pkg + "." if pkg else "") + stem
        header_end = chunks[0]["start"] if chunks else len(text)
        header = text[:header_end]
        pm = re.search(r"^\s*package\s+([\w.]+)\s*;\s*$", header, re.M)
        pkg = pm.group(1) if pm else ""
        mod = (pkg + "." if pkg else "") + stem
        for c in chunks:
            name = c["name"]
            old_ref = ((pkg + "." if pkg else "") + name) if name == stem else mod + "." + name
            c["old_ref"] = old_ref
            c["pkg"] = pkg
            c["stem"] = stem
            c["rel"] = rel
            native = c["native"]
            moved = False
            if native and native != old_ref:
                last = native.split(".")[-1]
                if last != name or not re.match(r"^[A-Za-z_][\w.]*$", native):
                    print("ODD NATIVE", rel, name, native)
                else:
                    moved = True
            c["moved"] = moved
            c["new_ref"] = native if moved else old_ref
            newpkg_for_entry = ".".join(native.split(".")[:-1]) if moved else pkg
            all_type_entries.append((name, c["new_ref"], newpkg_for_entry, moved, rel))
            if moved:
                if old_ref in mapping and mapping[old_ref] != native:
                    raise SystemExit(f"old_ref collision {old_ref}")
                mapping[old_ref] = native
                moved_info.append(c)
                newpkg = ".".join(native.split(".")[:-1])
                target = Path(newpkg.replace(".", "/")) / (name + ".hx") if newpkg else Path(name + ".hx")
                if target in output_targets:
                    raise SystemExit(f"target collision {target}: {output_targets[target]} and {old_ref}")
                output_targets[target] = old_ref
                type_owner[native] = old_ref
        parsed[rel] = (path, text, lines, offsets, chunks, pkg, stem, header)

    # Moved classes whose target module already exists (usually a module whose
    # main type is a helper such as GreenhouseData in level/struct/Greenhouse.hx):
    # merge the class into that existing module instead of rejecting it.
    existing_files = {rel.as_posix() for rel in parsed}
    merge_into = {}
    for rel, info in parsed.items():
        for c in info[4]:
            if not c["moved"]:
                continue
            newpkg = ".".join(c["new_ref"].split(".")[:-1])
            target_rel = (Path(newpkg.replace(".", "/")) / (c["name"] + ".hx")).as_posix()
            if target_rel in existing_files:
                c["merge_into"] = target_rel
                merge_into.setdefault(target_rel, []).append(c)

    if mapping:
        keys = sorted(mapping, key=len, reverse=True)
        pattern = re.compile(
            r"(?<![A-Za-z0-9_$])(?:" + "|".join(re.escape(k) for k in keys) + r")(?![A-Za-z0-9_$])"
        )
    else:
        pattern = None

    def strip_for_ident(text: str) -> str:
        # replace strings/comments with spaces, preserving newlines
        mask = code_mask(text)
        return "".join(ch if (mask[i] or ch == "\n") else " " for i, ch in enumerate(text))

    IDENT_RE = re.compile(r"(?<![\.\w$])([A-Za-z_$][\w$]*)\b")
    def ident_set(code_only: str) -> set[str]:
        return set(IDENT_RE.findall(code_only))

    module_types = {}
    for rel, info in parsed.items():
        _path, _text, _lines, _offsets, chunks, _pkg, _stem, _header = info
        module_types[rel] = [(c["name"], c["new_ref"], c["moved"]) for c in chunks]

    files_written = 0
    extra_imports = {}
    extra_chunks = {}
    pending_remaining = {}
    output_sibling_names = {}
    for rel, (path, text, lines, offsets, chunks, pkg, stem, header) in parsed.items():
        if not chunks:
            outpath = OUT / rel
            outpath.parent.mkdir(parents=True, exist_ok=True)
            outpath.write_text(publicize_types(rewrite_paths(text, pattern, mapping)))
            files_written += 1
            continue
        header_imports = []
        header_usings = []
        for line in header.splitlines():
            if IMPORT_RE.match(line):
                header_imports.append(line)
            elif USING_RE.match(line):
                header_usings.append(line)
        # rewrite chunks and pieces
        pieces = []
        pos = 0
        any_remaining = False
        for c in chunks:
            pieces.append(rewrite_paths(text[pos:c["start"]], pattern, mapping))
            raw_chunk = text[c["start"]:c["end"]]
            rewritten_chunk = rewrite_paths(raw_chunk, pattern, mapping)
            if not c["moved"]:
                any_remaining = True
                pieces.append(rewritten_chunk)
            else:
                new_ref = c["new_ref"]
                newpkg = ".".join(new_ref.split(".")[:-1])
                name = c["name"]
                code_only = strip_for_ident(rewritten_chunk)
                idents = ident_set(code_only)
                # remove native metadata line(s)
                body = re.sub(r'^[ \t]*@:native\("[^"]*"\)[ \t]*\r?\n?', "", rewritten_chunk, flags=re.M)
                imports = []
                seen_imports = set()
                for line in header_imports:
                    rline = rewrite_paths(line, pattern, mapping)
                    m2 = re.match(r"^\s*import\s+(.+?)(?:\s+as\s+([A-Za-z_]\w*))?\s*;\s*$", rline)
                    if not m2:
                        continue
                    target_path, alias = m2.group(1).strip(), m2.group(2)
                    ident = alias or target_path.split(".")[-1]
                    if ident == "*" or ident in idents:
                        if rline not in seen_imports:
                            seen_imports.add(rline)
                            imports.append(rline)
                # sibling type imports for unqualified references
                for sibname, sibpath, sibmoved in module_types[rel]:
                    if sibname == name or sibname not in idents:
                        continue
                    if sibpath == ((newpkg + ".") if newpkg else "") + sibname:
                        continue
                    line = f"import {sibpath};"
                    if line not in seen_imports:
                        seen_imports.add(line)
                        imports.append(line)
                # drop self-import if any
                imports = [l for l in imports if not re.match(r"^\s*import\s+" + re.escape(new_ref) + r"\s*;\s*$", l)]
                if "merge_into" in c:
                    target_rel = c["merge_into"]
                    output_sibling_names.setdefault(target_rel, set()).update(
                        sibname for sibname, _sp, _sm in module_types[rel] if sibname != name
                    )
                    extra_imports.setdefault(c["merge_into"], []).extend(imports)
                    extra_chunks.setdefault(c["merge_into"], []).append(body)
                else:
                    header_lines = []
                    if newpkg:
                        header_lines.append(f"package {newpkg};")
                    header_lines.append("")
                    header_lines.extend(header_usings)
                    header_lines.extend(imports)
                    if header_usings or imports:
                        header_lines.append("")
                    out_text = "\n".join(header_lines) + body
                    target = Path(newpkg.replace(".", "/")) / (name + ".hx") if newpkg else Path(name + ".hx")
                    output_sibling_names.setdefault(target.as_posix(), set()).update(
                        sibname for sibname, _sp, _sm in module_types[rel] if sibname != name
                    )
                    outpath = OUT / target
                    outpath.parent.mkdir(parents=True, exist_ok=True)
                    if outpath.exists():
                        raise SystemExit(f"duplicate output {outpath}")
                    outpath.write_text(publicize_types(out_text))
                    files_written += 1
            pos = c["end"]
        tail = text[pos:]
        pieces.append(rewrite_paths(tail, pattern, mapping))
        rel_s = rel.as_posix()
        if any_remaining:
            pending_remaining[rel_s] = (rel, pieces, None)

    # Now that every moved class has been registered (including classes merged
    # into an existing module such as ui/OptionsBase.hx), write remaining files.
    for rel_s in set(list(pending_remaining) + list(extra_chunks)):
        if rel_s in pending_remaining:
            rel, pieces, _ = pending_remaining[rel_s]
        else:
            rel = Path(rel_s)
            pieces = []
        extra = []
        if rel_s in extra_imports:
            header_so_far = pieces[0] if pieces else ""
            for line in extra_imports[rel_s]:
                if line.strip() not in header_so_far:
                    extra.append(line + "\n")
                    header_so_far += line + "\n"
        if extra and pieces:
            pieces[0] = pieces[0] + "".join(extra)
        out_text = "".join(pieces)
        if rel_s in extra_chunks:
            out_text += "\n" + "\n".join(extra_chunks[rel_s])
        # Remaining types may reference moved siblings unqualified (e.g.
        # closure enums in libs/Cooldown.hx referring to DlcPTitleScreenBg).
        existing_idents = ident_set(strip_for_ident(out_text))
        needed = []
        for sibname, sibpath, sibmoved in module_types.get(Path(rel_s), []):
            if not sibmoved or sibname not in existing_idents:
                continue
            line = f"import {sibpath};"
            if line.strip() not in out_text:
                needed.append(line + "\n")
        if needed and pieces:
            pieces[0] = pieces[0] + "".join(needed)
            out_text = "".join(pieces) + ("\n" + "\n".join(extra_chunks[rel_s]) if rel_s in extra_chunks else "")
        outpath = OUT / rel
        outpath.parent.mkdir(parents=True, exist_ok=True)
        outpath.write_text(publicize_types(out_text))
        files_written += 1

    # root import.hx supplies global imports for every package
    imp_hx = SRC / "import.hx"
    if imp_hx.exists():
        outpath = OUT / "import.hx"
        outpath.parent.mkdir(parents=True, exist_ok=True)
        outpath.write_text(publicize_types(rewrite_paths(imp_hx.read_text(), pattern, mapping)))
        files_written += 1

    # compat enumSer file(s)
    compat = SRC / "hxbit" / "enumSer" / "Macros.hx"
    if compat.exists():
        outpath = OUT / "hxbit" / "enumSer" / "Macros.hx"
        outpath.parent.mkdir(parents=True, exist_ok=True)
        outpath.write_text(publicize_types(rewrite_paths(compat.read_text(), pattern, mapping)))
        files_written += 1

    # Fix name shadowing introduced by moving a class into a package that is an
    # ancestor package of another type with the same simple name (most notably
    # moving libs.Cooldown.Options to ui/Options.hx shadows the root `Options`
    # class inside package ui and its subpackages).
    types_by_name = {}
    for name, ref, pkg, moved, rel in all_type_entries:
        types_by_name.setdefault(name, []).append((ref, pkg, moved))
    shadow_fixes = 0
    for name, new_ref, moved in [(e[0], e[1], e[3]) for e in all_type_entries if e[3]]:
        P = ".".join(new_ref.split(".")[:-1])
        for other_ref, Q, other_moved in types_by_name.get(name, []):
            if other_ref == new_ref:
                continue
            # other type must live in an ancestor package (root is "").
            if Q == P or Q == "" or P.startswith(Q + "."):
                # only the nearest/ancestor types matter; add explicit imports for
                # files under P that use the simple name unqualified.
                pdir = OUT / P.replace(".", "/") if P else OUT
                if not pdir.exists():
                    continue
                target_rel = (Path(P.replace(".", "/")) / (name + ".hx")).as_posix() if P else name + ".hx"
                for path in pdir.rglob("*.hx"):
                    rel_s = path.relative_to(OUT).as_posix()
                    if rel_s == target_rel:
                        continue
                    if name in output_sibling_names.get(rel_s, set()):
                        continue
                    text = path.read_text()
                    # skip if this file already imports the ancestor type
                    if re.search(r"(?m)^\s*import\s+" + re.escape(other_ref) + r"(?:\s+as\s+\w+)?\s*;", text):
                        continue
                    mask = code_mask(text)
                    pat = re.compile(r"(?<![.\w$])" + re.escape(name) + r"(?![A-Za-z0-9_$])")
                    if not any(mask[m.start()] for m in pat.finditer(text)):
                        continue
                    # skip files declaring their own type of this name
                    if re.search(r"(?m)^\s*(?:(?:private|public|extern|final)\s+)*(?:class|enum|typedef|abstract|interface)\s+" + re.escape(name) + r"\b", text):
                        continue
                    pkgline = None
                    lines = text.splitlines(keepends=True)
                    for idx, ln in enumerate(lines):
                        if PACKAGE_RE.match(ln):
                            pkgline = idx
                            break
                    imp_line = f"import {other_ref};\n"
                    if pkgline is not None:
                        # insert after package line, before blank/imports; imports order is not significant
                        out_text = "".join(lines[: pkgline + 1] + [imp_line] + lines[pkgline + 1 :])
                    else:
                        out_text = imp_line + text
                    path.write_text(out_text)
                    shadow_fixes += 1

    print(f"moved {len(moved_info)} classes, wrote {files_written} files to {OUT}, shadow imports {shadow_fixes}")
    print("example mapping:", list(mapping.items())[:5])


if __name__ == "__main__":
    main()
