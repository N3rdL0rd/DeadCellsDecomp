#!/usr/bin/env python3
"""Fast client for tools/score_server.py.

Usage: uv run tools/score_fast.py --hl deadcells/bin/hlboot.match.dat [--diff] NAME...
Output lines match /tmp/score_one.py exactly.
Start the server first: uv run tools/score_server.py
"""
import argparse
import json
import os
import socket
import sys

DEFAULT_SOCKET = "/tmp/deadcells-score.sock"


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--hl", required=True, help="path to recompiled hl")
    ap.add_argument("--diff", action="store_true")
    ap.add_argument("--socket", default=os.environ.get("SCORE_SOCKET", DEFAULT_SOCKET))
    ap.add_argument("names", nargs="+")
    a = ap.parse_args()

    req = {"hl": a.hl, "names": a.names, "diff": a.diff}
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
    for r in resp["results"]:
        name = r["name"]
        if r["verdict"] == "MISSING":
            where = r.get("missing_in", "original")
            print(f"{name}: MISSING IN {where.upper()}")
            continue
        if r["verdict"] == "ERROR":
            print(f"{name}: ERROR {r.get('error', '')}")
            continue
        print(f"{name}: {r['score']:.1%} {r['verdict']} ({r['orig_ops']} vs {r['recomp_ops']} ops)")
        if a.diff:
            if r.get("diff"):
                print(r["diff"])
            print()
    return 0


if __name__ == "__main__":
    sys.exit(main())
