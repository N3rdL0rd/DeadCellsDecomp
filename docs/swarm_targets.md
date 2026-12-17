# Swarm targets: Linux bytecode

Contributor work plan. Treat a shared declaration as one edit owned by one agent; other agents use the affected functions as probes, not as places to duplicate that edit.

## Cohort and method

- Assignment cohort: 5,003 partial functions (wave 12), 2,268,392 original and 2,184,697 recompiled instructions. Raw current-image scores identify 379 small far-off functions (≤60 original instructions, score <0.8) and 2,632 below 0.2. Median original size below 0.2: 393 instructions.
- The wave file contains 5,003 partials; 5,003 overlap with the 5,003-name comparison baseline. The lists use the wave cohort.
- Raw opcode totals and ratios come from the two Linux images. Separately, each function gets a signed multiset subtraction after masking register IDs, jumps and literal values; operand kinds, call arity and resolved callee, field and type names are preserved. The shape index drops the symbol names, while the name index retains them. The original instruction sequence remains available for checking local packets. 449 cohort members have an empty normalized subtraction; that does not prove matching instruction order, field slots, literal values or behavior.
- Candidate yield is a planning range, not a score result. “Near” requires a small residual multiset (≤12 changed lines); the secondary pool allows up to 28 and at most 23% of the function pair. Counts are unique within rows but overlap across rows. A mention in a long changed block is not proof of a common root. Estimated flips across the 25 rows after de-duplicating candidate pools: **95–314**; do not sum row ranges. A flip means exact opcode match or strict proven equivalent. The slope and sprite rows use separate, low-confidence estimates for their repeated large packets. No source changes are implied by raw score alone.
- The census contains 3,087 distinct masked signatures and 3,159 signatures retaining symbol names, including the empty signature. This is why near-identical residual shapes and direct signature deltas are more useful than grouping every function by its most frequent field.
- Of the 379 small far-off bodies, 100 have no normalized multiset difference. Start those with paired bound registers, field slots, literal values and actual branch destinations instead of looking for a new type declaration. An empty subtraction is a triage bucket, not a cascade root.

## Ten shared declaration roots

These counts measure direct references to an ABI, type, or layout delta, not just symbol frequency. Fix the declaration before chasing register fallout in the callers. The `Flow` and Spine entries are layout risks rather than high-yield repairs.

| Root | Affected partials | Estimated strict flips |
|---|---:|---:|
| Text constructor customScale ABI | 44 | 7–19 |
| Flow reflow hooks swap bytecode slots | 43 | 0–5 |
| Biome display constructor parallax arrays | 27 | 8–16 |
| Spine TrackEntry listener interface shape | 19 | 0–3 |
| BaseBow.shoot projectile array | 12 | 0–2 |
| Level.addAreaAffectS affix array | 11 | 0–2 |
| TeleJump.listAlikes return type | 10 | 3–6 |
| VoronoiExt.genPoints return type | 8 | 0–2 |
| MapBuilder collision cell array | 7 | 1–3 |
| WorldMap nested display arrays | 7 | 0–1 |

The raw rankings also put generic helpers such as `ArrayBase.length`, `Entity._level`, and `hxd.res.Loader.loadCache` near the top. A pervasive symbol is not itself a root: `loadCache` already has a typed generic declaration, and slot-only differences need not affect the strict score.

## Ranked clusters

| # | Cluster | Affected | Small far-off | Near | Estimated flips | Owner |
|---:|---|---:|---:|---:|---:|---|
| 1 | Expanded ground/slope predicate | 212 | 0 | 0 | 4–20 (2%–9%) | core `Entity`; `en/`, `tool/mainSkills/` callers |
| 2 | Temporary/join register copies | 173 | 22 | 165 | 19–62 (11%–36%) | caller modules; `tool/bossRush/` probe |
| 3 | Typed indexing widened to ArrayDyn | 156 | 17 | 23 | 5–25 (3%–16%) | `Data` schema consumers; `ui/sel/`, `tool/`, `en/` |
| 4 | Typed length widened to ArrayDyn | 144 | 16 | 33 | 7–28 (5%–19%) | `pr/Level` entity lookup; `en/`, `ui/`, `tool/` callers |
| 5 | Checked casts replacing typed generic reads | 144 | 9 | 24 | 0–4 (0%–3%) | `libs/heaps/` probe; producer packages elsewhere |
| 6 | Optional float defaults materialized | 136 | 5 | 34 | 4–15 (3%–11%) | `Fx` and each called API; caller pass `en/`, `cine/`, `ui/` |
| 7 | Receiver-field lowering after expanded assignment | 96 | 3 | 29 | 3–12 (3%–12%) | `en/` caller modules; `Entity` receiver idioms |
| 8 | One inverted conditional branch | 93 | 2 | 93 | 11–34 (12%–37%) | caller modules, mainly `en/` and `tool/weap/` |
| 9 | Nullable closure adapters | 44 | 24 | 44 | 9–25 (20%–57%) | caller modules; `libs/misc/Tweenie` is a probe boundary |
| 10 | Text constructor customScale ABI | 44 | 5 | 19 | 7–19 (16%–43%) | `ui/Text.hx` |
| 11 | Flow reflow hooks swap bytecode slots | 43 | 1 | 23 | 0–5 (0%–12%) | vendor `h2d/Flow.hx` |
| 12 | Redundant virtual-shape conversion | 40 | 4 | 40 | 4–15 (10%–38%) | `Data` typedef consumers; core `User.hx` probe |
| 13 | SpriteLib guard folded out of HSprite setup | 35 | 0 | 0 | 10–24 (29%–69%) | `libs/heaps/slib/HSprite`; `en/` sprite setup callers |
| 14 | Biome display constructor parallax arrays | 27 | 1 | 20 | 8–16 (30%–59%) | `level/BiomeDisp`, `level/DynamicBiomeDisp`, `level/disp/` |
| 15 | Hero.bump virtual dispatch became direct | 24 | 0 | 24 | 5–14 (21%–58%) | `en/Hero` and `Entity` dispatch; `tool/weap/` callers |
| 16 | Spine TrackEntry listener interface shape | 19 | 0 | 0 | 0–3 (0%–16%) | `spine/AnimationState` and `AnimationStateListener` |
| 17 | BaseBow.shoot projectile array | 12 | 0 | 2 | 0–2 (0%–17%) | `tool/weap/` and `tool/hero/weap/` |
| 18 | Level.addAreaAffectS affix array | 11 | 0 | 2 | 0–2 (0%–18%) | `pr/Level`; `tool/LevelAreaAffect` and weapon probes |
| 19 | TeleJump.listAlikes return type | 10 | 1 | 8 | 3–6 (30%–60%) | `tool/skill/mobSkill/`; `en/mob/` callback producers |
| 20 | Standard type check lowering | 10 | 1 | 0 | 0–0 (0%–0%) | caller modules; HashLink standard library/compiler boundary |
| 21 | VoronoiExt.genPoints return type | 8 | 0 | 1 | 0–2 (0%–25%) | `tool/VoronoiExt`; `level/` consumers |
| 22 | Synthetic enum environment versus lambda capture | 8 | 0 | 3 | 0–1 (0%–12%) | `ui/sel/` and caller modules |
| 23 | MapBuilder collision cell array | 7 | 0 | 3 | 1–3 (14%–43%) | `level/gen/` and `level/gen/mapbuilder/` |
| 24 | WorldMap nested display arrays | 7 | 0 | 1 | 0–1 (0%–14%) | `ui/WorldMap.hx` |
| 25 | Entity.getShortestAffect record array | 4 | 0 | 2 | 0–2 (0%–50%) | core `Entity.hx` |

