#!/usr/bin/env python3
"""End-to-end test for tools/score_server.py (stdio mode).

Starts the server as a subprocess, scores a handful of known functions
against deadcells/bin/hlboot.match.dat, and asserts the verdicts/scores match
/tmp/score_one.py run on the same names (both outputs are parsed, so no
verdict is hardcoded). Also covers a missing-function request and a
missing-hl request (the server must report an error and keep serving).

Run: uv run python tools/test_score_server.py
Typical runtime is ~30-45s: the score server pays the hlboot.dat load
once, and /tmp/score_one.py pays a fresh load of both images, so the
two are run concurrently to stay well under a minute.
"""

import json
import re
import subprocess
import sys
import threading
import time
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SERVER = ROOT / "tools" / "score_server.py"
SCORE_ONE = Path("/tmp/score_one.py")
ORIGINAL = ROOT / "hlboot.dat"
RECOMPILED = ROOT / "deadcells" / "bin" / "hlboot.match.dat"

# Small functions covering EXACT and EQUIVALENT (incl. a scored-below-100%
# EQUIVALENT), plus one name that exists in neither image.
NAMES = [
    "$Assets.getItem",
    "Power.getModifiedDuration",
    "Main.loadDailySeed",
    "Power.onEnd",
]
MISSING_NAME = "no.such.Function.__doesNotExist__"

LINE_RE = re.compile(
    r"^(.+): ([0-9.]+)% (EXACT|EQUIVALENT|DIFFERENT) \(([0-9]+) vs ([0-9]+) ops\)$"
)
MISSING_RE = re.compile(r"^(.+): MISSING IN (ORIGINAL|RECOMPILED)$")


def parse_score_one(text):
    out = {}
    for line in text.splitlines():
        line = line.strip()
        m = LINE_RE.match(line)
        if m:
            name, pct, verdict, a, b = m.groups()
            out[name] = {
                "score": float(pct) / 100.0,
                "verdict": verdict,
                "orig_ops": int(a),
                "recomp_ops": int(b),
            }
            continue
        m = MISSING_RE.match(line)
        if m:
            name, where = m.groups()
            out[name] = {"verdict": "MISSING", "missing_in": where.lower()}
    return out


class StdioServer:
    """score_server.py --stdio subprocess with stderr drained on a thread."""

    def __init__(self):
        self.stderr_lines = []
        self.proc = subprocess.Popen(
            [sys.executable, str(SERVER), "--stdio"],
            cwd=str(ROOT),
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            bufsize=1,
        )
        self._drainer = threading.Thread(target=self._drain_stderr, daemon=True)
        self._drainer.start()

    def _drain_stderr(self):
        for line in self.proc.stderr:
            self.stderr_lines.append(line.rstrip())

    def wait_ready(self, timeout=120):
        deadline = time.time() + timeout
        while deadline > time.time():
            if any("serving on stdin/stdout" in ln for ln in self.stderr_lines):
                return
            if self.proc.poll() is not None:
                raise AssertionError(
                    "score server exited early with code %s; stderr: %s"
                    % (self.proc.returncode, "\n".join(self.stderr_lines[-20:]))
                )
            time.sleep(0.2)
        raise AssertionError(
            "score server not ready within %ss; stderr: %s"
            % (timeout, "\n".join(self.stderr_lines[-20:]))
        )

    def request(self, payload):
        self.proc.stdin.write(json.dumps(payload) + "\n")
        self.proc.stdin.flush()
        line = self.proc.stdout.readline()
        if not line:
            raise AssertionError(
                "score server closed stdout without replying; stderr: %s"
                % "\n".join(self.stderr_lines[-20:])
            )
        return json.loads(line)

    def close(self):
        try:
            if self.proc.stdin:
                self.proc.stdin.close()
        except BrokenPipeError:
            pass
        try:
            self.proc.wait(timeout=10)
        except subprocess.TimeoutExpired:
            self.proc.terminate()
            self.proc.wait(timeout=10)


@unittest.skipUnless(
    SCORE_ONE.exists() and ORIGINAL.exists() and RECOMPILED.exists() and SERVER.exists(),
    "needs /tmp/score_one.py, hlboot.dat, deadcells/bin/hlboot.match.dat and tools/score_server.py",
)
class ScoreServerTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.started = time.time()
        cls.server = StdioServer()
        cls.server.wait_ready()
        cls.score_one_proc = subprocess.Popen(
            [sys.executable, str(SCORE_ONE), "--recompiled", str(RECOMPILED)]
            + NAMES
            + [MISSING_NAME],
            cwd=str(ROOT),
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        cls.response = cls.server.request(
            {"hl": str(RECOMPILED), "names": NAMES + [MISSING_NAME]}
        )
        out, err = cls.score_one_proc.communicate(timeout=300)
        if cls.score_one_proc.returncode != 0:
            raise AssertionError(
                "score_one.py failed (%s): %s"
                % (cls.score_one_proc.returncode, err[-2000:])
            )
        cls.expected = parse_score_one(out)
        cls.results = {r["name"]: r for r in cls.response.get("results", [])}

    @classmethod
    def tearDownClass(cls):
        if getattr(cls, "server", None) is not None:
            cls.server.close()
        elapsed = time.time() - getattr(cls, "started", time.time())
        print("score_server test wall time: %.1fs" % elapsed, file=sys.stderr)

    def test_response_shape(self):
        self.assertNotIn("error", self.response)
        self.assertEqual(
            [r["name"] for r in self.response["results"]], NAMES + [MISSING_NAME]
        )

    def test_verdicts_match_score_one(self):
        for name in NAMES:
            with self.subTest(name=name):
                self.assertIn(name, self.expected, "score_one.py gave no line")
                self.assertIn(name, self.results)
                exp = self.expected[name]
                got = self.results[name]
                self.assertEqual(got["verdict"], exp["verdict"])
                self.assertAlmostEqual(got["score"], exp["score"], delta=0.001)
                self.assertEqual(got["orig_ops"], exp["orig_ops"])
                self.assertEqual(got["recomp_ops"], exp["recomp_ops"])

    def test_missing_function(self):
        exp = self.expected[MISSING_NAME]
        got = self.results[MISSING_NAME]
        self.assertEqual(exp["verdict"], "MISSING")
        self.assertEqual(got["verdict"], "MISSING")
        self.assertEqual(got.get("missing_in"), exp["missing_in"])
        self.assertEqual(got["score"], 0.0)

    def test_missing_hl_reports_error_and_keeps_serving(self):
        resp = self.server.request(
            {"hl": "/nonexistent/deadcells/bin/hlboot.match.dat", "names": NAMES[:1]}
        )
        self.assertIn("error", resp)
        self.assertIn("hlboot.match.dat", resp["error"])
        # The failed load must not kill the server: a cached follow-up
        # request still answers with the same verdict as score_one.py.
        resp = self.server.request({"hl": str(RECOMPILED), "names": NAMES[:1]})
        self.assertNotIn("error", resp)
        self.assertEqual(resp["results"][0]["name"], NAMES[0])
        self.assertEqual(
            resp["results"][0]["verdict"], self.expected[NAMES[0]]["verdict"]
        )

    def test_diff_request(self):
        resp = self.server.request(
            {"hl": str(RECOMPILED), "names": ["Power.onEnd"], "diff": True}
        )
        self.assertNotIn("error", resp)
        result = resp["results"][0]
        self.assertIn("diff", result)
        self.assertEqual(result["verdict"], self.expected["Power.onEnd"]["verdict"])


if __name__ == "__main__":
    unittest.main(verbosity=2)