#!/usr/bin/env python3
"""Persistent bytecode scoring server.

Loads the original hlboot.dat once and answers newline-delimited JSON
requests over a Unix domain socket (or stdin with --stdio), so callers do
not pay the bytecode load + search-index cost on every invocation.

EQUIVALENT requires matching behavioural signatures. DIFFERENT means
equivalence was not proven, even at an opcode score of 1.0. MISSING
means a name does not identify a unique bytecode function.

Request:  hl = path to recompiled hl, names = [function names],
          variants = discover numbered siblings for names (default false),
          or pairs = [[original name, recompiled name], ...] instead of names,
          diff = include unified diffs (default false),
          use_equivalence = check behavioural signatures (default true),
          strict = require throwing checks to match (default true),
          relaxed = override strict (default false)
Response: {"results": [{name, score, verdict, orig_ops, recomp_ops,
                        recomp_name?, diff?, missing_in?, error?}, ...]}
A malformed request yields {"error": "..."} and the server keeps serving.

Start: uv run tools/score_server.py [--socket PATH] [--original PATH]
       uv run tools/score_server.py --stdio
Client: tools/score_fast.py
"""
import argparse
import ctypes
import difflib
import gc
import json
import os
import re
import resource
import socket
import socketserver
import sys
import threading
from collections import OrderedDict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from diff_opcodes import func_asm_lines, is_equivalent, score, unique_function  # noqa: E402
from crashlink.core import Bytecode, SearchIndex  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_SOCKET = "/tmp/deadcells-score.sock"
MAX_CACHE = 4
VARIANT_NAME = re.compile(r"(.+)__v([0-9]+)")


def log(msg):
    print(msg, file=sys.stderr, flush=True)


SOFT_RSS = 20 * 1024 ** 3  # past this resident size, an eviction forces a collection


def resident_bytes():
    with open("/proc/self/statm") as f:
        return int(f.read().split()[1]) * os.sysconf("SC_PAGE_SIZE")


def release_memory():
    """Return evicted images' memory once the process is large. An evicted image is a reference cycle the
    collector frees on its own schedule, so the server saw-tooths; a full collection over every resident
    image costs ~20 s, which would double each load, so it only runs when the size warrants it."""
    if resident_bytes() < SOFT_RSS:
        return
    gc.collect()
    try:
        ctypes.CDLL("libc.so.6").malloc_trim(0)
    except OSError:
        pass


