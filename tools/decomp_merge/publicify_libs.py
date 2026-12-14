#!/usr/bin/env python3
"""Make private members of upstream libraries public for decompiled game code.

HashLink bytecode carries no source visibility, and crashlink emits every
field/method/property access directly, including calls to private property
accessors (`set_visible`, `get_width`) and private fields inherited from
library classes. Compiling that output against pristine upstream sources
therefore fails with tens of thousands of privacy errors. Haxe's bytecode
has no visibility metadata either, so widening library visibility is
runtime-neutral.
"""
import os
import re
import sys


def split_code(text):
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
        if c in ('"', "'"):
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


PRIVATE_RE = re.compile(r"\bprivate\b")
TOP_DECL_RE = re.compile(
    r"^\s*(?:(?:public|private|extern|final|macro|@:[\w.]+(?:\([^)]*\))?)\s+)*"
    r"(class|enum|typedef|abstract|interface)\b"
)


def publicify_code(chunk):
    out = []
    pos = 0
    for m in PRIVATE_RE.finditer(chunk):
        out.append(chunk[pos:m.start()])
        # keep top-level type declarations private (publicising them can collide
        # with same-named module-private helper types); only widen members
        tail = chunk[m.end():m.end() + 200]
        t = re.sub(r"^(?:\s|@:[A-Za-z_]\w*(?:\([^)]*\))?)*", "", tail)
        is_type = re.match(r"(class|enum|typedef|abstract|interface)\b", t) is not None
        out.append("private" if is_type else "public")
        pos = m.end()
    out.append(chunk[pos:])
    return "".join(out)


def main(paths):
    total = 0
    cells = 0
    for base in paths:
        for root, dirs, files in os.walk(base):
            dirs[:] = [d for d in dirs if d not in (".git", "samples", "tests", "test", "www", "bin", "native", "doc", "docs")]
            for fn in files:
                if not fn.endswith(".hx"):
                    continue
                p = os.path.join(root, fn)
                old = open(p, errors="replace").read()
                new = "".join(publicify_code(c) if is_code else c for is_code, c in split_code(old))
                if new != old:
                    open(p, "w").write(new)
                    total += 1
                    cells += old.count("private")
    print(f"publicified {total} files ({cells} private occurrences)", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1:])