## Evidence and source changes

### 1. Expanded ground/slope predicate

**Members:** `en.mob.boss.GardenerBoss.onDie`, `en.inter.ItemDrop.spawnFx`, `tool.mainSkills.DiveAttack.onOwnerTouch`, `en.TombstoneEntity.postUpdate`.

**Cause and change (core `Entity`; `en/`, `tool/mainSkills/` callers):** The recurring `ignoreSlopes` + `LevelMap.collisions` expansion is observable across callers, with a duplicated fallback in `ItemDrop.spawnFx`. Refactor one flattened site into the original short-circuit decision: branch on contact and `dy == 0` first, then share one `!ignoreSlopes && abs(dy) < 0.1` slope-cell path. Extract or restore a common inline entity predicate only after two probes agree on collision mask, bounds, receiver evaluation and branch structure. Do not remove collision checks.

**Source:** `deadcells/src/game/Entity.hx`, `deadcells/src/game/en/inter/ItemDrop.hx`.

**Opcode excerpt — `en.mob.boss.GardenerBoss.onDie` (8.6% raw overlap):**

```text
original:
  Float r20:F64 0.0
  JEq r15:F64 r20:F64 47
  GetThis r2:Bool Entity.ignoreSlopes:Bool[113]
recompiled:
  Float r23:F64 0.0
  JNotEq r22:F64 r23:F64 2
  Bool r24:Bool True
  JAlways 48
  GetThis r24:Bool Entity.ignoreSlopes:Bool[113]
```

### 2. Temporary/join register copies

**Members:** `tool.bossRush.BossRushMode.getItemLevel`, `tool.$DebugInventoryGen.getEstimatedScrollUps`, `tool.DecisionHelper.initDecisionElements`, `tool.skill.Skill.useAnimsFromMob`.

**Cause and change (caller modules; `tool/bossRush/` probe):** The normalized delta is only additional `Mov`. In `getItemLevel`, combine the nested assignments to the stage temporary into a single value-producing conditional (keep integer type and the same min/max comparison order). Do not remove all copies mechanically: a register move can carry a different value at a CFG join.

**Source:** `deadcells/src/game/tool/bossRush/BossRushMode.hx`.

**Opcode excerpt — `tool.bossRush.BossRushMode.getItemLevel` (49.0% raw overlap):**

```text
original:
  Int r5:I32 0
  JAlways 4
  JSGte r2:I32 r1:I32 2
recompiled:
  Int r5:I32 0
  Mov r4:I32 r5:I32
  JAlways 4
  JSGte r2:I32 r1:I32 2
```

### 3. Typed indexing widened to ArrayDyn

**Members:** `ui.sel.BossSelector.addEntryAt`, `tool.weap.$NotFlyingSword.__constructor__`, `ui.sel.$BossRushStatueSelector.__constructor__`, `en.inter.CollectorDoorSign.init`.

**Cause and change (`Data` schema consumers; `ui/sel/`, `tool/`, `en/`):** The original `bosses` slot carries an object-array row and the indexed element is cast to the concrete row virtual shape; the local `BossSelector` record gives `bosses` `Array<Dynamic>`. Use the existing typed CastleDB Boss Rush row array, or a shared structural alias of the same row, at the producer and at the consumer. Repeat only when the indexed path identifies an independently typed producer.

**Source:** `deadcells/src/game/ui/sel/BossSelector.hx`.

**Opcode excerpt — `ui.sel.BossSelector.addEntryAt` (75.6% raw overlap):**

```text
original:
  Field r9:hl.types.ArrayObj … {virtual}.bosses:hl.types.ArrayObj[1]
  Field r14:Array r9:hl.types.ArrayObj hl.types.ArrayObj.array:Array[1]
  GetArray r13:Dyn r14:Array r10:I32
  ToVirtual r20:Virtual[boss, level, props] r13:Dyn
recompiled:
  Field r6:hl.types.ArrayDyn … {virtual}.bosses:hl.types.ArrayDyn[1]
  CallMethod r13:Dyn hl.types.ArrayDyn.getDyn[0] (r6:hl.types.ArrayDyn,r10:I32)
```

### 4. Typed length widened to ArrayDyn

**Members:** `en.mob.boss.Collector.canSwitchPhase`, `ui.sel.BossSelector.initEntries`, `tool.hero.activeSkills.BeheadedActiveSkillsManager.hasAnySpeedBuff`, `ui.sel.SkinSelector.isEntryIncompatible`.

**Cause and change (`pr/Level` entity lookup; `en/`, `ui/`, `tool/` callers):** Read the concrete producer before changing `.length`. In the probe, `pr.Level.inlineL41(this._level.entitiesByClass, 17578)` is explicitly cast to `Array<Dynamic>`; keep the entity-array element type at that boundary. Other occurrences are candidates for the same repair pattern, not all callers of that lookup.

**Source:** `deadcells/src/game/en/mob/boss/Collector.hx`, `deadcells/src/game/pr/Level.hx`.

**Opcode excerpt — `en.mob.boss.Collector.canSwitchPhase` (22.5% raw overlap):**

