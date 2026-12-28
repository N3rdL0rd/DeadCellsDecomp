# Getting Started

## Prerequisites

- Dead Cells v35 for PC. For matching, use the original bytecode from the [corresponding platform](platform_differences.md). Linux includes `hlboot.dat` in the game directory. On Windows, extract the OpenGL bytecode from `deadcells_gl.exe` with [alivecells](https://github.com/N3rdL0rd/alivecells).
- Python 3.13 or later and [uv](https://docs.astral.sh/uv/).
- [Haxe 4.0.5](https://haxe.org/download/version/4.0.5/). The build and patched libraries target this compiler version.
- The Neko runtime (`libneko.so.2`), required by Haxe 4.0.5's `haxelib` executable when resolving `-lib` dependencies.
- Git.

## Setup

1. For matching, place the original bytecode at the repository root as `hlboot.dat` (Linux) or `hlboot-windows.dat` (Windows).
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

Run the commands for your platform from the repository root. Use the same compiled `hlboot.dat` to run the game and score the build.

### Linux

```bash
(cd deadcells && haxe build.opengl.hxml)
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_opcodes.py --function Boot.main
```

### Windows OpenGL

```bash
(cd deadcells && haxe build.windows.hxml)
uv run tools/diff_opcodes.py --original hlboot-windows.dat --recompiled deadcells/bin/windows/hlboot.dat --function Boot.main
```

### Reports

These commands use the Linux images by default:

- `uv run tools/diff_report.py --game-only --output function-diffs.html` writes a standalone HTML page with opcode diffs for every function that is not byte-identical.
- `uv run tools/build_site.py` refreshes the [progress page](progress/index.html) and appends a snapshot to `docs/progress/history.json`.
- `uv run tools/diff_opcodes.py --function Class.method --explain` shows both the opcode diff and the canonical crashlink equivalence forms.

`diff_opcodes.py` uses crashlink. The HTML reports use `hlbc-score`, the Rust scorer used by CI. To install it, set `HLBC_REV` to the revision in [the build workflow](../.github/workflows/build.yml) and run:

```bash
cargo install --locked --git https://github.com/N3rdL0rd/hlbc --rev "$HLBC_REV" hlbc-equiv --bin hlbc-score
```

## Working on a function

Choose a partial or missing function in the diff report. Edit its source under `deadcells/src/game`, rebuild, and score it again with `--function Class.method`. A match requires identical opcodes or a finding of behavioural equivalence. See [how matching works](matching_pipeline.md) and [common bytecode differences](systemic_issues.md).

When the whole file is complete, add the [completion marker](notes.md#completion-marker) to its first line.

## Running the built game

Place the compiled `hlboot.dat` alongside the game's `res.pak`, language data, matching HashLink runtime libraries, and `steam.hdll` (or a compatible stub). Launch it with the HashLink VM. The repository does not include the original game files or platform libraries.

CI publishes two artifacts: `hlboot.dat` (Linux) and `hlboot-windows` (a `hlboot.dat` built with `build.windows.hxml`).
