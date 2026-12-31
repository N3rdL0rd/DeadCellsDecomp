# Dead Cells Decompilation Project

This project reconstructs the Haxe source of Dead Cells v35 for PC. Modders and speedrunners can use the source to study game mechanics. The project does not provide a mod loader.

## Status

The project is a work in progress. The source builds HashLink bytecode images for Linux and Windows (OpenGL), and nearly all of their code is functionally equivalent to the original:

- **Game code (Linux):** every compared function but one is equivalent to the original, either opcode for opcode or by behavioural equivalence.
- **Game code (Windows):** all but a handful of compared functions are equivalent.
- **Libraries:** the game links the upstream libraries at the versions it was built with. A few of their functions do not match the original.

Many equivalent functions are not yet byte-matching, and making them so is ongoing work. The [Linux](https://n3rdl0rd.github.io/DeadCellsDecomp/) and [Windows](https://n3rdl0rd.github.io/DeadCellsDecomp/windows/) progress pages show current counts and per-class scores for game code.

## Structure

- `deadcells/src/game` - Decompiled game source.
- `deadcells/src/support` - Compile-time helpers. The libraries themselves are linked from upstream; see the [library reference](docs/notes.md#open-source-libraries).
- `deadcells/build.opengl.hxml` - Linux OpenGL build.
- `deadcells/build.windows.hxml` - Windows OpenGL build. See [platform differences](docs/platform_differences.md).
- `deadcells/build.directx.hxml` - Experimental DirectX target.
- `tools` - Library setup, running the game, bytecode matching, diff reports, and the progress site.
- `patches` - Patches for the upstream libraries that need them to build with Haxe 4.0.5.
- `docs` - Guides, notes, and the progress history.

## Building and matching

Follow [Getting Started](docs/gettingstarted.md) to install Haxe 4.0.5 and the libraries. It also covers running the game, debugging it in VS Code, and [build switches](docs/gettingstarted.md#build-switches) such as `-D deadcells_no_steam`. From the repository root, choose the build that matches your game:

```bash
(cd deadcells && haxe build.opengl.hxml)   # deadcells/bin/hlboot.dat
(cd deadcells && haxe build.windows.hxml)  # deadcells/bin/windows/hlboot.dat
```

To [compare the build](docs/gettingstarted.md#build-and-score), supply the original `hlboot.dat` for the same platform. The repository does not include the original bytecode, game assets, or runtime libraries.

## Contributing

To work on a function, see the [matching tools](docs/matching_pipeline.md) and [common bytecode differences](docs/systemic_issues.md). Submit pull requests or issues on GitHub.

## Legal and Licensing

This educational project decompiles copyrighted software and has no open-source license. Respect the rights of Motion Twin and Evil Empire. Do not share copyrighted material or use the project for piracy or other illegal activities. For legal concerns, contact us in the modding channel of the Dead Cells [Discord server](https://discord.gg/deadcells).

## Credits

- Sébastien Bénard's GameBase, which is used as a starting point for the layout of the decompilation.
- Guillaume Anthouard (Gui-Yom)'s [hlbc](https://github.com/Gui-Yom/hlbc), whose [fork](https://github.com/N3rdL0rd/hlbc) scores the progress reports.
- [crashlink](https://github.com/N3rdL0rd/crashlink), used for bytecode inspection, decompilation, and behavioural equivalence signatures.