```text
original:
  NullCheck r5:hl.types.ArrayObj
  Field r1:I32 r5:hl.types.ArrayObj hl.types.ArrayBase.length:I32[0]
  Int r6:I32 0
  JSGte r6:I32 r1:I32 2
recompiled:
  NullCheck r5:hl.types.ArrayDyn
  Call1 r1:I32 hl.types.ArrayDyn.get_length r5:hl.types.ArrayDyn
  Int r7:I32 0
  JSGte r7:I32 r1:I32 2
```

### 5. Checked casts replacing typed generic reads

**Members:** `libs.heaps.MultiTileObject_h2d_TileGroup.getObjectFromTile`, `libs.heaps.MultiTileObject_libs_heaps_slib_HSpriteBatch.getObjectFromTile`, `libs.heaps.slib.assets.$Atlas.load`, `tool.weap.$NotFlyingSword.__constructor__`.

**Cause and change (`libs/heaps/` probe; producer packages elsewhere):** `MultiTileObject` widens the map interface to `IMap<Dynamic, Dynamic>` before `get`; make the key `Int` and return type the concrete stored value (`h2d.TileGroup` or `HSpriteBatch`). For other sites trace the cast input to the typed generic producer first. Existing generic `getMainSkill` and `loadCache` declarations are not a new shared fix. A checked cast can throw; do not make arbitrary dynamic casts unchecked.

**Source:** `deadcells/src/game/libs/heaps/MultiTileObject.hx`.

**Opcode excerpt — `libs.heaps.MultiTileObject_h2d_TileGroup.getObjectFromTile` (33.7% raw overlap):**

```text
original:
  CallMethod r10:Dyn {virtual}.get[5] (r7:Virtual[toString, set, remove, keys, iterator, get, exists],r9:Null<I32>)
  UnsafeCast r11:h2d.TileGroup r10:Dyn
recompiled:
  CallMethod r9:Dyn {virtual}.get[5] (r10:Virtual[toString, set, remove, keys, iterator, get, exists],r9:Dyn)
  SafeCast r15:h2d.TileGroup r9:Dyn
```

### 6. Optional float defaults materialized

**Members:** `en.bu.LaserGlaiveBullet.onTouchValidTarget`, `tool.weap.Katana.playHitFx`, `ui.ForgeUnderground.setItemDesc`, `cine.HomunculusFountainExit.startSfxLoop`.

**Cause and change (`Fx` and each called API; caller pass `en/`, `cine/`, `ui/`):** This is an argument-packet family, not one default declaration. `Fx.playWeaponFx` already takes `speed:Float = 1.0`; the probe explicitly supplies `1.0`. Pass `null` in that argument position to recover omitted/default handling without changing nondefault speeds; group remaining sites by the actual call packet. Do not convert `SpriteLib.getTile` or all numeric defaults to `Null<T>`.

**Source:** `deadcells/src/game/Fx.hx`, `deadcells/src/game/en/bu/LaserGlaiveBullet.hx`.

**Opcode excerpt — `en.bu.LaserGlaiveBullet.onTouchValidTarget` (62.7% raw overlap):**

```text
original:
  GetGlobal r10:String global[String][5451]
  Null r11:Ref<F64>
  Null r12:hl.types.ArrayBytes_Int
  Null r13:Null<I32>
recompiled:
  GetGlobal r10:String global[String][5859]
  Float r11:F64 1.0
  Ref r12:Ref<F64> r11:F64
  Null r13:hl.types.ArrayBytes_Int
```

### 7. Receiver-field lowering after expanded assignment

**Members:** `en.inter.ItemDrop.onTouchWall`, `en.deco.$ShopStall.__constructor__`, `tool.twitch.CustomSocketConnection.update`, `en.mob.Decoy.postUpdate`.

**Cause and change (`en/` caller modules; `Entity` receiver idioms):** The original keeps `r0` as an explicit receiver where the decompilation uses `this` directly. At the probe, reconstruct the direction change as an inline helper or explicit receiver local with property/setter semantics preserved; compare the existing `dx` compound assignments, which already emit `Field`. Do not alter null checks globally.

**Source:** `deadcells/src/game/en/inter/ItemDrop.hx`.

**Opcode excerpt — `en.inter.ItemDrop.onTouchWall` (49.1% raw overlap):**

```text
original:
  SetField r0:en.inter.ItemDrop Entity.dir:I32[47] r3:I32
  Field r6:F64 r0:en.inter.ItemDrop Entity.dx:F64[30]
recompiled:
  SetThis Entity.dir:I32[47] r2:I32
  Field r6:F64 r0:en.inter.ItemDrop Entity.dx:F64[30]
```

### 8. One inverted conditional branch

**Members:** `en.mob.Bull.onTouch`, `en.Mob.onHorizontalStep`, `tool.weap.AlucardShield.onShieldBlock`, `tool.weap.PerfectHalberd.stopCrit`.

**Cause and change (caller modules, mainly `en/` and `tool/weap/`):** The common shape is precisely one `JTrue` replaced by `JFalse`. At `Bull.onTouch`, restore an explicit early return from the negated opponent test rather than wrapping the remaining path inside the positive condition. Resolve the corresponding target and fallthrough before rewriting a caller; the opcode sign by itself is not a semantic bug.

**Source:** `deadcells/src/game/en/mob/Bull.hx`.

**Opcode excerpt — `en.mob.Bull.onTouch` (57.1% raw overlap):**

```text
original:
  Field r4:Bool r1:Entity Entity._targetable:Bool[109]
  JFalse r4:Bool 2
  Call2 r4:Bool Entity.isOpponent r1:Entity r0:en.mob.Bull
  JTrue r4:Bool 1
recompiled:
  Field r4:Bool r1:Entity Entity._targetable:Bool[109]
  JFalse r4:Bool 35
  Call2 r4:Bool Entity.isOpponent r1:Entity r0:en.mob.Bull
  JFalse r4:Bool 33
```

### 9. Nullable closure adapters

**Members:** `en.inter.exit.RockDoor.open`, `en.inter.DookuBreakableFloor.target`, `en.ltrap.Pulley.onCooldownEnd`, `pr.LogoSplashscreen.displaySecondLogo`.

**Cause and change (caller modules; `libs/misc/Tweenie` is a probe boundary):** One or two extra nullable adapters often come from a lambda inferred with a concrete return where the callee consumes `Dynamic` or `Void`. At `RockDoor.open`, give the tween getter/setter their expected `Void->Dynamic` / `Dynamic->Void` signatures at the literal and use an explicit `:Void` block for the setter. Keep nullable adaptation only when the source can actually supply null.

**Source:** `deadcells/src/game/en/inter/exit/RockDoor.hx`, `deadcells/src/game/libs/misc/Tweenie.hx`.

