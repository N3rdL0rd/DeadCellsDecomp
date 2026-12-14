# WIP Notes

Contributor notes on source layout, library provenance, and decompilation conventions.

## Completion marker

Mark a file as complete with this comment on its first line:

```haxe
// This file has been completely decompiled.
```

`tools/build_site.py` counts files carrying this marker.

## Packages

- `achievements`: Achievements
- `cine`: Cinematics
- `critter`: Basic critters (bat, crow, rat)
- `en`: Entities
- `level`: Level-related code
- `libs`: Helper and process classes, including Motion Twin copies of deepnightLibs code
- `light`: Lighting classes
- `parallax`: Parallax
- `pow`: Powers and affixes
- `pr`: Processes for `libs.Process`
- `tool`: Tools, weapons, and gameplay helpers
- `ui`: Interface classes

## Open-source libraries

Dead Cells uses several open-source Haxe libraries, mostly from the Motion Twin GitHub organization.

### Compile-time layout

The matching build targets Haxe 4.0.5.

- `castle` (`cdb`), `hscript`, and `hlsteam` are linked with `-lib` from patched upstream clones. Their patches are in `patches/castle-haxe405.patch`, `patches/hscript-haxe405.patch`, and `patches/hlsteam-haxe405.patch`. `tools/setup_haxe405_libs.sh` pins the matching commits and applies those patches.
- `h2d`, `h3d`, `hxd`, `hxsl`, `format`, `sdl`, and `hxbit` currently come from decompiled source copies under `deadcells/src/vendor`. The upstream versions of these packages use macros or inlining that cause excessive compiler memory use during HashLink code generation on this codebase. Replacing the vendored copies with patched upstream libraries is planned for later.

`libs`, `spine`, and `tiled` are game-specific or not matched safely to upstream libraries, so their source remains in `deadcells/src/game` where present.

### Reference repositories

- https://github.com/motion-twin/heaps - includes the `dc_v10` branch for Dead Cells v1.0-era h2d/h3d/hxd/hxsl reference, plus branches such as `h3d_mt`, `dx_pad`, and `webgl`
- https://github.com/motion-twin/hxbit
- https://github.com/motion-twin/hscript
- https://github.com/motion-twin/castle - includes the `cdb` module
- https://github.com/motion-twin/format
- https://github.com/motion-twin/hlsteam
- https://github.com/motion-twin/hlchroma - Windows-only chroma bindings
- https://github.com/motion-twin/hldiscord
- https://github.com/motion-twin/deadcells_mods_samples - official modding samples; useful for understanding how `en` and `level` classes are scripted externally
- https://github.com/HaxeFoundation/hashlink/tree/master/libs/directx/dx - DirectX bindings

### Library-specific notes

- `libs.Process`, `libs.Cooldown`, `libs.Delayer`, `libs.RandDeck`, `libs.RandList`, and `libs.RandMap` correspond to deepnightLibs content, but Dead Cells uses the `libs.*` package instead of deepnightLibs' `dn.*` namespace. Keep them under `deadcells/src/game/libs`; use deepnightLibs as a reference for decompiling them.
- `libs/signals/{Signal,Signal1,Signal2,BaseSignal}` do not match `msignal`, `signals`, or deepnightLibs. Treat them as bespoke Motion Twin code.
- `tiled/{TmxGroupLayer,TmxLayerIterator,TmxBaseObject}` do not match the common Haxe Tiled libraries and need manual attention.
- `spine/` has partial identifier overlap with older `hxspine`, but not enough to replace with an external dependency; treat it as decompiled source to verify manually.
