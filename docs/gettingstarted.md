# Getting Started

## Prerequisites

- v35 (`50edff4`) of Dead Cells, plus its `hlboot.dat` bytecode. The Windows version requires extraction with [alivecells](https://github.com/N3rdL0rd/alivecells); other PC platforms include the file in the game directory.
- Python 3.13 and [uv](https://docs.astral.sh/uv/).
- [Haxe 4.0.5](https://haxe.org/download/version/4.0.5/). The matching build and patched libraries target this compiler version.
- The Neko runtime (`libneko.so.2`), required by Haxe 4.0.5's `haxelib` executable when resolving `-lib` dependencies.
- Git.

## Setup

1. Place `hlboot.dat` at the repository root.
2. Install Python dependencies:

   ```bash
   uv sync
   ```

3. Install Haxe 4.0.5 and put its `haxe` executable on `PATH`. Set `HAXE_STD_PATH` to the compiler's `std` directory if it is not detected automatically.
4. Clone and patch the required upstream libraries, then point Haxe at them:

   ```bash
   bash tools/setup_haxe405_libs.sh
   export HAXELIB_PATH="$PWD/.haxe405-libs/haxelib"
   ```

   The script pins `castle`, `hscript`, and `hlsteam` to known commits in `.haxe405-libs/libs` and applies the patches in `patches/`.

## Build and score

Build the matching target from the `deadcells` directory:

```bash
cd deadcells
haxe build.match.hxml
cd ..
```

This writes `deadcells/bin/hlboot.match.dat`, a scoring build whose entry point is an empty `_MatchInclude.main` (not runnable). Compare it with the original bytecode:

```bash
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_opcodes.py --function Boot.main
```

Useful follow-up tools:

- `uv run tools/diff_report.py --game-only --output function-diffs.html` writes a standalone HTML page with opcode diffs for every function that is not byte-identical.
- `uv run tools/build_site.py` refreshes the [progress page](progress/index.html) and appends a snapshot to `docs/progress/history.json`.
- `uv run tools/diff_opcodes.py --function Class.method --explain` shows both the opcode diff and the canonical crashlink equivalence forms.

## Working on a function

Find a target in the diff report or with `diff_opcodes.py --function`, edit its source under `deadcells/src/game`, rebuild, and rescore. A function counts as matched when its opcode sequence is identical or when crashlink's behavioural signatures prove both implementations equivalent. The equivalence check abstracts away register allocation, instruction ordering, constant materialisation, dead code, and jump layout, but still rejects differences in calls, stores, allocations, and throwing checks.

Mark a file as complete by placing this on its first line after its implementation is finished:

```haxe
// This file has been completely decompiled.
```

Add or remove top-level packages/classes only when needed, then regenerate the match include and build file:

```bash
uv run tools/gen_match_include.py
```

## Running the built game

Build the runnable target from the `deadcells` directory:

```bash
cd deadcells
haxe build.opengl.hxml
cd ..
```

This writes `deadcells/bin/hlboot.dat` with `Boot` as the entry point. To run it, place it in a directory next to the game's `res.pak`, language data, matching HashLink runtime libraries, and `steam.hdll` (or a compatible stub), and launch it with the HashLink VM. The original game files and platform libraries are not included in this repository.

CI publishes two artifacts: `hlboot.dat` (the runnable OpenGL build) and `hlboot.match.dat` (the matching/scoring build).
