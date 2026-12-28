#!/usr/bin/env python3
"""
Function-level bytecode matching for the decompilation.

Compares every function in the recompiled build (deadcells/bin/hlboot.dat)
against the same-named function in the original game (hlboot.dat), using
crashlink's disassembler to measure opcode similarity. A match requires equal
behavioural signatures (`crashlink.equivalence`), even when all opcode lines
are identical.

Operand formatting/scoring mirrors crashlink's own `crashtest` decompiler
test harness (crashtest/run.py: _fmt_operand/to_asm_resolved/op_similarity),
so a diff shows real resolved values (strings, type names, function names)
instead of raw constant-pool indices, and isn't thrown off by pool-ordering
differences that aren't real mismatches.

Usage:
    uv run tools/diff_opcodes.py                       # summary table
    uv run tools/diff_opcodes.py --game-only           # only game packages/classes
    uv run tools/diff_opcodes.py --function Boot.main  # opcode diff + signature verdict
    uv run tools/diff_opcodes.py --function Boot.main --explain  # canonical form diff
    uv run tools/diff_opcodes.py --json out.json       # machine-readable dump
    uv run tools/diff_opcodes.py --no-equivalence      # fast opcode-only pass
    uv run tools/diff_opcodes.py --relaxed             # ignore throwing checks in signatures
"""

import argparse
import collections
import contextlib
import difflib
import json
import multiprocessing
import os
import sys
import tempfile
from pathlib import Path

from crashlink.core import (
    Bytecode,
    Function,
    Reg,
    SearchIndex,
    bytesRef,
    fIndex,
    floatRef,
    gIndex,
    intRef,
    strRef,
    tIndex,
)
from crashlink.disasm import type_name
from crashlink.equivalence import Signature, signature

ROOT = Path(__file__).resolve().parent.parent
ORIGINAL_HL = ROOT / "hlboot.dat"
RECOMPILED_HL = ROOT / "deadcells" / "bin" / "hlboot.dat"
SRC = ROOT / "deadcells" / "src" / "game"

# Generated project tooling / module glue that lives under deadcells/src/game
# but isn't game code - never part of decompilation stats.
TOOLING_CLASSES = {"import"}

# Full-project comparisons fork workers that each allocate signature state.
# Several concurrent comparisons can exhaust RAM, so full runs are serialised
# across processes and the default worker count is deliberately small.
_PROJECT_LOCK = Path(tempfile.gettempdir()) / "deadcells_diff_opcodes.lock"
_DEFAULT_JOBS = 4


