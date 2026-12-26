"""Whole-project comparison through hlbc-equiv, the Rust engine behind the CI reports."""

import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ORIGINAL_HL = ROOT / "hlboot.dat"
RECOMPILED_HL = ROOT / "deadcells" / "bin" / "hlboot.dat"
SRC = ROOT / "deadcells" / "src"


def compare(
    original: str | Path,
    recompiled: str | Path,
    *,
    game_only: bool = True,
    windows: bool = False,
    diff: bool = False,
) -> dict:
    """Per-function results keyed by name, as `diff_opcodes.compare_project` returns them.

    `game_only` keeps the classes and packages under deadcells/src/game (plus
    src/windows with `windows`). `diff` adds `raw_score` and a unified opcode
    `diff` to every function that is not byte-identical.
    """
    binary = os.environ.get("HLBC_SCORE") or shutil.which("hlbc-score")
    if not binary:
        sys.exit(
            "hlbc-score not found: cargo install --git https://github.com/N3rdL0rd/hlbc "
            "--branch ng --locked hlbc-equiv --bin hlbc-score (or set HLBC_SCORE)"
        )
    command = [binary, "--original", str(original), "--recompiled", str(recompiled), "--compare"]
    if game_only:
        for root in ["game"] + (["windows"] if windows else []):
            command += ["--game-src", str(SRC / root)]
    if diff:
        command.append("--diff")
    output = subprocess.run(command, check=True, stdout=subprocess.PIPE).stdout
    return json.loads(output)["results"]
