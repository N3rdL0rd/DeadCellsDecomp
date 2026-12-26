# Dead Cells Decompilation Project

A work-in-progress decompilation of v35 (`8b5231c`) of the PC version of Dead Cells back to Haxe source.

## Status

The source tree under `deadcells/src/game` contains decompiled Haxe implementations for the game's classes and builds to HashLink bytecode. Bytecode matching against the original game is ongoing; the [progress page](docs/progress/index.html) tracks matched functions, equivalent functions, partial matches, missing functions, and per-class scores.

## What this project is (and isn't)

This project is:

- An attempt to decompile Dead Cells and its related libraries and modules.
- A resource for modders and speedrunners who want to extend the game's functionality or gain insights into how it works.
- A work-in-progress matching decompilation that can be built into a functioning version of the game.

This project is not:

- A platform for illegal activities. Decompiling is done for educational purposes and we do not endorse or support any form of illegal activities related to game hacking or piracy.
- A finished product. This is a work in progress and there may be incomplete or inaccurate information.
- A modding platform or modloader. This project focuses on decompiling the game, not on creating mods or modding tools. However, we hope that this project will enable modders to create new and exciting mods for the game.

## Structure

- `deadcells/src/game` - Decompiled game source.
- `deadcells/src/vendor` - Decompiled fallback copies of libraries currently compiled directly because their upstream versions trigger compiler memory blowups through macros or inlining.
- `deadcells/build.opengl.hxml` - The build. `Boot` is the entry point and every game and vendor module is included (`-dce no`), so `deadcells/bin/hlboot.dat` is both the runnable client and the image scored against the original.
- `deadcells/build.windows.hxml` - The same build with `-D deadcells_windows` (Razer Chroma, Discord Rich Presence, Windows cooldown key order); writes `deadcells/bin/windows/hlboot.dat`.
- `deadcells/build.directx.hxml` - Experimental DirectX target.
- `tools` - Matching, diff reporting, progress site generation, decompilation automation, and library setup scripts.
- `patches` - Patches applied to pinned upstream libraries for Haxe 4.0.5.
- `docs` - Contributor guides, notes, and generated progress reports.

## Building and matching

The build uses Haxe 4.0.5 and patched copies of `castle`, `hscript`, and `hlsteam`. See the [Getting Started](docs/gettingstarted.md) guide for setup.

```bash
bash tools/setup_haxe405_libs.sh
export HAXELIB_PATH="$PWD/.haxe405-libs/haxelib"
cd deadcells && haxe build.opengl.hxml
```
This writes `deadcells/bin/hlboot.dat`. For the Windows flavour:

```bash
cd deadcells && haxe build.windows.hxml
```

CI uploads `hlboot.dat` (Linux) and `hlboot-windows` (the Windows `hlboot.dat`) as artifacts.

Matching tools:

```bash
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_report.py --game-only --output function-diffs.html
uv run tools/build_site.py
```

`diff_report.py` and `build_site.py` also need `hlbc-score`; see [Getting Started](docs/gettingstarted.md#build-and-score). The original `hlboot.dat` needed for comparisons is not distributed with this repository. See the [matching pipeline](docs/matching_pipeline.md) for scoring details and the CI artifact configuration.

## Future Plans

- Examine mobile and console versions of the game to see if they can be decompiled.
- Replace the decompiled fallback vendored libraries with patched upstream sources once Haxe code generation is stable for them.

## Contributing

See the [Getting Started](docs/gettingstarted.md) guide and the [matching pipeline](docs/matching_pipeline.md) reference. Contributions can be submitted through pull requests or issues on GitHub.

## Legal and Licensing

This project is not licensed under an open-source license, as it is a decompilation of copyrighted software. However, we aim to respect the rights of the original developers at Motion Twin and Evil Empire, and we do not intend to distribute any copyrighted material. We encourage contributors to respect the rights of the original developers and to avoid sharing any copyrighted material. If you have any concerns about the legality of this project, please contact us in the modding channel of the Dead Cells [Discord server](https://discord.gg/deadcells).

## Credits

- Sébastien Bénard's GameBase, which is used as a starting point for the layout of the decompilation.
- Guillaume Anthouard (Gui-Yom)'s hlbc, an earlier tool used in this project.
- [crashlink](https://github.com/N3rdL0rd/crashlink), used for bytecode inspection, decompilation, and behavioural equivalence signatures.
