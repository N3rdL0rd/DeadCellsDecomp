#!/usr/bin/env python3
"""Expand the game's res.pak into deadcells/res, which the build reads.

    python3 tools/setup_res.py                       # res.pak from the default Steam library
    python3 tools/setup_res.py --pak path/to/res.pak
    python3 tools/setup_res.py --skeleton res.zip    # pack what a build needs, for CI

Expanding needs PakTool (https://github.com/N3rdL0rd/alivecells), on PATH or
named by the PAKTOOL environment variable.
"""

import argparse
import os
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RES = ROOT / "deadcells" / "res"
GAME = Path(os.environ.get("DEADCELLS_DIR", Path.home() / ".local/share/Steam/steamapps/common/Dead Cells"))


def expand(pak: Path) -> None:
    paktool = os.environ.get("PAKTOOL") or shutil.which("paktool")
    if not paktool:
        sys.exit("error: PakTool not found; see https://github.com/N3rdL0rd/alivecells (or set PAKTOOL)")
    if not pak.is_file():
        sys.exit(f"error: no res.pak at {pak} (pass --pak or set DEADCELLS_DIR)")
    # A file left over from another version would add an accessor to hxd.Res.
    if RES.exists():
        shutil.rmtree(RES)
    subprocess.run([paktool, "expand", str(RES), str(pak)], check=True, stdout=subprocess.DEVNULL)


def skeleton(archive: Path) -> None:
    """data.cdb, and an empty file for every other resource: the build needs their names only."""
    if not (RES / "data.cdb").is_file():
        sys.exit("error: deadcells/res is not set up; run tools/setup_res.py first")
    with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as out:
        for path in sorted(RES.rglob("*")):
            if path.is_file():
                name = path.relative_to(RES).as_posix()
                out.writestr(name, path.read_bytes() if name == "data.cdb" else b"")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--pak", type=Path, default=GAME / "res.pak", help="res.pak to expand")
    parser.add_argument("--skeleton", type=Path, metavar="ZIP", help="pack deadcells/res for CI instead")
    args = parser.parse_args()
    if args.skeleton:
        skeleton(args.skeleton)
    else:
        expand(args.pak)


if __name__ == "__main__":
    main()
