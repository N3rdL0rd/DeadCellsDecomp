#!/usr/bin/env python3
"""Boot every level of a debug build headlessly and report crashes and exceptions.

    python3 tools/smoke_test.py                 # every level
    python3 tools/smoke_test.py PrisonStart Bank
    python3 tools/smoke_test.py --seconds 40 --seed 7

Each level starts through the debug options, then gets some movement, jumps and
attacks. Needs an installed copy of the game (DEADCELLS_DIR), Xvfb and xdotool.
Output and a final screenshot per level are left in deadcells/bin/smoke/results.
"""

import argparse
import concurrent.futures
import json
import os
import queue
import shutil
import signal
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SMOKE = ROOT / "deadcells" / "bin" / "smoke"
BASE = SMOKE / "base"
DEFINES = ["deadcells_debug_options", "deadcells_no_steam", "deadcells_skip_intro"]
# A fresh profile has no run to load; the game reports that and carries on.
EXPECTED = ("Could not read save file", "user_0.dat")
ERRORS = ("Uncaught exception", "Access violation", "FATAL", "Null access", "Called from ", "SIGNAL")


def levels() -> list[str]:
    data = json.loads((ROOT / "deadcells" / "res" / "data.cdb").read_text(encoding="utf-8"))
    sheet = next(s for s in data["sheets"] if s["name"] == "level")
    return [line["id"] for line in sheet["lines"]]


def errors_in(output: str) -> list[str]:
    """Each error with its stack trace, without the expected ones."""
    blocks: list[list[str]] = []
    for line in filter(str.strip, output.splitlines()):
        if line.startswith("Called from ") and blocks:
            blocks[-1].append(line)
        else:
            blocks.append([line])
    found = []
    for block in blocks:
        if any(text in block[0] for text in EXPECTED):
            continue
        if len(block) > 1 or any(text in block[0] for text in ERRORS):
            found.append("\n".join(block))
    return found


def play(env: dict, seconds: float) -> None:
    def xdo(*args: str) -> None:
        subprocess.run(["xdotool", *args], env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    windows = subprocess.run(["xdotool", "search", "--name", "."], env=env, capture_output=True, text=True).stdout.split()
    if windows:
        xdo("windowfocus", windows[-1])
    xdo("mousemove", "800", "360")
    end = time.monotonic() + seconds
    turn = 0
    while time.monotonic() < end:
        direction = "Right" if turn % 6 < 4 else "Left"
        xdo("keydown", direction)
        for action in (("key", "space"), ("click", "1"), ("key", "r"), ("click", "3")):
            time.sleep(0.4)
            xdo(*action)
        xdo("keyup", direction)
        turn += 1


def run_level(level: str, slots: queue.Queue, args: argparse.Namespace) -> tuple[str, list[str]]:
    slot = slots.get()
    try:
        work = SMOKE / f"worker{slot}"
        shutil.rmtree(work, ignore_errors=True)
        work.mkdir(parents=True)
        for item in BASE.iterdir():
            (work / item.name).symlink_to(item.resolve())
        (work / "save").mkdir()
        (work / "home").mkdir()
        options = {"debug": {"level": level, "seed": args.seed}}
        (work / "save" / "dc_options.json").write_text(json.dumps(options))

        # Silent: the game plays through OpenAL, which SDL's audio setting does not reach.
        env = dict(os.environ, DISPLAY=f":{200 + slot}", HOME=str(work / "home"), LD_LIBRARY_PATH=".", SDL_AUDIODRIVER="dummy", ALSOFT_DRIVERS="null")
        log = SMOKE / "results" / f"{level}.log"
        with log.open("w") as out:
            game = subprocess.Popen(["./hl", "hlboot.dat"], cwd=work, env=env, stdout=out, stderr=subprocess.STDOUT)
            time.sleep(args.boot)
            if game.poll() is None:
                play(env, args.seconds)
            subprocess.run(["import", "-window", "root", str(log.with_suffix(".png"))], env=env, stderr=subprocess.DEVNULL)
            exited = game.poll()
            game.kill()
            game.wait()
        found = errors_in(log.read_text(errors="replace"))
        if exited is not None:
            found.insert(0, f"the game exited with status {exited}")
        return level, found
    finally:
        slots.put(slot)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("levels", nargs="*", help="level ids (default: all)")
    parser.add_argument("--jobs", type=int, default=6, help="levels run at once")
    parser.add_argument("--boot", type=float, default=12, help="seconds allowed for loading")
    parser.add_argument("--seconds", type=float, default=20, help="seconds of play")
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--no-build", action="store_true", help="reuse the last build")
    args = parser.parse_args()

    if not args.no_build:
        flags = [part for define in DEFINES for part in ("-D", define)]
        subprocess.run(["bash", str(ROOT / "tools" / "prepare_run.sh"), *flags], env=dict(os.environ, DEADCELLS_RUN=str(BASE)), check=True)
    (SMOKE / "results").mkdir(parents=True, exist_ok=True)

    displays = []
    slots: queue.Queue = queue.Queue()
    for slot in range(args.jobs):
        displays.append(subprocess.Popen(["Xvfb", f":{200 + slot}", "-screen", "0", "1280x720x24", "-nolisten", "tcp"], stderr=subprocess.DEVNULL, start_new_session=True))
        slots.put(slot)
    time.sleep(1)

    failed = {}
    wanted = args.levels or levels()
    try:
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            runs = [pool.submit(run_level, level, slots, args) for level in wanted]
            for done, run in enumerate(concurrent.futures.as_completed(runs), 1):
                level, found = run.result()
                if found:
                    failed[level] = found
                print(f"[{done}/{len(wanted)}] {level}: {'FAILED' if found else 'ok'}", flush=True)
    finally:
        for display in displays:
            display.send_signal(signal.SIGTERM)

    for level, found in sorted(failed.items()):
        print(f"\n== {level}\n" + "\n".join(found[:3]))
    print(f"\n{len(wanted) - len(failed)} of {len(wanted)} levels ran without errors")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