**Opcode excerpt — `en.inter.exit.RockDoor.open` (60.0% raw overlap):**

```text
original:
  InstanceClosure r10:(F64)->Void <none> r9:(Dyn)->Void
  Null r11:Null<F64>
  GetThis r4:F64 en.inter.exit.RockDoor.lockFactor:F64[139]
recompiled:
  InstanceClosure r10:(Dyn)->Void <none> r9:(Dyn)->F64
  JNotNull r10:(Dyn)->Void 2
  Null r11:(F64)->Void
  JAlways 1
```

### 10. Text constructor customScale ABI

**Members:** `tool.TwitchVote.renderDesc`, `cine.Section.addTitle`, `Critter.setLabel`, `cine.Section.addName`.

**Cause and change (`ui/Text.hx`):** The fifth ABI operand including receiver is `Ref<F64>` in the original and `Null<F64>` here. Remove the optional `?` marker from `?customScale:Float = 1.0`, preserving the `1.0` default, and remove caller-side explicit `1.0` only at sites where the original passes null. Register renumbering can hide this one-packet drift. Check constructor and caller together.

**Source:** `deadcells/src/game/ui/Text.hx`.

**Opcode excerpt — `tool.TwitchVote.renderDesc` (75.5% raw overlap):**

```text
original:
  Null r7:Ref<F64>
  CallN r1:Void ui.$Text.__constructor__ (r4:ui.Text,r2:h2d.Flow,r5:Null<Bool>,r6:Null<Bool>,r7:Ref<F64>,r8:ui.ImageVerticalAlign,r9:Virtual[chars, font])
recompiled:
  Float r7:F64 1.0
  ToDyn r8:Null<F64> r7:F64
  CallN r1:Void ui.$Text.__constructor__ (r4:ui.Text,r2:h2d.Flow,r5:Null<Bool>,r6:Null<Bool>,r8:Null<F64>,r9:ui.ImageVerticalAlign,r10:Virtual[chars, font])
```

### 11. Flow reflow hooks swap bytecode slots

**Members:** `ui.CustomGame.createItemWidget`, `ui.sel.GridSelector.addEntryAt`, `pr.TitleScreen.setControlLabel`, `ui.OptionsBase.addSimpleWidget`.

**Cause and change (vendor `h2d/Flow.hx`):** `onBeforeReflow` moves 57→58 and `onAfterReflow` moves 58→57. Place `onBeforeReflow` first in `Flow.hx` to restore ABI layout. Strict equivalence resolves field names; do this only alongside a residual check, since swapping entries cannot explain unrelated callback body diffs and can yield few strict matches.

**Source:** `deadcells/src/vendor/h2d/Flow.hx`.

**Opcode excerpt — `ui.CustomGame.createItemWidget` (61.3% raw overlap):**

```text
original:
  InstanceClosure r22:()->Void <none> r23:__ClosureCtx_23870
  SetField r4:ui.CGWidget h2d.Flow.onBeforeReflow:()->Void[57] r22:()->Void
recompiled:
  InstanceClosure r22:()->Void <none> r23:__ClosureCtx_26352
  SetField r4:ui.CGWidget h2d.Flow.onBeforeReflow:()->Void[58] r22:()->Void
```

### 12. Redundant virtual-shape conversion

**Members:** `User.countUnlockedSkin`, `en.Hero.getGlowColorsData`, `en.Hero.hasAPurpleSkin`, `level.disp.QueenArena.onAddParallax`.

**Cause and change (`Data` typedef consumers; core `User.hx` probe):** The extra `ToVirtual` can come from two independently reconstructed anonymous structure types that print the same field names. Pass the existing item value through the exact CastleDB item abstract or one shared typedef instead of converting between duplicate local shapes. In the probe inspect `Data.Skin.item` into `ItemTools.hasTag`; matching field-name printouts alone do not show optionality or actual field types.

**Source:** `deadcells/src/game/User.hx`, `deadcells/src/game/Data.hx`.

**Opcode excerpt — `User.countUnlockedSkin` (76.5% raw overlap):**

```text
original:
  Call1 r14:Virtual[ambiantDesc, …, tier2] _Data.$Skin_Impl_.get_item r11:Virtual[colorMap, …, scarfs]
  Call2 r13:Bool $ItemTools.hasTag r14:Virtual[ambiantDesc, …, tier2] r15:String
recompiled:
  Call1 r14:Virtual[ambiantDesc, …, tier2] _Data.$Skin_Impl_.get_item r11:Virtual[colorMap, …, scarfs]
  ToVirtual r15:Virtual[ambiantDesc, …, tier2] r14:Virtual[ambiantDesc, …, tier2]
  Call2 r13:Bool $ItemTools.hasTag r15:Virtual[ambiantDesc, …, tier2] r16:String
```

### 13. SpriteLib guard folded out of HSprite setup

**Members:** `en.bu.Orb.initGfx`, `en.ltrap.RotatingBall.setBloodSprite`, `en.gr.ClusterBombSub.initGfx`, `en.gr.EnemyGrenadeHardy.initGfx`.

**Cause and change (`libs/heaps/slib/HSprite`; `en/` sprite setup callers):** The same net loss of 57 instructions appears in the exact signed-multiset class. `Orb.initGfx` and `RotatingBall.setBloodSprite` have a flattened `if (null != null)` around backing-texture validation and library assignment. Reconstruct the inlined set call or use a typed `var nextLib:SpriteLib = null` consistently inside the branch; do not introduce a non-null library or bypass the validation.

**Source:** `deadcells/src/game/libs/heaps/slib/HSprite.hx`, `deadcells/src/game/en/bu/Orb.hx`, `deadcells/src/game/en/ltrap/RotatingBall.hx`.

**Opcode excerpt — `en.bu.Orb.initGfx` (5.5% raw overlap):**

```text
original:
  Field r7:I32 r6:hl.types.ArrayObj hl.types.ArrayBase.length:I32[0]
  Int r8:I32 0
  JNotEq r7:I32 r8:I32 2
  GetGlobal r9:String global[String][1305]
  Throw r9:String
recompiled (guard absent; next setup block):
  NullCheck r6:libs.heaps.slib.SpriteLib
  Field r7:libs.heaps.slib.LibGroup r6:libs.heaps.slib.SpriteLib libs.heaps.slib.SpriteLib.currentGroup:libs.heaps.slib.LibGroup[3]
```

### 14. Biome display constructor parallax arrays

