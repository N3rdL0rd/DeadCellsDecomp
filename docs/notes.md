# Source layout and conventions for contributors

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

Dead Cells uses several open-source Haxe libraries. The build links them from upstream at the versions the game was built with.

### Compile-time layout

The build targets Haxe 4.0.5. `tools/setup_haxe405_libs.sh` installs the compiler into `.haxe-4.0.5`, clones each library into `.haxe405-libs/libs` and links `.haxelib` to the local repository, so `-lib` resolves without environment variables.

| Library | Source | Version |
| --- | --- | --- |
| `heaps` (`h2d`, `h3d`, `hxd`, `hxsl`) | [motion-twin/heaps](https://github.com/motion-twin/heaps), branch `haxe4.0.2` | `9bb88ba` |
| `hxbit` | [HeapsIO/hxbit](https://github.com/HeapsIO/hxbit) | 1.5.0 (`875ab3c`) |
| `format` | [HaxeFoundation/format](https://github.com/HaxeFoundation/format) | `ee49d81` |
| `hlsdl`, `hlopenal`, `hldx` | [HaxeFoundation/hashlink](https://github.com/HaxeFoundation/hashlink) `libs/` | 1.11 |
| `hscript` | [HaxeFoundation/hscript](https://github.com/HaxeFoundation/hscript) | `bcd421b` |
| `spine-hx` | [jeremyfa/spine-hx](https://github.com/jeremyfa/spine-hx), patched | 3.6.1 (`25c2b73`) |
| `castle` (`cdb`) | [motion-twin/castle](https://github.com/motion-twin/castle), patched | `413858b` |
| `hlsteam` | [motion-twin/hlsteam](https://github.com/motion-twin/hlsteam), patched | `e9b9a8c` |
| `hlchroma` (Windows) | [motion-twin/hlchroma](https://github.com/motion-twin/hlchroma) | `f84c592` |
| `hldiscord` (Windows) | [motion-twin/hldiscord](https://github.com/motion-twin/hldiscord) | `3bbd1f9` |

The game's copy of `spine-hx` differs from the 3.6.1 release in its JSON reader (curve, slot name and skin formats) and a few method bodies; `patches/spine-hx-haxe405.patch` carries those changes.

`libs/GitVersion.hx` in the game source records the `heaps`, `format`, `hxbit`, `castle` and `hlsteam` versions.

`tiled` and the spine Heaps binding (`spine/SpineSprite`, `SpineAnimation`, `HeapsTextureLoader`, `HeapsSkeletonFileHandle`) have no matching public library, so their source is in `deadcells/src/game`.

The CastleDB sheet types are generated at build time from `res/data.cdb` by castle's macro, in `deadcells/src/game/Data.hx`. The rest of the game code is kept in its pre-macro form: `@:s` fields for hxbit, HXSL blocks for shaders, `cm.create({ ... })` for cinematics and `hxd.Res` accessors for resources. `deadcells/src/support/GameSetup.hx` keeps every game class under dead code elimination and grants the access to private library members that inlined library code needs.

## Source conventions

- Where the original inlined a small function, call it: `item.getItemData()` and `item.getKindId()` rather than the expanded lookup.
- Use the generated sheet types (`Data.Item`, `Data.Level_props`, `Data.ItemKind`, `Data.Item_group`). Compare ids and enum columns with their named values, read `row.xId` for the id of a reference column (`row.x` looks the row up), and test flags columns with `has`.
- Local variable names found in the original bytecode's debug information are the developers' own. Keep them, even where they are generic.
- Cooldowns are written by name: `cd.setS("name", seconds, onlyIfLonger)`, `cd.has("name")`. A new name goes at the end of the `@indexes` list of the `Cooldown` class.
- Tweens use `tw.createMs(target, from > to, type, ms)` and `createS`, and cinematics use `cm.create({ ... })`.

### Motion Twin's `libs` package

Dead Cells has its own copy of Motion Twin's `mt` helper library under the `libs.*` package. Many of its classes were later published in [deepnightLibs](https://github.com/deepnight/deepnightLibs) (`dn.*`, MIT licence). Those files are the upstream source with the package renamed and the game's differences applied, and keep upstream formatting and comments. Each one names its upstream file in its header.

| Game files | Upstream |
| --- | --- |
| `Process`, `Cooldown`, `Delayer`, `Rand`, `RandList`, `RandDeck`, `MLib` | deepnightLibs `484944f` and `9aa62b1` (`RandDeck`) |
| `misc/{Bresenham,Cinematic,Color,Lib,Tweenie}` | deepnightLibs `484944f` |
| `data/GetText` | deepnightLibs `d92054b` |
| `heaps/HParticle` (with `Emitter`), `heaps/slib/` | deepnightLibs `484944f` |
| `gx/MathEx` | [motion-twin/WebGamesArchives](https://github.com/motion-twin/WebGamesArchives) `libs-haxe3/mt` (CC BY-NC-SA 4.0) |

To change one of these files, edit the upstream code in place and check the build with `tools/check.py`.

The rest of `libs` has no matching public source: `AsyncHttp`, `GitVersion`, `HttpError`, `RandMap`, `StdUtils`, `VarSecure`, `data/{GetAudio,SoundType}`, `graph`, `signals`, `tilemap`, `misc` helpers not listed above, and the Heaps helpers in `heaps/` not listed above.
