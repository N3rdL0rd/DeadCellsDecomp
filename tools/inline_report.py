#!/usr/bin/env python3
"""List the inline calls of the original bytecode that the rebuilt game still writes out by hand.

    uv run tools/inline_report.py                       # every inline file:line and its callers
    uv run tools/inline_report.py --summary             # counts per inline source file
    uv run tools/inline_report.py --at Cooldown.hx:225
    uv run tools/inline_report.py --function en.Hero.

Code from a macro, and the default-argument values of an inline function, keep
the file and lines of the callee in the debug info. For every
game function, the copies attributed to each source file in the original are
compared with those in the rebuilt image. A file is "absent" when the rebuilt
function has no copy from it at all. Line numbers are those of the original.
Closures are counted with the function that creates them.
"""

import argparse
import collections
import gc
import sys
from pathlib import Path

from crashlink.core import Bytecode
from crashlink.decomp.inlines import InlineFinder

ROOT = Path(__file__).resolve().parent.parent
GAME_SRC = ROOT / "deadcells" / "src" / "game"


def source_path(path: str) -> str:
    """The part of a debug file path that does not depend on where the image was built."""
    path = path.replace("\\", "/")
    for marker in ("/std/", "/src/game/", "/src/support/", "/src/windows/"):
        if marker in path:
            return ("std/" if marker == "/std/" else "") + path.split(marker, 1)[1]
    return path


def is_game(name: str) -> bool:
    top = name.split(".", 1)[0].lstrip("$")
    return (GAME_SRC / top).is_dir() or (GAME_SRC / f"{top}.hx").is_file()


def closure_owners(code: Bytecode) -> dict[int, int]:
    """Function index of every closure -> index of the function creating it."""
    owners = {}
    for func in code.functions:
        for op in func.ops:
            if op.op in ("StaticClosure", "InstanceClosure"):
                target = op.df["fun"].value
                if target != func.findex.value:
                    owners[target] = func.findex.value
    return owners


def extract(image: Path) -> tuple[set[str], dict]:
    """The game functions of `image`, and their inlined copies as
    {function: {source file: [(first line, last line, opcodes)]}}."""
    code = Bytecode.from_path(str(image))
    finder = InlineFinder(code)
    inlined = finder.find()
    owners = closure_owners(code)
    names = {func.findex.value: code.full_func_name(func) for func in code.functions}

    def owner_name(findex: int) -> str:
        seen = set()
        while names.get(findex, "<none>").startswith("<none>") and findex in owners and findex not in seen:
            seen.add(findex)
            findex = owners[findex]
        return names.get(findex, "<none>")

    functions = {name for name in names.values() if is_game(name)}
    copies: dict = collections.defaultdict(lambda: collections.defaultdict(list))
    for fn in inlined:
        if fn.kind != "source":
            continue
        path = source_path(fn.path)
        for site in fn.sites:
            name = owner_name(site.findex)
            if site.whole_function or name not in functions:
                continue
            ops = code.fn(site.findex).ops
            copies[name][path].append((fn.first_line, fn.last_line, tuple(ops[k].op for k in site.ops)))
    return functions, {name: dict(files) for name, files in copies.items()}


def unmatched(original: list, rebuilt: list) -> list:
    """The original copies left over after pairing them with the rebuilt ones, copies
    with the same opcodes first."""
    available = collections.Counter(ops for _, _, ops in rebuilt)
    spare = len(rebuilt)
    left = []
    for copy in original:
        if available[copy[2]]:
            available[copy[2]] -= 1
            spare -= 1
        else:
            left.append(copy)
    return left[spare:]


def path_matches(path: str, wanted: str) -> bool:
    return path == wanted or path.endswith("/" + wanted)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--original", type=Path, default=ROOT / "hlboot.dat")
    parser.add_argument("--recompiled", type=Path, default=ROOT / "deadcells" / "bin" / "hlboot.dat")
    parser.add_argument("--function", help="only functions whose name contains this")
    parser.add_argument("--at", help="only this inline source, as file.hx or file.hx:line")
    parser.add_argument("--summary", action="store_true", help="counts per inline source file only")
    args = parser.parse_args()

    at_path, at_line = args.at, None
    if args.at and args.at.rpartition(":")[2].isdigit():
        at_path, _, line = args.at.rpartition(":")
        at_line = int(line)

    for image in (args.original, args.recompiled):
        if not image.is_file():
            sys.exit(f"{image}: not found")
    functions, original = extract(args.original)
    gc.collect()
    rebuilt_functions, rebuilt = extract(args.recompiled)

    # file -> line range -> function -> missing copies
    expanded: dict = collections.defaultdict(lambda: collections.defaultdict(collections.Counter))
    absent: dict = collections.defaultdict(set)
    for name, files in original.items():
        if name not in rebuilt_functions or (args.function and args.function not in name):
            continue
        for path, copies in files.items():
            if at_path and not path_matches(path, at_path):
                continue
            if at_line is not None:
                copies = [c for c in copies if c[0] <= at_line <= c[1]]
                if not copies:
                    continue
            ours = rebuilt.get(name, {}).get(path, [])
            if not ours:
                absent[path].add(name)
            if at_line is not None:
                ours = [c for c in rebuilt.get(name, {}).get(path, []) if c[2] in {o[2] for o in copies}]
            for first, last, _ in unmatched(copies, ours):
                expanded[path][(first, last)][name] += 1

    def users(path: str) -> set:
        return set().union(*expanded[path].values())

    order = sorted(expanded, key=lambda p: (-len(absent.get(p, ())), -len(users(p)), p))
    for path in order:
        ranges = expanded[path]
        total = sum(sum(counter.values()) for counter in ranges.values())
        print(f"{path}: {total} copies in {len(users(path))} functions, absent from {len(absent.get(path, ()))}")
        if args.summary:
            continue
        for (first, last), counter in sorted(ranges.items()):
            lines = str(first) if first == last else f"{first}-{last}"
            print(f"  {path}:{lines}  ({len(counter)} functions)")
            for name, count in sorted(counter.items()):
                print(f"    {name}" + (f" x{count}" if count > 1 else ""))

    missing_functions = set().union(*absent.values()) if absent else set()
    copies = sum(sum(c.values()) for ranges in expanded.values() for c in ranges.values())
    print(
        f"{len(missing_functions)} of {len(functions & rebuilt_functions)} game functions lack an inline "
        f"source file the original has; {copies} copies still expanded in {len(order)} files"
    )


if __name__ == "__main__":
    main()