**Members:** `level.$DynamicBiomeDisp.__constructor__`, `level.disp.$Bank.__constructor__`, `level.disp.$DeathArena.__constructor__`, `level.disp.$Swamp.__constructor__`.

**Cause and change (`level/BiomeDisp`, `level/DynamicBiomeDisp`, `level/disp/`):** Both constructors accept `Array<Dynamic>` here but are `ArrayObj` in the original. Use the `LevelDisp.new` parallax row shape in both declarations and in forwarding locals instead of casting an untyped array. Treat other `LevelDisp` tile-array arguments as separate signatures unless the passed element producer is the same.

**Source:** `deadcells/src/game/level/BiomeDisp.hx`, `deadcells/src/game/level/DynamicBiomeDisp.hx`, `deadcells/src/game/level/LevelDisp.hx`.

**Opcode excerpt — `level.$DynamicBiomeDisp.__constructor__` (21.6% raw overlap):**

```text
original:
  CallN r7:Void level.$BiomeDisp.__constructor__ (r0:level.DynamicBiomeDisp,r1:pr.Level,r2:level.LevelMap,r6:hl.types.ArrayObj)
  GetGlobal r12:$Data global[$Data][658]
recompiled:
  CallN r7:Void level.$BiomeDisp.__constructor__ (r0:level.DynamicBiomeDisp,r1:pr.Level,r2:level.LevelMap,r6:hl.types.ArrayDyn)
  GetGlobal r11:$Data global[$Data][723]
```

### 15. Hero.bump virtual dispatch became direct

**Members:** `tool.weap.BackStabber.onExecute`, `tool.weap.dual.TickScythe.onExecute`, `tool.weap.BleedCrit.onExecute`, `tool.weap.LowHealth.onExecute`.

**Cause and change (`en/Hero` and `Entity` dispatch; `tool/weap/` callers):** The original invokes virtual slot 53; the rebuilt `owner2:en.Hero` call resolves directly to `en.Hero.bump`. Retain an `Entity`-typed local at the bump call and compare selected slot and signature. If that change does not reproduce the virtual target, inspect subclass overrides in the original before touching shared method declarations; do not replace virtual dispatch by a direct call.

**Source:** `deadcells/src/game/Entity.hx`, `deadcells/src/game/en/Hero.hx`, `deadcells/src/game/tool/weap/BackStabber.hx`.

**Opcode excerpt — `tool.weap.BackStabber.onExecute` (48.1% raw overlap):**

```text
original:
  ToDyn r20:Null<Bool> r1:Bool
  CallMethod r2:Void en.Hero.bump[53] (r5:en.Hero,r7:F64,r14:F64,r20:Null<Bool>)
recompiled:
  ToDyn r21:Null<Bool> r2:Bool
  Call4 r1:Void en.Hero.bump r5:en.Hero r7:F64 r20:F64 r21:Null<Bool>
```

### 16. Spine TrackEntry listener interface shape

**Members:** `en.mob.boss.DookuBeast.tryToPreventDeath`, `en.mob.boss.MamaTick.goToSide`, `spine.SpineAnimation.advanceTime`, `en.mob.boss.mamaTick.TickWall.hide`.

**Cause and change (`spine/AnimationState` and `AnimationStateListener`):** The original virtual has interface declaration order; the rebuilt anonymous shape is alphabetical. Use the existing named `AnimationStateListener` interface for the field and its producer/call sites, and check `start`, `end`, and `complete` slot resolution before moving other Spine logic. Large affected routines also diverge in switch lowering and closure wrappers.

**Source:** `deadcells/src/game/spine/AnimationState.hx`, `deadcells/src/game/spine/AnimationStateListener.hx`.

**Opcode excerpt — `en.mob.boss.DookuBeast.tryToPreventDeath` (18.1% raw overlap):**

```text
original:
  Field r71:Virtual[start, interrupt, event, end, dispose, complete] r59:spine.TrackEntry spine.TrackEntry.listener:Virtual[start, interrupt, event, end, dispose, complete][3]
recompiled:
  Field r101:Virtual[complete, dispose, end, event, interrupt, start] r90:spine.TrackEntry spine.TrackEntry.listener:Virtual[complete, dispose, end, event, interrupt, start][3]
```

### 17. BaseBow.shoot projectile array

**Members:** `tool.hero.weap.BeheadedWeaponsManager.fireBackpackWeapon`, `tool.weap.BaseBow.onExecute`, `tool.weap.bow.LongBow.shoot`, `tool.weap.bow.MarkBow.shoot`.

**Cause and change (`tool/weap/` and `tool/hero/weap/`):** The consumer already declares `bulletsFired:Array<en.Bullet>`; the base method and bow overrides widen their output parameter. Change `bulletsOut` to `Array<en.Bullet>` throughout the override family, keeping a single owner for all `shoot` declarations, then drop the redundant conversions.

**Source:** `deadcells/src/game/tool/weap/BaseBow.hx`, `deadcells/src/game/tool/hero/weap/BeheadedWeaponsManager.hx`.

**Opcode excerpt — `tool.hero.weap.BeheadedWeaponsManager.fireBackpackWeapon` (19.9% raw overlap):**

```text
original:
  GetThis r1:hl.types.ArrayObj tool.hero.weap.BeheadedWeaponsManager.bulletsFired:hl.types.ArrayObj[11]
  CallMethod r7:Void tool.weap.BaseBow.shoot[51] (r15:tool.weap.BaseBow,r1:hl.types.ArrayObj)
  Int r2:I32 0
recompiled:
  GetThis r2:hl.types.ArrayObj tool.hero.weap.BeheadedWeaponsManager.bulletsFired:hl.types.ArrayObj[11]
  SafeCast r16:hl.types.ArrayDyn r2:hl.types.ArrayObj
  CallMethod r1:Void tool.weap.BaseBow.shoot[51] (r15:tool.weap.BaseBow,r16:hl.types.ArrayDyn)
  Int r3:I32 0
```

### 18. Level.addAreaAffectS affix array

**Members:** `tool.weap.Burner.onExecute`, `tool.weap.OilSword.onExecute`, `en.active.FireTurret.fixedUpdate`, `tool.$LevelAreaAffect.waterPropagation`.

**Cause and change (`pr/Level`; `tool/LevelAreaAffect` and weapon probes):** `tool.InventItem.affixes`, `LevelAreaAffect.init` and `applyAnotherAffect` already use `Array<String>`. Give `addAreaAffectS` the same element type and remove the downstream casts. Preserve null where no affixes apply.

