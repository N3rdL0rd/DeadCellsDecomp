# Platform differences (Linux, Windows OpenGL, Windows DirectX)

The Steam depots are the same game revision (`8b5231c`, Steam build `23762174`).
All three bytecode images differ only by compile-time platform features.
Windows depot `588651` ships two executables with the bytecode embedded in the
PE file; crashlink locates the `HLB` header itself, so `deadcells.exe` and
`deadcells_gl.exe` load like a `.dat`.

| Image | Functions | Natives | Notes |
| --- | --- | --- | --- |
| Linux `hlboot.dat` | 37,448 | 503 | `sdl` + OpenGL, Chroma/Discord compiled to empty stubs |
| Windows `deadcells_gl.exe` | 37,499 | 517 | Linux + Razer Chroma + Discord Rich Presence |
| Windows `deadcells.exe` | 37,533 | 477 | Windows OpenGL features, but DirectX driver instead of SDL/GL |

Compare with `tools/compare_platforms.py --a deadcells.exe --b deadcells_gl.exe`.

## Linux vs Windows OpenGL

Linux is a strict subset: 0 Linux functions are missing from the Windows GL
image, 49 functions (28 classes) exist only on Windows, and 25 shared functions
differ.

- **Razer Chroma** (windows only): `chroma.*` (keyboard, mouse, headset,
  keypad, mousepad effect structs), `chroma.effects.ChromaEffectList`,
  `chroma.effects.ChromaBlinkEffect`, `pr.ChromaEffectPlayer`. Hooks are in
  `Main.initChroma`, `Main.onDispose`, `Main.new`, `pr.Level.resume`,
  `en.Hero.damageFeedback`, `en.Hero.addCells`, `ui.hud.LifeBar.updateContent`,
  `en.mob.boss.Queen.applyAttackResult`, `tool.mainSkills.Heal.onEnd`. On Linux
  `initChroma` is an empty body.
- **Discord Rich Presence** (windows only): `ui.HUD.updateRichPresence` calls
  the `discord.update_state` native; Linux has an empty body.
- **Options UI**: `ui.Options.showVideo`, `showGP`, `apply` differ (the video
  menu has an extra platform-specific radio widget).
- **Cooldown key hashes**: `level.lore.*.postUpdate`, `en.deco.HLDAltar.*`,
  `en.$GuacameleeChicken.__constructor__` differ only by an `Int` constant
  (e.g. `849346560` vs `843055104`). The keys are compile-time values that vary
  per build, not platform behaviour.

Code that looks platform-specific but is **identical** on both platforms:
`Main.openUrlInBrowser`, the `Boot` startup/path code, and
`light.LightedLayers` capture paths. Do not add Windows branches for these.

## Windows DirectX vs OpenGL

126 functions (31 classes) exist only in the DirectX image: `h3d.impl.DirectXDriver`,
`hxsl.HlslOut`, `dx.*` (`dx.Window`, `dx.Driver`, `dx.GameController`, `dx.Loop`,
and descriptor structs). 96 GL-only functions (`h3d.impl.GlDriver`,
`hxsl.GlslOut`, `sdl.*`) are absent. A further ~35 shared engine functions differ
in the driver glue (`hxd.Window`, `hxd.Pad`, `h3d.Engine`,
`h3d.impl.MemoryManager`, `h3d.mat.Texture`, `hxd.System`).

## Reproducing

```bash
steamcmd +@sSteamCmdForcePlatformType windows +force_install_dir /tmp/deadcells-win \
  +login <account> +app_update 588650 validate +quit
uv run tools/compare_platforms.py --a /tmp/deadcells-win/deadcells.exe \
  --b /tmp/deadcells-win/deadcells_gl.exe --json /tmp/platform-diff.json
```

## Building and using the Windows flavour

```bash
cd deadcells && haxe build.windows.hxml     # -D deadcells_windows, writes bin/windows/hlboot.dat
```

`-D deadcells_windows` enables the Windows-only code (Razer Chroma, Discord Rich
Presence, and the Windows cooldown key order), with Windows-only classes under
`deadcells/src/windows`. The default build never sees these. The OpenGL build
targets the SDL/OpenGL stack, so it corresponds to `deadcells_gl.exe`, not the
DirectX `deadcells.exe`.

To try it, copy `hlboot.dat` into a Windows game folder; HashLink loads an
`hlboot.dat` next to the executable ahead of any embedded bytecode
(not verified on Windows from this repository).
