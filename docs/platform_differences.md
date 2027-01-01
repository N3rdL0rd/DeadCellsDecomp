# Platform differences (Linux, Windows OpenGL, Windows DirectX)

Dead Cells v35 ships separate bytecode for Linux and the two Windows renderers.
The Windows executables contain embedded bytecode. For platform comparisons,
crashlink reads either executable directly.

| Image | Functions | Natives | Notes |
| --- | --- | --- | --- |
| Linux `hlboot.dat` | 37,448 | 503 | `sdl` + OpenGL, Chroma/Discord compiled to empty stubs |
| Windows `deadcells_gl.exe` | 37,499 | 517 | Linux + Razer Chroma + Discord Rich Presence |
| Windows `deadcells.exe` | 37,533 | 477 | Windows OpenGL features, but DirectX driver instead of SDL/GL |

To compare the Windows images, pass the paths to both executables:

```bash
uv run tools/compare_platforms.py --a deadcells.exe --b deadcells_gl.exe --json platform-diff.json
```

## Linux vs Windows OpenGL

Linux is a strict subset: 0 Linux functions are missing from the Windows GL
image, 49 functions (28 classes) exist only on Windows, and 25 shared functions
differ.

- **Razer Chroma** (Windows only): `chroma.*` (keyboard, mouse, headset,
  keypad, mousepad effect structs), `chroma.effects.ChromaEffectList`,
  `chroma.effects.ChromaBlinkEffect`, `pr.ChromaEffectPlayer`. Hooks are in
  `Main.initChroma`, `Main.onDispose`, `Main.new`, `pr.Level.resume`,
  `en.Hero.damageFeedback`, `en.Hero.addCells`, `ui.hud.LifeBar.updateContent`,
  `en.mob.boss.Queen.applyAttackResult`, `tool.mainSkills.Heal.onEnd`. On Linux
  `initChroma` is an empty body.
- **Discord Rich Presence** (Windows only): `ui.HUD.updateRichPresence` calls
  the `discord.update_state` native; Linux has an empty body.
- **Opening links**: `Main.openUrlInBrowser` runs `start` on Windows and `xdg-open`
  on Linux.
- **Options UI**: `ui.Options.showVideo`, `showGP`, `apply` differ. The video
  menu has a borderless fullscreen option and the gameplay menu a Chroma toggle.
- **Cooldown keys**: `level.lore.*.postUpdate`, `en.deco.HLDAltar.*`,
  `en.$GuacameleeChicken.__constructor__` differ only by an `Int` constant. A
  cooldown's key is the position of its name in the `@indexes` list of
  `tool.Cooldown`, and the Windows list is in a different order.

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

## Building for Windows OpenGL

```bash
cd deadcells && haxe build.windows.hxml     # -D deadcells_windows, writes bin/windows/hlboot.dat
```

`-D deadcells_windows` enables the Windows-only code (Razer Chroma, Discord Rich
Presence, and the Windows cooldown name order), with Windows-only classes under
`deadcells/src/windows`. The default build never sees these. The OpenGL build
targets the SDL/OpenGL stack, so it corresponds to `deadcells_gl.exe`, not the
DirectX `deadcells.exe`.

See [Getting Started](gettingstarted.md#windows-opengl) to compare the build with the original Windows bytecode.