class Scorer:
    def __init__(self, original_path):
        self.original_path = str(original_path)
        log(f"loading original {self.original_path} ...")
        self.original = Bytecode.from_path(self.original_path)
        self.orig_index = SearchIndex.build(self.original)
        log(f"original ready ({len(self.orig_index._full)} functions)")
        self._cache = OrderedDict()
        self._lock = threading.Lock()
        self._load_lock = threading.Lock()

    def _lookup(self, key):
        with self._lock:
            hit = self._cache.pop(key, None)
            if hit is not None:
                self._cache[key] = hit
            return hit

    def recompiled(self, hl_path):
        p = Path(hl_path).expanduser()
        if not p.is_absolute():
            p = (Path.cwd() / p)
        st = p.stat()
        key = (str(p), st.st_mtime_ns, st.st_size)
        hit = self._lookup(key)
        if hit is not None:
            return hit
        # One load at a time. A full image is ~1.7 GB resident and a load peaks above that, so a client
        # per agent all scoring a fresh build at once would multiply it; queueing bounds the peak, and
        # the re-check lets clients asking for the same image share a single load.
        with self._load_lock:
            hit = self._lookup(key)
            if hit is not None:
                return hit
            log(f"loading recompiled {p} ...")
            code = Bytecode.from_path(str(p))
            entry = (code, SearchIndex.build(code))
            evicted = 0
            with self._lock:
                self._cache[key] = entry
                while len(self._cache) > MAX_CACHE:
                    self._cache.popitem(last=False)
                    evicted += 1
            if evicted:
                release_memory()
            return entry

    def score_one(
        self, name, code, idx, want_diff, *, recomp_name=None, strict=True, use_equivalence=True
    ):
        of = unique_function(self.orig_index, name)
        if of is None:
            return {"name": name, "score": 0.0, "verdict": "MISSING",
                    "orig_ops": 0, "recomp_ops": 0, "missing_in": "original"}
        rf = unique_function(idx, name if recomp_name is None else recomp_name)
        if rf is None:
            return {"name": name, "score": 0.0, "verdict": "MISSING",
                    "orig_ops": len(of.ops), "recomp_ops": 0,
                    "missing_in": "recompiled"}
        oa = func_asm_lines(self.original, of)
        rb = func_asm_lines(code, rf)
        identical = oa == rb
        s = 1.0 if identical else score(oa, rb)
        proven = use_equivalence and is_equivalent(self.original, of, code, rf, strict=strict)
        verdict = "EQUIVALENT" if proven else "DIFFERENT"
        out = {"name": name, "score": s, "verdict": verdict,
               "orig_ops": len(oa), "recomp_ops": len(rb)}
        if want_diff:
            out["diff"] = "" if identical else "\n".join(difflib.unified_diff(
                oa, rb, fromfile="orig", tofile="rec", lineterm="", n=2))
        return out

    def handle(self, req):
        if not isinstance(req, dict):
            return {"error": "request must be a JSON object"}
        hl = req.get("hl") or req.get("recompiled")
        variants = bool(req.get("variants", False))
        names = req.get("names")
        pairs = req.get("pairs")
        want_diff = bool(req.get("diff", False))
        strict = req.get("strict") is not False and req.get("relaxed") is not True
        use_equivalence = (
            req.get("use_equivalence", req.get("equivalence")) is not False
            and req.get("no_equivalence") is not True
        )
        if not isinstance(hl, str) or not hl:
            return {"error": "request requires 'hl' (path to recompiled hl)"}
        if "pairs" in req:
            if "names" in req or variants:
                return {"error": "'pairs' cannot be combined with 'names' or 'variants'"}
            if not isinstance(pairs, list) or not all(
                isinstance(p, list) and len(p) == 2 and all(isinstance(n, str) for n in p)
                for p in pairs
            ):
                return {"error": "'pairs' must be a list of [original name, recompiled name]"}
        elif not isinstance(names, list) or not all(isinstance(n, str) for n in names):
            return {"error": "request requires 'names' (list of strings)"}
        try:
            code, idx = self.recompiled(hl)
        except Exception as exc:
            return {"error": f"cannot load hl {hl!r}: {type(exc).__name__}: {exc}"}
        if pairs is None:
            pairs = variant_pairs(names, idx) if variants else ((n, n) for n in names)
        results = []
        for name, recomp_name in pairs:
            if recomp_name is None:
                # Never score the unmodified method when its siblings were not emitted.
                results.append({"name": name, "score": 0.0, "verdict": "MISSING",
                                "orig_ops": 0, "recomp_ops": 0, "missing_in": "variants"})
                continue
            try:
                result = self.score_one(
                    name, code, idx, want_diff, recomp_name=recomp_name,
                    strict=strict, use_equivalence=use_equivalence,
                )
            except Exception as exc:
                result = {"name": name, "score": 0.0, "verdict": "ERROR",
                          "orig_ops": 0, "recomp_ops": 0,
                          "error": f"{type(exc).__name__}: {exc}"}
            if recomp_name != name:
                result["recomp_name"] = recomp_name
            results.append(result)
        return {"results": results}


def variant_pairs(names, index):
    def stem(name):
        owner, _, method = name.rpartition(".")
        if method == "__constructor__":
            # HashLink exposes constructors on the static type; temporary
            # new__vN siblings are normal instance methods.
            return owner.replace("$", "") + ".new"
        return name

    matches = {stem(name): [] for name in names}
    for full_name in index._full:
        match = VARIANT_NAME.fullmatch(full_name)
        if match and match[1] in matches:
            matches[match[1]].append((int(match[2]), full_name))
    for name in names:
        siblings = matches[stem(name)]
        if siblings:
            for _, full_name in sorted(siblings):
                yield name, full_name
        else:
            yield name, None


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
    ap.add_argument("--max-gb", type=float, default=40.0,
                    help="address-space ceiling in GB (0 disables); a runaway request then fails with "
                         "MemoryError instead of exhausting the machine")
    a = ap.parse_args()
    if a.max_gb > 0:
        limit = int(a.max_gb * 1024 ** 3)
        resource.setrlimit(resource.RLIMIT_AS, (limit, limit))
    scorer = Scorer(a.original)
    if a.stdio:
        serve_stdio(scorer)
        return 0
    return serve_socket(scorer, a.socket)


if __name__ == "__main__":
    sys.exit(main())
