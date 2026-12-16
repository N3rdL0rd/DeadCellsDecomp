#!/usr/bin/env python3
"""Persistent bytecode scoring server.

Loads the original hlboot.dat once and answers newline-delimited JSON
requests over a Unix domain socket (or stdin with --stdio), so callers do
not pay the bytecode load + search-index cost on every invocation.

Verdicts/scores match /tmp/score_one.py (via tools/diff_opcodes.py):
EQUIVALENT when crashlink signature digests match, else EXACT when the
opcode score is 1.0, else DIFFERENT with the raw score, else MISSING.

Request:  hl = path to recompiled hl, names = [function names],
          diff = include unified diffs (default false)
Response: {"results": [{name, score, verdict, orig_ops, recomp_ops,
                        diff?, missing_in?, error?}, ...]}
A malformed request yields {"error": "..."} and the server keeps serving.

Start: uv run tools/score_server.py [--socket PATH] [--original PATH]
       uv run tools/score_server.py --stdio
Client: tools/score_fast.py
"""
import argparse
import difflib
import json
import os
import socket
import socketserver
import sys
import threading
from collections import OrderedDict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from diff_opcodes import func_asm_lines, score, signature_of  # noqa: E402
from crashlink.core import Bytecode, SearchIndex  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_SOCKET = "/tmp/deadcells-score.sock"
MAX_CACHE = 4


def log(msg):
    print(msg, file=sys.stderr, flush=True)


class Scorer:
    def __init__(self, original_path):
        self.original_path = str(original_path)
        log(f"loading original {self.original_path} ...")
        self.original = Bytecode.from_path(self.original_path)
        self.orig_index = SearchIndex.build(self.original)
        log(f"original ready ({len(self.orig_index._full)} functions)")
        self._cache = OrderedDict()
        self._lock = threading.Lock()

    def recompiled(self, hl_path):
        p = Path(hl_path).expanduser()
        if not p.is_absolute():
            p = (Path.cwd() / p)
        st = p.stat()
        key = (str(p), st.st_mtime_ns, st.st_size)
        with self._lock:
            hit = self._cache.pop(key, None)
            if hit is not None:
                self._cache[key] = hit
                return hit
        log(f"loading recompiled {p} ...")
        code = Bytecode.from_path(str(p))
        idx = SearchIndex.build(code)
        entry = (code, idx)
        with self._lock:
            self._cache[key] = entry
            while len(self._cache) > MAX_CACHE:
                self._cache.popitem(last=False)
        return entry

    def score_one(self, name, code, idx, want_diff):
        of = self.orig_index._full.get(name)
        if not of:
            return {"name": name, "score": 0.0, "verdict": "MISSING",
                    "orig_ops": 0, "recomp_ops": 0, "missing_in": "original"}
        rf = idx._full.get(name)
        if not rf:
            return {"name": name, "score": 0.0, "verdict": "MISSING",
                    "orig_ops": len(of[0].ops), "recomp_ops": 0,
                    "missing_in": "recompiled"}
        oa = func_asm_lines(self.original, of[0])
        rb = func_asm_lines(code, rf[0])
        s = score(oa, rb)
        so = signature_of(self.original, of[0])
        sr = signature_of(code, rf[0])
        if so.digest is not None and so.matches(sr):
            verdict = "EQUIVALENT"
        elif s == 1.0:
            verdict = "EXACT"
        else:
            verdict = "DIFFERENT"
        out = {"name": name, "score": s, "verdict": verdict,
               "orig_ops": len(oa), "recomp_ops": len(rb)}
        if want_diff:
            out["diff"] = "\n".join(difflib.unified_diff(
                oa, rb, fromfile="orig", tofile="rec", lineterm="", n=2))
        return out

    def handle(self, req):
        if not isinstance(req, dict):
            return {"error": "request must be a JSON object"}
        hl = req.get("hl") or req.get("recompiled")
        names = req.get("names")
        want_diff = bool(req.get("diff", False))
        if not isinstance(hl, str) or not hl:
            return {"error": "request requires 'hl' (path to recompiled hl)"}
        if not isinstance(names, list) or not all(isinstance(n, str) for n in names):
            return {"error": "request requires 'names' (list of strings)"}
        try:
            code, idx = self.recompiled(hl)
        except Exception as exc:
            return {"error": f"cannot load hl {hl!r}: {type(exc).__name__}: {exc}"}
        results = []
        for name in names:
            try:
                results.append(self.score_one(name, code, idx, want_diff))
            except Exception as exc:
                results.append({"name": name, "score": 0.0, "verdict": "ERROR",
                                "orig_ops": 0, "recomp_ops": 0,
                                "error": f"{type(exc).__name__}: {exc}"})
        return {"results": results}


class Handler(socketserver.StreamRequestHandler):
    scorer = None

    def handle(self):
        for raw in self.rfile:
            if not raw.strip():
                continue
            try:
                req = json.loads(raw)
            except Exception as exc:
                resp = {"error": f"invalid JSON: {exc}"}
            else:
                try:
                    resp = self.scorer.handle(req)
                except Exception as exc:
                    resp = {"error": f"{type(exc).__name__}: {exc}"}
            try:
                self.wfile.write((json.dumps(resp) + "\n").encode())
                self.wfile.flush()
            except (BrokenPipeError, ConnectionResetError):
                break


class UnixServer(socketserver.ThreadingMixIn, socketserver.UnixStreamServer):
    daemon_threads = True
    allow_reuse_address = True


def serve_stdio(scorer):
    log("serving on stdin/stdout")
    for raw in sys.stdin:
        if not raw.strip():
            continue
        try:
            req = json.loads(raw)
        except Exception as exc:
            resp = {"error": f"invalid JSON: {exc}"}
        else:
            try:
                resp = scorer.handle(req)
            except Exception as exc:
                resp = {"error": f"{type(exc).__name__}: {exc}"}
        sys.stdout.write(json.dumps(resp) + "\n")
        sys.stdout.flush()


def serve_socket(scorer, sock_path):
    path = Path(sock_path)
    if path.exists():
        probe = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        try:
            probe.connect(str(path))
        except OSError:
            path.unlink()
        else:
            probe.close()
            log(f"error: a server is already listening on {path}; stop it first")
            return 2
        finally:
            probe.close()
    Handler.scorer = scorer
    server = UnixServer(str(path), Handler)
    log(f"serving on {path}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
        path.unlink(missing_ok=True)
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--original", default=str(ROOT / "hlboot.dat"))
    ap.add_argument("--socket", default=os.environ.get("SCORE_SOCKET", DEFAULT_SOCKET))
    ap.add_argument("--stdio", action="store_true",
                    help="read newline-delimited JSON requests from stdin")
    a = ap.parse_args()
    scorer = Scorer(a.original)
    if a.stdio:
        serve_stdio(scorer)
        return 0
    return serve_socket(scorer, a.socket)


if __name__ == "__main__":
    sys.exit(main())