**Source:** `deadcells/src/game/pr/Level.hx`, `deadcells/src/game/tool/LevelAreaAffect.hx`.

**Opcode excerpt — `tool.weap.Burner.onExecute` (15.9% raw overlap):**

```text
original:
  Field r49:hl.types.ArrayObj r25:tool.InventItem tool.InventItem.affixes:hl.types.ArrayObj[4]
  CallN r2:Void pr.Level.addAreaAffectS (r4:pr.Level,r42:I32,r43:I32,r10:F64,r44:I32,r12:F64,r13:F64,r49:hl.types.ArrayObj)
  JAlways -77
recompiled:
  Field r57:hl.types.ArrayObj r28:tool.InventItem tool.InventItem.affixes:hl.types.ArrayObj[4]
  SafeCast r58:hl.types.ArrayDyn r57:hl.types.ArrayObj
  CallN r1:Void pr.Level.addAreaAffectS (r4:pr.Level,r48:I32,r49:I32,r16:F64,r50:I32,r20:F64,r25:F64,r58:hl.types.ArrayDyn)
  JAlways -79
```

### 19. TeleJump.listAlikes return type

**Members:** `tool.skill.mobSkill.$TeleJump.__constructor__`, `en.mob.Mimic.initSkills`, `en.mob.Buer.initSkills`, `en.mob.Blowgunner.initSkills`.

**Cause and change (`tool/skill/mobSkill/`; `en/mob/` callback producers):** Restore the dynamic method return as `Array<Entity>`; several current producers already build `Array<Entity>`, and consumers read entity fields. Give the block-bodied callbacks the same return annotation and preserve `null` versus empty-array behavior per producer. The constructor also initializes the dynamic closure in a different order; address that separately if needed.

**Source:** `deadcells/src/game/tool/skill/mobSkill/TeleJump.hx`.

**Opcode excerpt — `tool.skill.mobSkill.$TeleJump.__constructor__` (76.2% raw overlap):**

```text
original:
  InstanceClosure r6:()->hl.types.ArrayObj tool.skill.mobSkill.TeleJump.listAlikes r0:tool.skill.mobSkill.TeleJump
  SetThis tool.skill.mobSkill.TeleJump.listAlikes:()->hl.types.ArrayObj[81] r6:()->hl.types.ArrayObj
recompiled:
  InstanceClosure r5:()->hl.types.ArrayDyn tool.skill.mobSkill.TeleJump.listAlikes r0:tool.skill.mobSkill.TeleJump
  SetThis tool.skill.mobSkill.TeleJump.listAlikes:()->hl.types.ArrayDyn[81] r5:()->hl.types.ArrayDyn
```

### 20. Standard type check lowering

**Members:** `tool.twitch.CustomSocketConnection.update`, `level.BiomeDisp.initFlasks`, `tool.TwitchIrc.sync`, `en.mob.AmazonTactic.onTouchGround`.

**Cause and change (caller modules; HashLink standard library/compiler boundary):** The actual original packet calls `hl.BaseType.check` with type before value; the rebuilt catch path uses `Std.is`. Try expressing the receiver as a typed `hl.BaseType` for a probe, but reject an added throwing `NullCheck` or changed catch behavior. If compiler intrinsics still differ, classify as a toolchain gap rather than editing each call site indiscriminately.

**Source:** `deadcells/src/game/tool/twitch/CustomSocketConnection.hx`.

**Opcode excerpt — `tool.twitch.CustomSocketConnection.update` (8.2% raw overlap):**

```text
original:
  JAlways 9
  GetGlobal r12:haxe.io.$Error global[haxe.io.$Error][1124]
  Call2 r2:Bool hl.BaseType.check r12:haxe.io.$Error r3:Dyn
recompiled:
  JAlways -37
  EndTrap r1:String
  GetGlobal r15:haxe.io.$Error global[haxe.io.$Error][1193]
  Call2 r6:Bool $Std.is r4:Dyn r15:haxe.io.$Error
```

### 21. VoronoiExt.genPoints return type

**Members:** `level.HoleGenerator.build`, `level.disp.Greenhouse.renderParallax`, `level.BiomeDisp._addWallJunk`, `level.disp.Tumulus.renderParallax`.

**Cause and change (`tool/VoronoiExt`; `level/` consumers):** Return `Array<h2d.col.Point>` directly, matching both the existing `points` local and `h2d.col.Voronoi.compute`. Recheck the callers for now-unnecessary `cast` around the array (keep the current trap behavior).

**Source:** `deadcells/src/game/tool/VoronoiExt.hx`, `deadcells/src/vendor/h2d/col/Voronoi.hx`.

**Opcode excerpt — `level.HoleGenerator.build` (31.0% raw overlap):**

```text
original:
  CallN r18:hl.types.ArrayObj tool.$VoronoiExt.genPoints (r10:libs.Rand,r16:F64,r17:F64,r19:F64,r20:F64,r21:F64,r8:I32,r22:Ref<I32>)
  Trap r23:Dyn 192
  Call3 r24:h2d.col.Diagram h2d.col.Voronoi.compute r11:h2d.col.Voronoi r18:hl.types.ArrayObj r15:h2d.col.Bounds
  Call3 r26:h2d.col.Diagram tool.$VoronoiExt.relax r11:h2d.col.Voronoi r24:h2d.col.Diagram r15:h2d.col.Bounds
  Call3 r26:h2d.col.Diagram tool.$VoronoiExt.relax r11:h2d.col.Voronoi r26:h2d.col.Diagram r15:h2d.col.Bounds
recompiled:
  CallN r18:hl.types.ArrayDyn tool.$VoronoiExt.genPoints (r10:libs.Rand,r16:F64,r17:F64,r19:F64,r20:F64,r21:F64,r8:I32,r22:Ref<I32>)
  Trap r23:Dyn 193
  SafeCast r26:hl.types.ArrayObj r18:hl.types.ArrayDyn
  Call3 r24:h2d.col.Diagram h2d.col.Voronoi.compute r11:h2d.col.Voronoi r26:hl.types.ArrayObj r15:h2d.col.Bounds
  Call3 r27:h2d.col.Diagram tool.$VoronoiExt.relax r11:h2d.col.Voronoi r24:h2d.col.Diagram r15:h2d.col.Bounds
```

### 22. Synthetic enum environment versus lambda capture

**Members:** `ui.sel.GridSelector.moveSelection`, `ui.CustomItemManager.showGroup`, `en.Mob.initGfx`, `tool.$Weapon.__constructor__`.