@contextlib.contextmanager
def _project_lock():
    """Serialise full-project comparisons between processes when flock exists."""
    try:
        import fcntl
    except ImportError:  # pragma: no cover - non-POSIX
        yield
        return
    _PROJECT_LOCK.parent.mkdir(parents=True, exist_ok=True)
    with open(_PROJECT_LOCK, "w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        try:
            yield
        finally:
            fcntl.flock(lock, fcntl.LOCK_UN)


WINDOWS_SRC = ROOT / "deadcells" / "src" / "windows"


def game_top_level_names(include_windows: bool = False) -> set[str]:
    """
    Top-level package/class names that are actually ours to decompile, derived
    from what's physically present under deadcells/src/game rather than a
    hand-maintained list - this is what's left after vendored libraries
    (h2d/h3d/hxd/hxsl/hxbit/hscript/format/cdb/steam/dx/sdl) were pulled out
    via -lib (see docs/notes.md), so anything NOT in this set is either one of
    those libraries or the Haxe/HashLink/SDL standard library - present in
    both the original and recompiled bytecode "for free," not something this
    project is decompiling. `include_windows` also counts the classes that only
    exist in the Windows flavour (deadcells/src/windows, built with
    `build.windows.hxml`).
    """
    names = set()
    roots = [SRC] + ([WINDOWS_SRC] if include_windows else [])
    for root in roots:
        if not root.is_dir():
            continue
        for entry in root.iterdir():
            if entry.name.startswith("."):
                continue
            if entry.is_dir():
                names.add(entry.name)
            elif entry.suffix == ".hx":
                names.add(entry.stem)
    return names - TOOLING_CLASSES


def top_level_name(func_name: str) -> str:
    """'$Class.method' or 'pack.Class.method' -> 'Class' or 'pack'."""
    name = func_name[1:] if func_name.startswith("$") else func_name
    return name.split(".")[0]


def is_game_function(func_name: str, game_names: set[str]) -> bool:
    return top_level_name(func_name) in game_names


def _fmt_operand(val: object, code: Bytecode) -> str:
    """Resolve a single opcode operand to its semantic value (see crashtest/run.py)."""
    try:
        if isinstance(val, Reg):
            return f"r{val.value}"
        if isinstance(val, strRef):
            return repr(val.resolve(code))
        if isinstance(val, intRef):
            return str(val.resolve(code).value)
        if isinstance(val, floatRef):
            return str(val.resolve(code).value)
        if isinstance(val, fIndex):
            return code.full_func_name(val.resolve(code))
        if isinstance(val, tIndex):
            return type_name(code, val.resolve(code))
        if isinstance(val, gIndex):
            return f"global[{type_name(code, val.resolve(code))}]"
        if isinstance(val, bytesRef):
            return repr(val.resolve(code))
    except Exception:
        pass
    return str(val)


def func_asm_lines(code: Bytecode, func: Function) -> list[str]:
    """Opcode text with resolved operands, one instruction per line."""
    lines = []
    for op in func.ops:
        parts = [op.op or "?"] + [_fmt_operand(v, code) for v in op.df.values()]
        lines.append(". ".join(parts))
    return lines


def score(a_lines: list[str], b_lines: list[str]) -> float:
    """Ratio of matching opcode lines, via difflib's SequenceMatcher (same
    algorithm objdiff/asm-differ-style tools, and crashlink's own crashtest
    harness, use for instruction matching)."""
    if not a_lines and not b_lines:
        return 1.0
    return difflib.SequenceMatcher(None, a_lines, b_lines).ratio()


def signature_of(
    code: Bytecode,
    func: Function,
    *,
    strict: bool = True,
    ignore_positions: bool = True,
) -> Signature:
    """Crashlink behavioural signature, converting a bug/unsupported path into
    a reason instead of aborting the whole project comparison."""
    try:
        return signature(code, func, strict=strict, ignore_positions=ignore_positions)
    except Exception as exc:  # pragma: no cover - defensive against crashlink bugs
        return Signature(None, f"{type(exc).__name__}: {exc}")


def is_equivalent(
    original: Bytecode,
    orig_func: Function,
    recompiled: Bytecode,
    recomp_func: Function,
    *,
    strict: bool = True,
) -> bool:
    """True when crashlink's behavioural signatures prove the two functions behave
    the same (see crashlink.equivalence), regardless of opcode similarity. A
    False only means 'not proven'. Calls are compared by callee name, so this is
    relative to the callees themselves being matched/equivalent."""
    a = signature_of(original, orig_func, strict=strict)
    b = signature_of(recompiled, recomp_func, strict=strict)
    return a.matches(b)


def unique_function(index: SearchIndex, name: str) -> Function | None:
    """Resolve one bytecode function by exact full name; do not guess on collisions."""
    funcs = index.find(name)
    return funcs[0] if len(funcs) == 1 and isinstance(funcs[0], Function) else None


def _compare_function(
    name: str,
    original: Bytecode,
    recompiled: Bytecode,
    orig_idx: SearchIndex,
    recomp_idx: SearchIndex,
    strict: bool,
    use_equivalence: bool,
) -> dict:
    orig_func = unique_function(orig_idx, name)
    recomp_func = unique_function(recomp_idx, name)
    if orig_func is None or recomp_func is None:
        return {
            "status": "missing",
            "score": 0.0,
            "orig_ops": len(orig_func.ops) if orig_func is not None else 0,
            "recomp_ops": 0,
            "equivalence": "missing",
        }

    a = func_asm_lines(original, orig_func)
    b = func_asm_lines(recompiled, recomp_func)
    identical = a == b
    result = {
        "status": "partial",
        "score": 1.0 if identical else score(a, b),
        "orig_ops": len(a),
        "recomp_ops": len(b),
    }

    if not use_equivalence:
        result["equivalence"] = "skipped"
        return result

    orig_sig = signature_of(original, orig_func, strict=strict)
    recomp_sig = signature_of(recompiled, recomp_func, strict=strict)
    if orig_sig.matches(recomp_sig):
        result["status"] = "matched" if identical else "equivalent"
        result["score"] = 1.0
        result["equivalence"] = "proven"
    elif orig_sig.digest is None or recomp_sig.digest is None:
        result["equivalence"] = "unsupported"
        reasons = []
        if orig_sig.digest is None:
            reasons.append(f"original: {orig_sig.reason}")
        if recomp_sig.digest is None:
            reasons.append(f"recompiled: {recomp_sig.reason}")
        result["signature_reason"] = "; ".join(reasons)
    else:
        result["equivalence"] = "different"
    return result


# Forked worker processes inherit these globals copy-on-write, avoiding any
# pickling of the two loaded Bytecode images (which would be very slow).
_WORKER_CTX: dict = {}


def _worker_compare(name: str) -> tuple[str, dict]:
    ctx = _WORKER_CTX
    return name, _compare_function(
        name,
        ctx["original"],
        ctx["recompiled"],
        ctx["orig_idx"],
        ctx["recomp_idx"],
        ctx["strict"],
        ctx["use_equivalence"],
    )


def compare_project(
    original: Bytecode,
    recompiled: Bytecode,
    *,
    strict: bool = True,
    use_equivalence: bool = True,
    jobs: int | None = None,
    name_filter=None,
) -> dict:
    """Compare every original function name against the recompiled image.

    `jobs=None` uses `DIFF_OPCODES_JOBS` or 4 forked workers; pass `jobs=1` to
    stay in-process. Full runs are serialised across processes with a file lock
    because each worker allocates signature state and several concurrent runs
    can exhaust RAM. `name_filter` receives each original name and lets callers
    (e.g. build_site --game-only) skip vendor/stdlib functions before any
    opcode/signature work is done.
    """
    with _project_lock():
        return _compare_project_locked(
            original,
            recompiled,
            strict=strict,
            use_equivalence=use_equivalence,
            jobs=jobs,
            name_filter=name_filter,
        )


def _compare_project_locked(
    original: Bytecode,
    recompiled: Bytecode,
    *,
    strict: bool,
    use_equivalence: bool,
    jobs: int | None,
    name_filter,
) -> dict:
    orig_idx = SearchIndex.build(original)
    recomp_idx = SearchIndex.build(recompiled)

    names = [
        name
        for name, funcs in orig_idx._full.items()
        if (name_filter is None or name_filter(name))
        and any(isinstance(func, Function) for func in funcs)
    ]

    if jobs is None:
        jobs = int(os.environ.get("DIFF_OPCODES_JOBS", _DEFAULT_JOBS))
        jobs = max(1, min(8, jobs))

    if jobs <= 1 or len(names) < 64 or "fork" not in multiprocessing.get_all_start_methods():
        return {
            name: _compare_function(
                name, original, recompiled, orig_idx, recomp_idx, strict, use_equivalence
            )
            for name in names
        }

    _WORKER_CTX.clear()
    _WORKER_CTX.update(
        original=original,
        recompiled=recompiled,
        orig_idx=orig_idx,
        recomp_idx=recomp_idx,
        strict=strict,
        use_equivalence=use_equivalence,
    )
    try:
        ctx = multiprocessing.get_context("fork")
        chunksize = max(1, min(64, len(names) // max(1, jobs * 4)))
        with ctx.Pool(processes=jobs) as pool:
            pairs = pool.map(_worker_compare, names, chunksize=chunksize)
    finally:
        _WORKER_CTX.clear()
    by_name = dict(pairs)
    return {name: by_name[name] for name in names}


def print_summary(results: dict, *, show_reasons: bool = False) -> None:
    total = len(results)
    exact = sum(1 for r in results.values() if r["status"] == "matched")
    equivalent = sum(1 for r in results.values() if r["status"] == "equivalent")
    matched = exact + equivalent
    missing = sum(1 for r in results.values() if r["status"] == "missing")
    partial = sum(1 for r in results.values() if r["status"] == "partial")
    unsupported = sum(1 for r in results.values() if r.get("equivalence") == "unsupported")
    different = sum(1 for r in results.values() if r.get("equivalence") == "different")
    avg = sum(r["score"] for r in results.values()) / total if total else 0.0

    fraction = matched / total if total else 0.0
    print(f"{matched}/{total} functions matched ({fraction:.1%})")
    print(f"  {exact} proven with identical opcode lines, {equivalent} proven with differing opcode lines")
    print(
        f"  {missing} missing entirely, {partial} partial "
        f"({different} differing signatures, {unsupported} signature unavailable), "
        f"{avg:.1%} average score"
    )

    if show_reasons and unsupported:
        reasons = collections.Counter(
            r.get("signature_reason", "unknown") for r in results.values()
        )
        print("\nMost common signature-unavailable reasons:")
        for reason, count in reasons.most_common(10):
            print(f"  {count:5}x  {reason}")

    worst = sorted(
        (r for r in results.items() if r[1]["status"] not in ("matched", "equivalent")),
        key=lambda kv: kv[1]["score"],
    )[:20]
    if worst:
        print("\nLowest-scoring functions:")
        for name, r in worst:
            extra = f" [{r['equivalence']}]" if "equivalence" in r else ""
            print(f"  {r['score']:6.1%}  {name}{extra}")


def print_function_diff(
    original: Bytecode,
    recompiled: Bytecode,
    name: str,
    *,
    strict: bool = True,
    use_equivalence: bool = True,
    show_explain: bool = False,
) -> None:
    orig_func = unique_function(SearchIndex.build(original), name)
    recomp_func = unique_function(SearchIndex.build(recompiled), name)
    if orig_func is None:
        sys.exit(f"'{name}' does not identify a unique function in original bytecode")
    if recomp_func is None:
        sys.exit(f"'{name}' does not identify a unique function in recompiled bytecode")
    a = func_asm_lines(original, orig_func)
    b = func_asm_lines(recompiled, recomp_func)
    s = score(a, b)
    diff = difflib.unified_diff(a, b, fromfile="original", tofile="recompiled", lineterm="")
    print("\n".join(diff) or "(identical)")
    print(f"\nopcode score: {s:.1%}")
    if not use_equivalence:
        print("signature: SKIPPED")
        return

    orig_sig = signature_of(original, orig_func, strict=strict)
    recomp_sig = signature_of(recompiled, recomp_func, strict=strict)
    if orig_sig.matches(recomp_sig):
        verdict = "MATCH - crashlink proves identical behaviour"
    elif orig_sig.digest is not None and recomp_sig.digest is not None:
        verdict = "DIFFERENT - both functions have signatures, and they differ"
    else:
        verdict = "UNKNOWN - no signature for one or both functions"
    print(f"signature: {verdict}")
    print(f"  original:   {orig_sig}")
    print(f"  recompiled: {recomp_sig}")

    if show_explain and orig_sig.digest is not None and recomp_sig.digest is not None:
        from crashlink.equivalence.digest import explain

        ea = explain(original, orig_func, strict=strict).splitlines()
        eb = explain(recompiled, recomp_func, strict=strict).splitlines()
        print("\ncanonical form diff:")
        print("\n".join(difflib.unified_diff(ea, eb, fromfile="original", tofile="recompiled", lineterm="")))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--original", default=str(ORIGINAL_HL), help="path to the original hlboot.dat")
    parser.add_argument("--recompiled", default=str(RECOMPILED_HL), help="path to the recompiled .hl")
    parser.add_argument("--function", help="show a unified opcode diff for one Class.method")
    parser.add_argument("--explain", action="store_true", help="with --function, also diff canonical forms")
    parser.add_argument("--json", help="write full per-function results to this path")
    parser.add_argument(
        "--game-only",
        action="store_true",
        help="exclude vendored libraries and the Haxe/HL/SDL standard library from the summary",
    )
    parser.add_argument(
        "--no-equivalence",
        action="store_true",
        help="skip crashlink behavioural signatures (opcode similarity only, no matches)",
    )
    parser.add_argument(
        "--relaxed",
        action="store_true",
        help="use relaxed signatures (ignore null/cast checks that can throw)",
    )
    parser.add_argument(
        "--jobs",
        type=int,
        default=None,
        help=f"parallel workers for signature checks (default: {_DEFAULT_JOBS}, env DIFF_OPCODES_JOBS; 1 = in-process). Full runs are serialised across processes to bound memory.",
    )
    parser.add_argument(
        "--reasons",
        action="store_true",
        help="print the most common reasons a partial function has no signature",
    )
    args = parser.parse_args()
    if args.no_equivalence and args.explain:
        parser.error("--explain requires behavioural signatures")

    original = Bytecode.from_path(args.original)
    recompiled = Bytecode.from_path(args.recompiled)

    if args.function:
        print_function_diff(
            original, recompiled, args.function, strict=not args.relaxed,
            use_equivalence=not args.no_equivalence, show_explain=args.explain,
        )
        return

    name_filter = None
    if args.game_only:
        game_names = game_top_level_names()
        name_filter = lambda name: is_game_function(name, game_names)

    results = compare_project(
        original,
        recompiled,
        strict=not args.relaxed,
        use_equivalence=not args.no_equivalence,
        jobs=args.jobs,
        name_filter=name_filter,
    )
    print_summary(results, show_reasons=args.reasons)
    if args.json:
        Path(args.json).write_text(json.dumps(results, indent=2))
        print(f"\nwrote {args.json}")


if __name__ == "__main__":
    main()
