#!/usr/bin/env python3
"""
Structural type-layout diff between the original game bytecode and the
recompiled client.

Field and prototype order is significant in HashLink: a shifted field index
changes every `Field`/`SetField` operand, and a shifted prototype index changes
every `CallMethod` operand, even when the source semantics are unchanged. This
tool reports, per shared class, whether its field/proto sets are identical but
reordered, or whether members are missing/extra.

Usage:
    uv run tools/type_layout_diff.py --game-only            # summary + top shifts
    uv run tools/type_layout_diff.py --game-only --limit 50
    uv run tools/type_layout_diff.py --game-only --json layout.json
    uv run tools/type_layout_diff.py --game-only --class en.Hero
"""

import argparse
import json
import sys
from pathlib import Path

from crashlink.core import Bytecode
from crashlink.disasm import type_name

sys.path.insert(0, str(Path(__file__).parent))
from diff_opcodes import ORIGINAL_HL, RECOMPILED_HL, game_top_level_names, top_level_name


def resolved_names(items, code):
    return [item.name.resolve(code) for item in items]


def compare_sequence(orig_names, recomp_names):
    """Return (status, detail). status: same | reordered | content."""
    if orig_names == recomp_names:
        return "same", {}
    if len(orig_names) == len(recomp_names) and set(orig_names) == set(recomp_names):
        shifted = []
        orig_pos = {n: i for i, n in enumerate(orig_names)}
        for i, n in enumerate(recomp_names):
            if orig_pos[n] != i:
                shifted.append({"name": n, "original": orig_pos[n], "recompiled": i})
        return "reordered", {"shifted": shifted}
    missing = [n for n in orig_names if n not in set(recomp_names)]
    extra = [n for n in recomp_names if n not in set(orig_names)]
    return "content", {"missing": missing, "extra": extra}


def layout_map(code):
    out = {}
    for ty in code.types:
        if type_name(code, ty) == "<none>":
            continue
        defn = ty.definition
        if not hasattr(defn, "fields") or not hasattr(defn, "protos"):
            continue
        name = type_name(code, ty)
        out[name] = {
            "fields": resolved_names(defn.fields, code),
            "protos": resolved_names(defn.protos, code),
        }
    return out


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--original", default=str(ORIGINAL_HL))
    parser.add_argument("--recompiled", default=str(RECOMPILED_HL))
    parser.add_argument("--game-only", action="store_true", help="only classes whose top-level package is ours")
    parser.add_argument("--class", dest="class_name", help="show one class by full name")
    parser.add_argument("--limit", type=int, default=40, help="rows to print (default 40)")
    parser.add_argument("--json", help="write full result to this path")
    args = parser.parse_args()

    original = Bytecode.from_path(args.original)
    recompiled = Bytecode.from_path(args.recompiled)
    orig_layout = layout_map(original)
    recomp_layout = layout_map(recompiled)
    game_names = game_top_level_names()

    rows = []
    for name in sorted(set(orig_layout) & set(recomp_layout)):
        if args.game_only and top_level_name(name) not in game_names:
            continue
        if args.class_name and name != args.class_name:
            continue
        of, rf = orig_layout[name]["fields"], recomp_layout[name]["fields"]
        op, rp = orig_layout[name]["protos"], recomp_layout[name]["protos"]
        f_status, f_detail = compare_sequence(of, rf)
        p_status, p_detail = compare_sequence(op, rp)
        if f_status == "same" and p_status == "same":
            continue
        shifted_fields = len(f_detail.get("shifted", []))
        shifted_protos = len(p_detail.get("shifted", []))
        rows.append(
            {
                "class": name,
                "fields": f_status,
                "protos": p_status,
                "shifted_fields": shifted_fields,
                "shifted_protos": shifted_protos,
                "field_detail": f_detail,
                "proto_detail": p_detail,
                "original_fields": of,
                "recompiled_fields": rf,
                "original_protos": op,
                "recompiled_protos": rp,
            }
        )

    rows.sort(key=lambda r: (r["shifted_fields"] + r["shifted_protos"], r["class"]), reverse=False)
    reordered = [r for r in rows if r["fields"] == "reordered" or r["protos"] == "reordered"]
    content = [r for r in rows if r["fields"] == "content" or r["protos"] == "content"]
    print(f"{len(rows)} differing layouts: {len(reordered)} pure reorders, {len(content)} member-content changes")
    print(f"pure field reorders: {sum(1 for r in rows if r['fields'] == 'reordered')}")
    print(f"pure proto reorders: {sum(1 for r in rows if r['protos'] == 'reordered')}")
    print()
    for r in rows[: args.limit]:
        bits = []
        if r["fields"] != "same":
            bits.append(f"fields {r['fields']} ({r['shifted_fields']} shifted)")
        if r["protos"] != "same":
            bits.append(f"protos {r['protos']} ({r['shifted_protos']} shifted)")
        print(f"{r['class']}: " + ", ".join(bits))
        if r["fields"] == "reordered":
            for s in r["field_detail"]["shifted"][:8]:
                print(f"  field {s['name']}: {s['original']} -> {s['recompiled']}")
        if r["protos"] == "reordered":
            for s in r["proto_detail"]["shifted"][:8]:
                print(f"  proto {s['name']}: {s['original']} -> {s['recompiled']}")
        if r["fields"] == "content":
            print(f"  missing fields: {r['field_detail']['missing'][:8]}")
            print(f"  extra fields:   {r['field_detail']['extra'][:8]}")

    if args.json:
        Path(args.json).write_text(json.dumps(rows, indent=2))
        print(f"\nwrote {args.json}")


if __name__ == "__main__":
    main()
