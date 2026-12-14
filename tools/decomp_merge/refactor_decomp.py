#!/usr/bin/env python3
"""Rewrite decompiled game code to compile against upstream open-source libraries.

The auto-generated tree in local/decompiled was emitted as a standalone project: it
contains its own copies of open-source packages (heaps, hxbit, castle, etc.) and
uses their crashlink-recovered type paths (including module-split paths and
`@:native` aliases). DeadCellsDecomp uses the upstream libraries via `-lib`, so
map decompiled open-source type paths to the upstream paths and adjust the few
generic-parameter differences.
"""
import os
import re
import sys
import shutil

DEC_SRC = "/home/nerd/code/crashlink/local/decompiled/src"
OPEN_DIRS = {"h2d", "h3d", "hxd", "hxsl", "hxbit", "hscript", "format", "cdb", "steam", "sdl"}
UPSTREAM_ROOTS = {
    "heaps": "/tmp/dc_libs/heaps",
    "hxbit": "/home/nerd/.local/share/haxelib/hxbit/git",
    "format": "/home/nerd/.local/share/haxelib/format/3,8,0",
    "castle": "/home/nerd/code/dcDecomp/third_party/castle@master",
    "hscript": "/home/nerd/code/dcDecomp/third_party/hscript@master",
    "hlsteam": "/home/nerd/code/dcDecomp/third_party/hlsteam@master",
    "hlsdl": "/home/nerd/code/3dscells/external/hashlink/libs/sdl",
}

PKG_RE = re.compile(r"^\s*package\s*([\w.]*)\s*;")
DECL_RE = re.compile(
    r"^(?P<mods>(?:@[\w.:()\"'=,\s]+|private|extern|final|static|inline|public|\s)*?)"
    r"(?P<kind>class|enum abstract|enum|abstract|typedef|interface)\s+"
    r"(?P<name>\w+)\s*(?P<tparams><[^>{;]*>)?"
)


def scan(base):
    out = {}
    for root, dirs, files in os.walk(base):
        dirs[:] = [d for d in dirs if d not in (".git", "samples", "tests", "test", "www", "bin", "native", "doc", "docs")]
        for fn in files:
            if not fn.endswith(".hx"):
                continue
            p = os.path.join(root, fn)
            rel = os.path.relpath(p, base)
            modbase = os.path.splitext(fn)[0]
            lines = open(p, errors="replace").read().splitlines()
            pkg = ""
            for l in lines:
                m = PKG_RE.match(l)
                if m:
                    pkg = m.group(1)
                    break
            pending_native = None
            for l in lines:
                m = re.search(r'@:native\("([^"]+)"\)', l)
                if m:
                    pending_native = m.group(1)
                m = DECL_RE.match(l)
                if m:
                    name = m.group("name")
                    kind = m.group("kind")
                    tp = m.group("tparams") or ""
                    if pkg and name == modbase:
                        path = pkg + "." + name
                    elif pkg:
                        path = pkg + "." + modbase + "." + name
                    else:
                        path = modbase + "." + name if name != modbase else name
                    out.setdefault(path, []).append(
                        {
                            "rel": rel,
                            "name": name,
                            "kind": kind,
                            "tparams": tp.replace(" ", ""),
                            "native": pending_native,
                            "pkg": pkg,
                            "mod": modbase,
                        }
                    )
                    pending_native = None
    return out


def build_mapping():
    dec = scan(DEC_SRC)
    dec_open = {k: v for k, v in dec.items() if v[0]["rel"].split("/")[0] in OPEN_DIRS}
    up = {}
    for lname, root in UPSTREAM_ROOTS.items():
        for k, v in scan(root).items():
            for item in v:
                item = dict(item)
                item["lib"] = lname
                up.setdefault(k, []).append(item)
    up_runtime = {}
    for path, vals in up.items():
        for it in vals:
            rn = it["native"] or ((it["pkg"] + "." + it["name"]) if it["pkg"] else it["name"])
            up_runtime.setdefault(rn, []).append((path, it))

    mapping = {}
    unresolved = []
    for path, vals in dec_open.items():
        it = vals[0]
        rn = it["native"] or ((it["pkg"] + "." + it["name"]) if it["pkg"] else it["name"])
        cands = up_runtime.get(rn, [])
        exact = [c for c in cands if c[0] == path]
        if exact:
            chosen = exact[0]
        elif len(cands) == 1:
            chosen = cands[0]
        elif cands:
            chosen = cands[0]
        else:
            cands2 = [(p, i) for p, v in up.items() for i in v if i["pkg"] == it["pkg"] and i["name"] == it["name"]]
            if len(cands2) == 1:
                chosen = cands2[0]
            else:
                unresolved.append(path)
                continue
        mapping[path] = (chosen[0], it["tparams"], chosen[1]["tparams"])
    # Crashlink emitted monomorphised @:generic classes under their specialised names.
    mapping["hxd.impl.ArrayIterator.ArrayIterator_h2d_Object"] = ("hxd.impl.ArrayIterator<h2d.Object>", "", "")
    mapping["hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry"] = (
        "hxd.impl.ArrayIterator<hxd.fs.FileEntry>",
        "",
        "",
    )
    return mapping, unresolved