**Cause and change (`ui/sel/` and caller modules):** Replace the explicit `__ClosureCtx_*` enum constructor and bound helper with a lexical lambda capturing those locals by the same value/reference semantics. For `moveSelection`, also restore the bool default ABI from `Null<Bool>` to the original `Ref<Bool>` in the callback; validate the callback body as well as the allocating caller.

**Source:** `deadcells/src/game/ui/sel/GridSelector.hx`.

**Opcode excerpt — `ui.sel.GridSelector.moveSelection` (80.1% raw overlap):**

```text
original:
  Call2 r16:hl.types.ArrayBytes_Int hl.types.$ArrayBase.allocI32 r10:Bytes r11:I32
  EnumAlloc r18:__ClosureCtx_24660 0
  SetEnumField r18:__ClosureCtx_24660 0 r9:hl.types.ArrayBytes_Int
  SetEnumField r18:__ClosureCtx_24660 1 r7:Bool
  SetEnumField r18:__ClosureCtx_24660 2 r15:hl.types.ArrayBytes_Int
  SetEnumField r18:__ClosureCtx_24660 3 r16:hl.types.ArrayBytes_Int
  SetEnumField r18:__ClosureCtx_24660 4 r0:ui.sel.GridSelector
  InstanceClosure r17:(I32,I32,I32,Ref<Bool>)->I32 <none> r18:__ClosureCtx_24660
recompiled:
  Call2 r16:hl.types.ArrayBytes_Int hl.types.$ArrayBase.allocI32 r10:Bytes r11:I32
  MakeEnum r17:libs.__ClosureCtx_24660 0 (r9:hl.types.ArrayBytes_Int,r7:Bool,r15:hl.types.ArrayBytes_Int,r16:hl.types.ArrayBytes_Int,r0:ui.sel.GridSelector)
  InstanceClosure r19:(I32,I32,I32,Null<Bool>)->I32 <none> r17:libs.__ClosureCtx_24660
  Int r12:I32 0
```

### 23. MapBuilder collision cell array

**Members:** `level.gen.mapbuilder.ShipwreckMapBuilder.fillRoomCollisions`, `level.gen.mapbuilder.StiltVillageMapBuilder.fillRoomCollisions`, `level.gen.mapbuilder.LighthouseMapBuilder.fillRoomCollisions`, `level.gen.mapbuilder.RichterCastleMapBuilder.fillRoomData`.

**Cause and change (`level/gen/` and `level/gen/mapbuilder/`):** The cell array contains booleans (`false` initial fill, `true` occupancy writes), but the API passes `Array<Dynamic>`. Use `Array<Bool>` at allocation and thread it through `fillRoomCollisions` and its overrides; distinguish the `Array<Room>` argument in neighboring methods. Check `fillRoomData` and `removeCollisionOutOfRooms` for the same cell type without broadening other parameters.

**Source:** `deadcells/src/game/level/gen/MapBuilder.hx`, `deadcells/src/game/level/gen/mapbuilder/ShipwreckMapBuilder.hx`.

**Opcode excerpt — `level.gen.mapbuilder.ShipwreckMapBuilder.fillRoomCollisions` (29.2% raw overlap):**

```text
original:
  Call4 r4:Void level.gen.MapBuilder.fillRoomCollisions r0:level.gen.mapbuilder.ShipwreckMapBuilder r1:level.RoomNode r2:level.LevelMap r3:hl.types.ArrayObj
  Int r6:I32 0
  NullCheck r1:level.RoomNode
  Field r7:level.RoomTemplate r1:level.RoomNode level.RoomNode.template:level.RoomTemplate[4]
recompiled:
  Call4 r4:Void level.gen.MapBuilder.fillRoomCollisions r0:level.gen.mapbuilder.ShipwreckMapBuilder r1:level.RoomNode r2:level.LevelMap r3:hl.types.ArrayDyn
  Int r5:I32 0
  NullCheck r1:level.RoomNode
  Field r7:level.RoomTemplate r1:level.RoomNode level.RoomNode.template:level.RoomTemplate[4]
```

### 24. WorldMap nested display arrays

**Members:** `ui.WorldMap.draw`, `ui.WorldMap.drawBankCard`, `ui.WorldMap.getSelectedLevelObject`, `ui.$WorldMap.__constructor__`.

**Cause and change (`ui/WorldMap.hx`):** `objects` is already `Array<h2d.Object<Dynamic>>` and is pushed into `levelObjects`. Use `Array<Array<h2d.Object<Dynamic>>>` for `levelObjects`, and separately confirm `Array<Array<LevelCard>>` for `levels`, then remove dynamic splice/index dispatch. Preserve bounds and null behavior.

**Source:** `deadcells/src/game/ui/WorldMap.hx`.

**Opcode excerpt — `ui.WorldMap.draw` (78.9% raw overlap):**

```text
original:
  Int r13:I32 0
  Field r14:I32 r15:hl.types.ArrayObj hl.types.ArrayBase.length:I32[0]
  Call3 r18:hl.types.ArrayBase hl.types.ArrayObj.splice r15:hl.types.ArrayObj r13:I32 r14:I32
  SafeCast r19:hl.types.ArrayObj r18:hl.types.ArrayBase
  JAlways -18
  GetThis r12:hl.types.ArrayObj ui.WorldMap.levelObjects:hl.types.ArrayObj[10]
recompiled:
  Int r13:I32 0
  ToDyn r18:Dyn r13:I32
  DynGet r19:Dyn r16:Dyn Dynamic.length
  CallClosure r17:Dyn r17:Dyn (r18:Dyn,r19:Dyn)
  JAlways -14
  GetThis r12:hl.types.ArrayDyn ui.WorldMap.levelObjects:hl.types.ArrayDyn[10]
```

### 25. Entity.getShortestAffect record array

**Members:** `tool.weap.NotFlyingSword.hitFromWeapon`, `en.Mob.onTemporaryDeath`, `Entity.applyAttackResult`, `en.pet.FlyingSword.hitCurrentTarget`.

**Cause and change (core `Entity.hx`):** Use the existing `Affect` record alias in `xArray:Array<Affect>` so the parameter matches both `this.affects` and the original `ArrayObj`. Remove the cast at the fallback list expression and keep the nullable parameter and affected-record return shape unchanged.

**Source:** `deadcells/src/game/Entity.hx`.

**Opcode excerpt — `tool.weap.NotFlyingSword.hitFromWeapon` (74.5% raw overlap):**

