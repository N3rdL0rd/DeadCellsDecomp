# Getting Started

## Prerequisites

- Dead Cells v35 for PC. For matching, use the original bytecode from the [corresponding platform](platform_differences.md). Linux includes `hlboot.dat` in the game directory. On Windows, extract the OpenGL bytecode from `deadcells_gl.exe` with [alivecells](https://github.com/N3rdL0rd/alivecells).
- Python 3.13 or later and [uv](https://docs.astral.sh/uv/).
- The Neko runtime (`libneko.so.2`), required by Haxe 4.0.5's `haxelib` executable when resolving `-lib` dependencies.
- Git.

## Setup

1. For matching, place the original bytecode at the repository root as `hlboot.dat` (Linux) or `hlboot-windows.dat` (Windows).
2. Install Python dependencies:

   ```bash
   uv sync
   ```

3. Install the compiler and libraries:

   ```bash
   bash tools/setup_haxe405_libs.sh
   export PATH="$PWD/.haxe-4.0.5:$PATH"
   ```

   The script downloads Haxe 4.0.5 into `.haxe-4.0.5` (Linux and macOS) and installs each [library](notes.md#compile-time-layout) at the version the game was built with. On Windows, install Haxe 4.0.5 yourself.

4. Expand the game's `res.pak` into `deadcells/res`. The build generates the data types from its `data.cdb` and the `hxd.Res` accessors from its files:

   ```bash
   python3 tools/setup_res.py
   ```

   This needs PakTool from [alivecells](https://github.com/N3rdL0rd/alivecells) on `PATH`. Pass `--pak` or set `DEADCELLS_DIR` if the game is not in the default Steam library.

For editor support, open the repository root in VS Code with the [Haxe extension](https://marketplace.visualstudio.com/items?itemName=nadako.vshaxe). The workspace settings use the compiler and libraries installed above.

## Build and score

Run the commands for your platform from the repository root. Use the same compiled `hlboot.dat` to run the game and score the build.

### Linux

```bash
(cd deadcells && haxe build.opengl.hxml)
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_opcodes.py --function '$Boot.main'
```

### Windows OpenGL

```bash
(cd deadcells && haxe build.windows.hxml)
uv run tools/diff_opcodes.py --original hlboot-windows.dat --recompiled deadcells/bin/windows/hlboot.dat --function '$Boot.main'
```

### Reports

These commands use the Linux images by default:

- `uv run tools/diff_report.py --game-only --output function-diffs.html` writes a standalone HTML page with opcode diffs for every function that is not byte-identical.
- `uv run tools/build_site.py` writes the [progress page](https://n3rdl0rd.github.io/DeadCellsDecomp/) to `docs/progress/index.html` and appends a snapshot to `docs/progress/history.json`.
- `uv run tools/diff_opcodes.py --function Class.method --explain` shows both the opcode diff and the canonical crashlink equivalence forms.

`diff_opcodes.py` uses crashlink. The HTML reports use `hlbc-score`, the Rust scorer used by CI. To install it, set `HLBC_REV` to the revision in [the build workflow](../.github/workflows/build.yml) and run:

```bash
cargo install --locked --git https://github.com/N3rdL0rd/hlbc --rev "$HLBC_REV" hlbc-equiv --bin hlbc-score
```

### Smoke test

```bash
python3 tools/smoke_test.py
```

This boots every level of a debug build on a virtual display, gives it some input, and reports crashes and exceptions. It needs an installed copy of the game, Xvfb and xdotool. Pass level ids to run only those. `DebugThomas` and `PrisonRoofCorrupt`, which the game never loads, fail to start.

## Working on a function

Choose a function in the diff report: a partial or missing one, or one that is proven equivalent but not yet byte-matching. Edit its source under `deadcells/src/game`, rebuild, and score it again with `--function Class.method`. A match requires identical opcodes or a finding of behavioural equivalence; byte-matching requires identical opcodes. See [how matching works](matching_pipeline.md) and [common bytecode differences](systemic_issues.md). Before committing, run [`tools/check.py`](matching_pipeline.md#toolscheckpy) to confirm nothing else changed.

When the whole file is complete, add the [completion marker](notes.md#completion-marker) to its first line.

## Running the built game

The repository does not include the game's assets or libraries, so you need an installed copy of the game. The script below is for Linux. It downloads [HashLink](https://github.com/HaxeFoundation/hashlink) 1.16, copies the game's native libraries and language data into `deadcells/bin/run`, and builds the game there with debug information:

```bash
bash tools/prepare_run.sh
deadcells/bin/run/run.sh hlboot.dat
```

Set `DEADCELLS_DIR` if the game is not in the default Steam library.

Steam must be running, or the game exits at startup, unless it is [built without Steam](#build-switches). With Steam, it runs as Dead Cells, so achievements and Steam Cloud are live: turn off Steam Cloud for the game and back up your saves first. Saves go to `deadcells/bin/run/save`.

The game needs its own native libraries: current upstream builds of them do not match the signatures the bytecode declares. Only the VM and `libhl` come from upstream.

### Build switches

These defines change what the built game does. None is set by default, and a build for matching must not set any. Add them to a build command, or pass them to the run script:

```bash
bash tools/prepare_run.sh -D deadcells_no_steam -D deadcells_skip_intro
(cd deadcells && haxe build.opengl.hxml -D deadcells_no_steam)
```

| Define | Effect |
| --- | --- |
| `deadcells_no_steam` | Runs without a Steam client. Saves stay local, achievements are recorded in the save, and the overlay, Steam Cloud, Workshop, leaderboard submission and store links are inactive. Installed DLC cannot be detected, so DLC content is unavailable. The `steam.hdll` library is still needed. |
| `deadcells_skip_intro` | Skips the studio logos at startup. |
| `deadcells_no_discord` | Disables Discord Rich Presence (Windows build). |
| `deadcells_no_twitch` | Disables the Twitch integration. |
| `deadcells_no_mods` | Ignores Steam Workshop mods, including translations. |
| `deadcells_no_telemetry` | Sends no error reports or run statistics. |
| `deadcells_no_scores` | Submits no scores to the online leaderboards. |
| `deadcells_debug_console` | Adds the [debug console](#debug-console). Scores and run statistics are not submitted. |
| `deadcells_debug_options` | Reads the [debug options](#debug-options) in the options file. Scores and run statistics are not submitted. |

### Debug console

With `-D deadcells_debug_console`, open the console with Ctrl+Shift+F1 and close it with Escape. Its commands change your save, and with Steam they can unlock achievements. `help` lists them all, including `gold`, `cells`, `goto` and `life`, and these:

| Command | Effect |
| --- | --- |
| `flag [name]` | Toggles a debug overlay or log, such as `area` (hitboxes and attack areas), `elights` (light sources) or `markers`. Without a name, lists them. |
| `hud` | Shows frame rate, draw calls, texture memory, the cell under the mouse and mob counts. |
| `freecam` | Detaches the camera. Pan with I, J, K and L, or the right stick. |
| `level [id]` | Starts a run in a level, including the developers' test levels such as `DebugSeb` and `DebugGwen`. Without an id, lists them. |
| `capture` | Saves the render targets of one frame as PNG files in `capture/`, next to the game. |

### Debug options

With `-D deadcells_debug_options`, the game keeps the `debug` block of `save/dc_options.json`, which it otherwise discards:

```json
"debug": { "level": "PrisonCourtyard", "seed": 1234 }
```

Any `debug` block skips the title screen, unless `gotoTitleScreen` is true, and stops some automatic saves. Back up your save first.

| Key | Effect |
| --- | --- |
| `level`, `seed` | Level and seed of the run. |
| `autoLoad` | Continues the saved run instead of starting one. |
| `resetUser` | Starts from an empty profile instead of loading your save. |
| `gotoTitleScreen` | Shows the title screen as usual. |
| `forceShopType` | Gives every shop this merchant type. |
| `hideCineBars`, `speedDeco` | Hides the cinematic bars; skips part of the level decoration. |

A `debug` block also enables the game's own console commands and, with a gamepad, the free camera. The commands in the table above need `deadcells_debug_console`.

### Debugging in VS Code

Install the [HashLink Debugger](https://marketplace.visualstudio.com/items?itemName=HaxeFoundation.haxe-hl) extension, open the repository root, and run **Dead Cells (debug)**. It runs the script above before each launch. Breakpoints work in the game's source and in the libraries under `.haxe405-libs`.

### CI artifacts

CI publishes two artifacts: `hlboot.dat` (Linux) and `hlboot-windows` (a `hlboot.dat` built with `build.windows.hxml`).