GENERIC_TYPE_ARGS = {
    "hxbit.Macros.PropTypeDesc": "<Dynamic>",
    "cdb.Types.Index": "<Dynamic>",
    "cdb.Types.IndexId": "<Dynamic, Dynamic>",
    "h3d.pass.ScreenFx": "<Dynamic>",
    "hxbit.EnumFlagsProxy.EnumFlagsData": "<Dynamic>",
}


def add_generic_args(text):
    for name, suffix in GENERIC_TYPE_ARGS.items():
        pat = re.compile(r"(?<![\w$])" + re.escape(name) + r"(?![\w$])")
        out = []
        pos = 0
        for m in pat.finditer(text):
            start, end = m.span()
            if start < pos:
                continue
            # already has explicit type arguments
            j = end
            while j < len(text) and text[j].isspace():
                j += 1
            if j < len(text) and text[j] == "<":
                continue
            before = text[max(0, start - 12):start]
            if re.search(r"\bnew\s+$", before):
                continue
            # enum constructor access: Type.SomeValue (capitalized member)
            if j < len(text) and text[j] == "." and j + 1 < len(text) and text[j + 1].isupper():
                continue
            out.append(text[pos:end])
            out.append(suffix)
            pos = end
        out.append(text[pos:])
        text = "".join(out)
    return text

def strip_type_args(text, name):
    """Remove balanced <...> immediately following every occurrence of `name`."""
    pat = re.compile(r"(?<![\w$])" + re.escape(name) + r"(?=\s*<)")
    out = []
    pos = 0
    while True:
        m = pat.search(text, pos)
        if not m:
            out.append(text[pos:])
            break
        out.append(text[pos : m.end()])
        i = m.end()
        # skip whitespace
        while i < len(text) and text[i].isspace():
            i += 1
        if i >= len(text) or text[i] != "<":
            pos = m.end()
            continue
        depth = 0
        j = i
        while j < len(text):
            c = text[j]
            if c == "<":
                depth += 1
            elif c == ">":
                depth -= 1
                if depth == 0:
                    j += 1
                    break
            j += 1
        if depth != 0:
            out.append(text[m.end() : i])
            pos = i
            continue
        pos = j
    return "".join(out)


def split_code(text):
    """Yield (is_code, chunk) preserving strings/comments untouched."""
    chunks = []
    buf = []
    i = 0
    n = len(text)
    def flush():
        if buf:
            chunks.append((True, "".join(buf)))
            buf.clear()
    while i < n:
        c = text[i]
        if c == "/" and i + 1 < n and text[i + 1] == "/":
            flush()
            j = text.find("\n", i)
            if j < 0:
                j = n
            chunks.append((False, text[i:j]))
            i = j
            continue
        if c == "/" and i + 1 < n and text[i + 1] == "*":
            flush()
            j = text.find("*/", i + 2)
            j = n if j < 0 else j + 2
            chunks.append((False, text[i:j]))
            i = j
            continue
        if c in ("\"", "'"):
            flush()
            q = c
            j = i + 1
            while j < n:
                if text[j] == "\\":
                    j += 2
                    continue
                if text[j] == q:
                    j += 1
                    break
                j += 1
            chunks.append((False, text[i:j]))
            i = j
            continue
        buf.append(c)
        i += 1
    flush()
    return chunks


STEAM_UID_ALIASES = {
    "steam.UID.UID": "steam.UID",
}


def main(target):
    mapping, unresolved = build_mapping()
    print(f"mapped {len(mapping)} open-source type paths, {len(unresolved)} unresolved", file=sys.stderr)
    repl = {k: v[0] for k, v in mapping.items() if k != v[0]}
    alt = "|".join(re.escape(k) for k in sorted(repl, key=len, reverse=True))
    repl_re = re.compile(r"(?<![\w$])(" + alt + r")(?![\w$])") if alt else None
    strip_names = sorted(
        {v[0] for k, v in mapping.items() if v[1] and not v[2] and "<" not in v[0]},
        key=len,
        reverse=True,
    )
    files = [os.path.abspath(p) for p in sys.argv[2:]]
    for root, dirs, fns in os.walk(target):
        relroot = os.path.relpath(root, target)
        top = relroot.split(os.sep)[0]
        if top in OPEN_DIRS:
            continue
        for fn in fns:
            if fn.endswith(".hx"):
                files.append(os.path.join(root, fn))
    changed = 0
    for p in files:
        old = open(p, errors="replace").read()
        parts = list(split_code(old))
        def transform_code(seq):
            text = "".join(chunk for is_code, chunk in seq if is_code)
            # keep non-code chunks as untouched placeholders
            out = []
            for is_code, chunk in seq:
                if not is_code:
                    out.append(chunk)
                    continue
                t = chunk
                if repl_re:
                    t = repl_re.sub(lambda m: repl[m.group(1)], t)
                for name in strip_names:
                    if name in t and "<" in t:
                        t = strip_type_args(t, name)
                t = add_generic_args(t)
                out.append(t)
            return "".join(out)
        new = transform_code(parts)
        if new != old:
            open(p, "w").write(new)
            changed += 1
    print(f"rewrote {changed}/{len(files)} game files", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1])
