#!/usr/bin/env python3
"""Add `public` to implicit-private class members in library sources."""
import os
import re
import sys

DECL = re.compile(
    r"^(?P<indent>\s*)"
    r"(?P<annots>(?:@:[\w.]+(?:\([^)]*\))?\s*)*)"
    r"(?P<mods>(?:(?:public|private|static|inline|override|dynamic|final|macro|extern|overload)\s+)*)"
    r"(?P<kind>var|function|const)\b"
)


def line_depths(text):
    """Return brace depth at the start of each line, ignoring strings/comments."""
    depths = []
    depth = 0
    state = "normal"
    i = 0
    n = len(text)
    line_depth = 0
    while i <= n:
        if i == n or text[i] == "\n":
            depths.append(line_depth)
            if i == n:
                break
            i += 1
            if state == "line":
                state = "normal"
            line_depth = depth
            continue
        c = text[i]
        if state == "line":
            i += 1
            continue
        if state == "block":
            if c == "*" and i + 1 < n and text[i + 1] == "/":
                state = "normal"
                i += 2
            else:
                i += 1
            continue
        if state in ("single", "double"):
            if c == "\\":
                i += 2
                continue
            if (state == "single" and c == "'") or (state == "double" and c == '"'):
                state = "normal"
            i += 1
            continue
        if c == "/" and i + 1 < n and text[i + 1] == "/":
            state = "line"
            i += 2
            continue
        if c == "/" and i + 1 < n and text[i + 1] == "*":
            state = "block"
            i += 2
            continue
        if c == "'":
            state = "single"
            i += 1
            continue
        if c == '"':
            state = "double"
            i += 1
            continue
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
        i += 1
    return depths


def main(paths):
    files = 0
    added = 0
    for base in paths:
        for root, dirs, names in os.walk(base):
            dirs[:] = [d for d in dirs if d not in (".git", "samples", "tests", "test", "www", "bin", "native", "doc", "docs")]
            for fn in names:
                if not fn.endswith(".hx"):
                    continue
                p = os.path.join(root, fn)
                text = open(p, errors="replace").read()
                lines = text.splitlines(keepends=True)
                depths = line_depths(text)
                changed = False
                out = []
                for line, depth in zip(lines, depths):
                    if depth == 1:
                        m = DECL.match(line)
                        if m and "public" not in m.group("mods") and "private" not in m.group("mods"):
                            line = (
                                m.group("indent")
                                + m.group("annots")
                                + "public "
                                + m.group("mods")
                                + line[m.end("mods"):]
                            )
                            added += 1
                            changed = True
                    out.append(line)
                if changed:
                    open(p, "w").write("".join(out))
                    files += 1
    print(f"publicified members in {files} files ({added} declarations)", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1:])