```text
original:
  ToDyn r17:Null<I32> r9:I32
  Null r10:hl.types.ArrayObj
  Call3 r16:Virtual[a, t, uniqId, val] Entity.getShortestAffect r1:Entity r17:Null<I32> r10:hl.types.ArrayObj
  JNull r16:Virtual[a, t, uniqId, val] 1
  Call2 r4:Void Entity.removeAffects r1:Entity r16:Virtual[a, t, uniqId, val]
recompiled:
  ToDyn r17:Null<I32> r9:I32
  Null r18:hl.types.ArrayDyn
  Call3 r16:Virtual[a, t, uniqId, val] Entity.getShortestAffect r1:Entity r17:Null<I32> r18:hl.types.ArrayDyn
  JNull r16:Virtual[a, t, uniqId, val] 1
  Call2 r4:Void Entity.removeAffects r1:Entity r16:Virtual[a, t, uniqId, val]
```

## Work-list partition

Each list contains one original function name per non-comment line. The twenty lists are disjoint and exhaustive. All functions attributed to a Haxe module stay with that module’s owner; modules are mapped from module/secondary-type names, then bytecode debug paths. Small packages stay together when possible; large packages split only between files. The Biome display constructors, Spine listener interface and implementation, MapBuilder collision overrides, and BaseBow shooting overrides stay in explicit single-owner bundles. Assignment balances a capped body-size effort weight and a separate yield weight (small, high-overlap and named-cluster targets receive more weight). Large single files cannot be split without introducing edit collisions.

Start with shared-root probes and the small far-off section, then named-cluster candidates, high-overlap bodies and structural outliers. When a probe implicates a declaration owned by another list, give that owner the opcode packet and continue with local work. A list owns source modules, not the authority to change every callee it touches.

| List | Functions | Modules | Small far-off | Work weight | Yield weight | Main areas (by member count) |
|---|---:|---:|---:|---:|---:|---|
| [list-01](swarm_lists/list-01.txt) | 240 | 30 | 20 | 604 | 15.4 | pr (109), ui/core (71), core runtime (60) |
| [list-02](swarm_lists/list-02.txt) | 251 | 62 | 22 | 653 | 15.4 | libraries/rendering (95), ui/core (81), en/mob (75) |
| [list-03](swarm_lists/list-03.txt) | 242 | 54 | 16 | 636 | 14.7 | en/mob (143), ui/core (75), en/base (24) |
| [list-04](swarm_lists/list-04.txt) | 210 | 70 | 28 | 567 | 16.6 | cine (84), top-level (72), ui/core (50) |
| [list-05](swarm_lists/list-05.txt) | 272 | 42 | 14 | 667 | 16.0 | level/runtime (198), en/mob (74) |
| [list-06](swarm_lists/list-06.txt) | 241 | 72 | 20 | 629 | 16.5 | tool/weap (171), ui/core (70) |
| [list-07](swarm_lists/list-07.txt) | 248 | 52 | 11 | 646 | 15.7 | en/mob (135), level/disp (90), tool/runtime (23) |
| [list-08](swarm_lists/list-08.txt) | 245 | 38 | 31 | 614 | 17.6 | tool/runtime (131), ui/core (64), en/pet (50) |
| [list-09](swarm_lists/list-09.txt) | 239 | 67 | 18 | 640 | 15.2 | en/inter (214), ui/widgets (16), level/runtime (9) |
| [list-10](swarm_lists/list-10.txt) | 240 | 53 | 37 | 568 | 18.6 | tool/runtime (140), level/disp (80), en/base (20) |
| [list-11](swarm_lists/list-11.txt) | 252 | 55 | 10 | 671 | 17.5 | en/mob (186), tool/runtime (66) |
| [list-12](swarm_lists/list-12.txt) | 279 | 40 | 18 | 674 | 16.7 | level/runtime (128), en/base (78), level/disp (73) |
| [list-13](swarm_lists/list-13.txt) | 212 | 75 | 30 | 583 | 16.6 | cine (59), ui/core (56), tool/runtime (52) |
| [list-14](swarm_lists/list-14.txt) | 242 | 53 | 16 | 613 | 15.9 | en/base (207), en/loot (35) |
| [list-15](swarm_lists/list-15.txt) | 240 | 94 | 19 | 656 | 15.4 | en/bu (108), en/inter (76), en/gr (56) |
| [list-16](swarm_lists/list-16.txt) | 251 | 85 | 15 | 664 | 15.3 | tool/weap (180), level/disp (71) |
| [list-17](swarm_lists/list-17.txt) | 248 | 67 | 11 | 668 | 15.2 | en/mob (158), en/ltrap (81), critter (9) |
| [list-18](swarm_lists/list-18.txt) | 239 | 96 | 27 | 663 | 14.7 | en/inter (199), tool/other (40) |
| [list-19](swarm_lists/list-19.txt) | 241 | 85 | 13 | 681 | 14.4 | pow (121), en/inter (66), en/deco (54) |
| [list-20](swarm_lists/list-20.txt) | 371 | 1 | 3 | 923 | 10.9 | Fx (371) |

### Shared declaration owners

| Module | List | Cluster |
|---|---|---|
| `deadcells/src/game/Entity.hx` | 01 | 1 |
| `deadcells/src/game/libs/heaps/MultiTileObject.hx` | 02 | 5 |
| `deadcells/src/game/ui/Text.hx` | 03 | 10 |
| `deadcells/src/vendor/h2d/Flow.hx` | 04 | 11 |
| `deadcells/src/game/libs/heaps/slib/HSprite.hx` | 02 | 13 |
| `deadcells/src/game/level/BiomeDisp.hx` | 05 | 14 |
| `deadcells/src/game/level/DynamicBiomeDisp.hx` | 05 | 14 |
| `deadcells/src/game/spine/AnimationState.hx` | 04 | 16 |
| `deadcells/src/game/spine/AnimationStateListener.hx` | 04 | 16 |
| `deadcells/src/game/tool/weap/BaseBow.hx` | 06 | 17 |
| `deadcells/src/game/pr/Level.hx` | 01 | 18 |
| `deadcells/src/game/tool/skill/mobSkill/TeleJump.hx` | 07 | 19 |
| `deadcells/src/game/tool/VoronoiExt.hx` | 08 | 21 |
| `deadcells/src/game/level/gen/MapBuilder.hx` | 09 | 23 |
| `deadcells/src/game/ui/WorldMap.hx` | 08 | 24 |
| `deadcells/src/game/Entity.hx` | 01 | 25 |
