#!/usr/bin/env python3
"""Fast client for tools/score_server.py.

Usage: uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat [--diff] NAME...
Without aliases, output lines match /tmp/score_one.py exactly.
Start the server first: uv run tools/score_server.py
"""
import argparse
import json
import os
import socket
import sys

DEFAULT_SOCKET = "/tmp/deadcells-score.sock"


def score_line(name, result):
    return (f"{name}: {result['score']:.1%} {result['verdict']} "
            f"({result['orig_ops']} vs {result['recomp_ops']} ops)")


def rank(result):
    verdict = result["verdict"]
    return verdict in ("EXACT", "EQUIVALENT"), result["score"], verdict == "EXACT"


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--hl", required=True, help="path to recompiled hl")
    ap.add_argument("--diff", action="store_true")
    aliases = ap.add_mutually_exclusive_group()
    aliases.add_argument("--variants", action="store_true", help="score every numbered sibling")
    aliases.add_argument("--pair", action="append", nargs=2, metavar=("ORIG", "RECOMP"),
                         help="score a recompiled name against a different original name (repeatable)")
    ap.add_argument("--socket", default=os.environ.get("SCORE_SOCKET", DEFAULT_SOCKET))
    ap.add_argument("names", nargs="*")
    a = ap.parse_args()

    req = {"hl": a.hl, "diff": a.diff}
    if a.pair:
        if a.names:
            ap.error("--pair cannot be combined with positional names")
        req["pairs"] = a.pair
    else:
        if not a.names:
            ap.error("specify at least one function name or --pair")
        req["names"] = a.names
        if a.variants:
            req["variants"] = True
    try:
        conn = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        conn.connect(a.socket)
    except (FileNotFoundError, ConnectionRefusedError) as exc:
        start = "uv run tools/score_server.py"
        if a.socket != DEFAULT_SOCKET:
            start += f" --socket {a.socket}"
        print(f"error: score server not reachable at {a.socket} ({exc.strerror or exc}). "
              f"Start it with: {start}", file=sys.stderr)
        return 2
    with conn:
        f = conn.makefile("rwb")
        f.write((json.dumps(req) + "\n").encode())
        f.flush()
        line = f.readline()
    if not line:
        print("error: score server closed the connection without replying", file=sys.stderr)
        return 1
    resp = json.loads(line)
    if "error" in resp:
        print(f"error: {resp['error']}", file=sys.stderr)
        return 1
    best = {}
    for r in resp["results"]:
        original = r["name"]
        recomp = r.get("recomp_name", original)
        if a.variants and recomp == original and r.get("missing_in") != "variants":
            print("error: score server does not support variant requests; restart it", file=sys.stderr)
            return 1
        name = f"{recomp} -> {original}" if recomp != original else original
        if r["verdict"] == "MISSING":
            where = r.get("missing_in", "original")
            if where == "variants":
                print(f"{name}: NO COMPILED VARIANTS")
            else:
                print(f"{name}: MISSING IN {where.upper()}")
            continue
        if r["verdict"] == "ERROR":
            print(f"{name}: ERROR {r.get('error', '')}")
            continue
        if a.variants and (original not in best or rank(r) > rank(best[original])):
            best[original] = r
        print(score_line(name, r))
        if a.diff:
            if r.get("diff"):
                print(r["diff"])
            print()
    if a.variants:
        for name in dict.fromkeys(a.names):
            if name in best:
                result = best[name]
                print("BEST: " + score_line(f"{name} <- {result['recomp_name']}", result))
            else:
                print(f"BEST: {name}: NO SCORED VARIANTS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
