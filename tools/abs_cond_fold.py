#!/usr/bin/env python3
"""Restore the original abs-then-floor / abs-then-widen source shapes.

The decompiler expands two original idioms into forms that recompile to
different opcodes:

1. `v = a - b; ... Math.floor((a - b < 0 ? -v : v))` — the original computed
   the abs into an Int temp and called Math.floor on it (one ToSFloat after the
   branch merge).  The decompiled `(a - b < 0 ? -v : v)` recomputes `a - b` for
   the comparison AND makes Math.floor convert each ternary branch separately.

   Fix: `var X = Math.floor((A - B < 0 ? -V : V))` becomes
   `var XT:Int = (V < 0 ? -V : V); var X = Math.floor(XT)` — but only when `V`
   was assigned `A - B` earlier and not reassigned in between (518 sites).

2. `var NAME: Float = (A - B < 0 ? -V : V)` — same abs, but the result feeds a
   Float.  Original: Int abs temp widened once.  Fix:
   `var NAMEi:Int = (V < 0 ? -V : V); var NAME: Float = NAMEi`.

Pass 1 folds `(A - B < 0 ? -V : V)` to `(V < 0 ? -V : V)` everywhere the cached
difference `V = A - B` is provably still live (no reassignment in between).

Usage: python3 tools/abs_cond_fold.py [--root DIR] [--dry]
"""
import argparse
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

TERNARY = re.compile(r"\((\w+) - (\w+) < 0 \? -(\w+) : (\w+)\)")
FLOOR_STMT = re.compile(
    r"(?m)^(?P<indent>[ \t]*)(?:var[ \t]+)?(?P<name>\w+)(?:[ \t]*:[ \t]*[\w.]+)?"
    r"[ \t]*=[ \t]*Math\.floor\(\((?P<v>\w+)[ \t]*<[ \t]*0[ \t]*\?[ \t]*-(?P=v)[ \t]*:[ \t]*(?P=v)\)\)"
)
FLOAT_DECL = re.compile(
    r"var[ \t]+(?P<name>\w+)[ \t]*:[ \t]*Float[ \t]*=[ \t]*"
    r"\((?P<v>\w+)[ \t]*<[ \t]*0[ \t]*\?[ \t]*-(?P=v)[ \t]*:[ \t]*(?P=v)\)[ \t]*;"
)


def assign_re(v, a, b):
    return re.compile(
        r"\b" + re.escape(v) + r"\s*(?::\s*[\w.<>]+)?\s*=\s*"
        + re.escape(a) + r"\s*-\s*" + re.escape(b) + r"\s*;"
    )


def reassigned(text, v, start):
    return re.search(r"\b" + re.escape(v) + r"\s*=[^=]", text[start:]) is not None


def fresh_name(text, base):
    name = base + "T"
    while re.search(r"\b" + re.escape(name) + r"\b", text):
        name += "T"
    return name


def fold_conditions(text: str):
    """Pass 1: (A - B < 0 ? -V : V) -> (V < 0 ? -V : V) when V = A - B is live."""
    count = 0

    def repl(m):
        nonlocal count
        a, b, v1, v2 = m.group(1), m.group(2), m.group(3), m.group(4)
        if v1 != v2 or a == v1 or b == v1:
            return m.group(0)
        pre = text[: m.start()]
        assigns = list(assign_re(v1, a, b).finditer(pre))
        if not assigns:
            return m.group(0)
        last = assigns[-1]
        if reassigned(pre, v1, last.end()):
            return m.group(0)
        count += 1
        return f"({v1} < 0 ? -{v1} : {v1})"

    return TERNARY.sub(repl, text), count


def fold_floor(text: str):
    """Pass 2: statement-level Math.floor((V < 0 ? -V : V)) -> Int temp + floor."""
    count = 0

    def repl(m):
        nonlocal count
        name, v, indent = m.group("name"), m.group("v"), m.group("indent")
        # Only rewrite `var`-declared or plain assignments; skip if the name is
        # used with a `var` keyword missing but declared elsewhere is fine.
        tmp = fresh_name(text, name)
        count += 1
        decl = f"{indent}var {tmp}: Int = ({v} < 0 ? -{v} : {v});\n"
        return decl + m.group(0)[: m.group(0).find("Math.floor")] + f"Math.floor({tmp})"

    # We must rebuild because the match spans only up to the closing paren of
    # floor's arg; FLOOR_STMT captures through `))` — replace whole match.
    out = []
    pos = 0
    for m in FLOOR_STMT.finditer(text):
        name, v, indent = m.group("name"), m.group("v"), m.group("indent")
        tmp = fresh_name(text[: m.start()] + "".join(out), name)
        stmt = m.group(0)
        # stmt ends right after `))`; rebuild: prefix + `var tmp:Int=(...);` + stmt with arg swapped
        new_stmt = stmt.replace(
            f"Math.floor(({v} < 0 ? -{v} : {v}))", f"Math.floor({tmp})", 1
        )
        out.append(text[pos : m.start()])
        out.append(f"{indent}var {tmp}: Int = ({v} < 0 ? -{v} : {v});\n")
        out.append(new_stmt)
        pos = m.end()
        count += 1
    out.append(text[pos:])
    return "".join(out), count


def fold_float_decl(text: str):
    """Pass 3: `var NAME: Float = (V<0?-V:V);` -> Int temp + Float widen."""
    count = 0

    def repl(m):
        nonlocal count
        name, v = m.group("name"), m.group("v")
        tmp = fresh_name(text, name)
        count += 1
        return f"var {tmp}: Int = ({v} < 0 ? -{v} : {v});\n        var {name}: Float = {tmp};"

    # fresh_name against whole text is fine (names only grow); indent fixed to
    # 8 spaces is wrong in general — capture indent instead.
    FLOAT_DECL2 = re.compile(
        r"(?P<indent>[ \t]*)var[ \t]+(?P<name>\w+)[ \t]*:[ \t]*Float[ \t]*=[ \t]*"
        r"\((?P<v>\w+)[ \t]*<[ \t]*0[ \t]*\?[ \t]*-(?P=v)[ \t]*:[ \t]*(?P=v)\)[ \t]*;"
    )

    def repl2(m):
        nonlocal count
        name, v, indent = m.group("name"), m.group("v"), m.group("indent")
        tmp = fresh_name(text, name)
        count += 1
        return (
            f"{indent}var {tmp}: Int = ({v} < 0 ? -{v} : {v});\n"
            f"{indent}var {name}: Float = {tmp};"
        )

    return FLOAT_DECL2.sub(repl2, text), count


def process_text(text: str):
    text, n1 = fold_conditions(text)
    text, n2 = fold_floor(text)
    text, n3 = fold_float_decl(text)
    return text, n1 + n2 + n3, (n1, n2, n3)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default="deadcells/src/game")
    ap.add_argument("--dry", action="store_true")
    args = ap.parse_args()
    root = pathlib.Path(args.root)
    total = 0
    changed = 0
    for path in sorted(root.rglob("*.hx")):
        text = path.read_text(encoding="utf-8")
        new, n, parts = process_text(text)
        if n:
            changed += 1
            total += n
            if not args.dry:
                path.write_text(new, encoding="utf-8")
            print(f"{path}: {n} {parts}")
    print(f"total {total} in {changed} files" + (" (dry)" if args.dry else ""))


if __name__ == "__main__":
    main()
