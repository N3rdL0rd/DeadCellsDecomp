# Systemic decompilation issues

These are recurring causes of non-matching functions found while repairing the
current build. Each entry names the evidence, the source-level fix, and whether
crashlink could detect or fix it automatically.

## Score-server iteration loop

**Evidence:** Per-function scoring cost is dominated by reloading bytecode, not by scoring: a fresh `score_one.py` invocation loads `hlboot.dat` and the recompiled image and builds both search indexes before answering, so checking one function after each edit costs tens of seconds regardless of function size. Most iterations in a repair session are exactly that check.

**Fix:** Keep `tools/score_server.py` running (it loads the original once and caches recompiled images by path, mtime and size, up to four) and query it with `tools/score_fast.py --hl deadcells/bin/hlboot.dat NAME`. Repeat queries against an unchanged `.hl` return in well under a second. A rebuilt image is picked up on the next request; a stub-built `.hl` from `tools/stub_build.py` loads faster still. Verdicts are the `score_one.py` computation, so the server changes iteration cost only, not match criteria. Confirm whole-program questions (field/method order, `$Data`/`$Const` shifts, missing functions, progress counts) on a full `build.opengl.hxml` build with `diff_opcodes.py`: functions outside a stub build report as missing in the recompiled image by construction.

**Automation:** `tools/test_score_server.py` pins the server to `score_one.py` output (verdict, score and op counts) over stdio, including missing-function and missing-`.hl` error cases.

## Static field declaration order

**Evidence:** `$Data` and `$Const` field indices in recompiled code are shifted
relative to `hlboot.dat` even though the fields and bodies are correct. Example:
`Field r. global[$Data] 9` original vs `7` recompiled in `$Assets.getItem`,
`en.Mob.lookAt`, `Power.getModifiedDuration`, and dozens of similar functions.
Original `$Data` starts `root, loadFrom, loadJson, ...`; the decompiled class
declares `loadFrom`/`loadJson` last. Original `$Const` interleaves the
`get_INFINITE` accessor with `_INFINITE` and places `SCALE_FACTORS_CACHES`
between `scaleMobLifeToTier` and `initCache`.

**Fix:** Restore declaration order to the original field table. Haxe emits
class fields in declaration order, so moving declarations is enough; bodies do
not change.

**Automation:** crashlink can read both Obj field tables by name and report the
first index where they diverge. A `project`/decompiler pass could keep original
field order and emit declarations in that order. Detecting it is fully
mechanical; the repair is a source reorder.

## Generic type parameters lost from signatures

**Evidence:** Original `UnsafeCast` where recompiled emits `SafeCast` in about
800 partial functions. Proven with a minimal Haxe 4.0.5 test: calling a generic
`f<T:Base>(c:Class<T>):T` and casting the result to a subtype emits
`UnsafeCast`; calling `f(c:Class<Dynamic>):Base` emits `SafeCast`. The
decompiled source converted generic signatures to concrete base types, so call
sites changed opcode.

Concrete examples: `tool.hero.HeroMainSkillsManager.getMainSkill` should be
`getMainSkill<T:HeroMainSkill>(type:Class<T>):T`; `hxd.res.Loader.loadCache`
should be `loadCache<T:Resource>(path:String, c:Class<T>):T`.

**Fix:** Restore the type parameter on the callee. Generic erasure normally
leaves the callee's own bytecode identical, so this can be validated per
callee rather than per call site.

**Automation:** crashlink's IR has a `Dynamic<T>`/type-parameter recovery pass
(`recovery/typeargs.py`) and documented `UnsafeCast` meaning. The decompiler
could preserve a type parameter instead of materialising the erased base type,
or the project exporter could emit a generic skeleton. A matcher could cluster
cast-diff call sites by callee and suggest the generic signature.

## Private module types flattened to top-level classes

**Evidence:** Original call targets use `libs._AsyncHttp.AsyncHttpWorker` and
`libs.heaps._HParticle.$HParticleNode`; recompiled calls use
`libs.AsyncHttpWorker` and `libs.heaps.$HParticleNode`. Entire inner classes
such as `level._LevelAudio.Event`, `Zone`, and `Segment` are missing because
they were emitted as top-level classes or omitted.

**Fix:** Declare secondary types in their module file as private module types so
Haxe emits the `_Module.Type` name.

**Automation:** crashlink debug type names still contain the `_Module` path.
A project exporter could place each type in the module implied by its original
path, rather than creating one file per type.

## Class field and virtual-method order

**Evidence:** `SetField` indices differ between builds while the field names are
correct (`AnimManager.onEnd`/`onEachLoop` swaps fields 16/17), and `CallMethod`
slots differ (`MultiTileObject_*` methods use slot 4 original vs 5 recompiled).
`OldMobSkill` field slots differ by a constant offset in `initSkills`.

**Fix:** Match the original Obj field and proto order in source declarations.

**Automation:** `tools/type_layout_diff.py` performs this structural diff
(shared class -> field/proto name sequence, pure reorder vs member content,
shifted slot count) and ranks classes by number of shifted slots. `crashlink
project` already walks types; it could emit fields in original slot order.

## Optional parameter defaults

**Evidence:** Original passes `Null` where recompiled passes `0.0` or `True`
(e.g. `en.inter.$Examinable.__constructor__` -> `Interactive.setAffectS`;
`AnimManager.registerStateAnim` calls in `BonePillar.initGfx`).

**Fix:** Use the original default (`null` for `Null<T>` parameters) or pass the
omitted optional argument rather than an explicit default.

**Automation:** crashlink can see default materialisation in call packets but
not the source signature; the project exporter should prefer `= null` for
`Null<T>` parameters unless the original call site proves otherwise.

## Anonymous closures and closure naming

**Evidence:** Original `StaticClosure <none>` / `InstanceClosure <none>` where
recompiled has `StaticClosure cine.$BankAtm.__anon_9820`, plus an extra
null-check/closure construction sequence for instance closures. All functions in
`cine.$BankAtm.__constructor__`, `en.loot.$Ammo.__constructor__`,
`libs.$AsyncHttp.__constructor__`, and `tool.$TwitchIrc.__constructor__` differ
only this way.

**Fix (source):** Match the original closure form (`bind`, method reference, or
lambda) exactly; avoid an intermediate nullable closure construction.

**Fix (crashlink):** Equivalence signatures should treat anonymous closure
function names (`__anon_*`, `<none>`) as equivalent when the closure body and
captured receiver are equivalent. This is a matcher false negative, not a
game-code difference. Suggested change: in `crashlink/equivalence/build.py`,
normalise `fIndex` names for anonymous functions to a canonical marker and
compare closure construction shape rather than the generated symbol name.

## Typed array access and array literal types

**Evidence:** `ArrayDyn.get_length` vs raw `Field 0` (e.g.
`en.inter.ExitToRichterCastle.richterProgressCheck`), and
`Type hl.types.ArrayDyn` vs `hl.types.ArrayObj` in constructors. The source
static array type differs from the original (`Array<Dynamic>` vs a typed array,
or vice versa).

**Fix:** Annotate the array with the original element type.

**Automation:** crashlink's type recovery already distinguishes `ArrayDyn` and
`ArrayObj`; the project exporter should preserve the recovered element type in
annotations.

## Reconstructed closures (`__ClosureCtx_*`)

**Evidence:** 289 game files contain decompiler-generated `enum
__ClosureCtx_N { Ctx(...) }` types and 871 `(__anon_N).bind(Ctx(args), _)`
sites. The original used real lambdas, so Haxe emitted
`EnumAlloc`/`SetEnumField` for the compiler-generated capture environment; the
reconstructed explicit enum construction emits `MakeEnum` instead (e.g.
`Main.loadDailySeed`, `uicore.UIElement.registerUnhandledActionCb`,
`en.inter.ZDoor.enter`). Rewriting the site back to a real closure also removes
the extra nullable-closure guard (`JNotNull`/`Null`/`JAlways`) that the
reconstruction introduces for instance closures.

**Fix (source):** Reconstruct the original lambda and drop the synthetic
`__ClosureCtx_*` enum/`__anon_*` helper. This is the durable fix and also
removes a large amount of unreadable generated source. `tools/convert_bind.py
--root <dir>` rewrites the common multi-capture `.bind(__ClosureCtx_N.Ctx(...))`
form; run it with `--dry-run` first and rebuild.

**Fix (crashlink):** Equivalence signatures can treat
`MakeEnum` versus `EnumAlloc` + `SetEnumField` as the same enum construction,
and can ignore generated anonymous closure symbol names (`__anon_*`, `<none>`).
That would prove many of these functions equivalent without source edits, but
does not remove the source noise.

## crashlink matcher false negatives (audit)

These are places where crashlink's behavioural signature rejects code that is
semantically the same. They are not game-code bugs, but they block credit for
correct decompilation. Line anchors are for crashlink 0.0.10.

1. **Capture-context enum identity.** `Namer.type` and `_construct`
   (`crashlink/equivalence/names.py:67-100`, `build.py:995-1003`) include the
   enum type name. The original capture context has an empty name (string 0);
   the decompiled one is `__ClosureCtx_N`, so every anonymous closure that takes
   a context has a different body digest. Canonicalise an empty-name enum or a
   `__ClosureCtx_\d+` enum to a structural marker (arity only) and the
   construct name to `Ctx`. Also lower `MakeEnum` to the same lazy
   `EnumAlloc` + `SetEnumField` effect chain (`build.py:910-913`). Estimated
   unlock: 900-1500 functions.
2. **Private module type names.** `pkg._Module.Type` and `pkg.Type` are the same
   recompiled class. Strip the `_Module` segment in `Namer.type`,
   `Namer.function`, and `Namer.global_` (`names.py:67-110`), with a guard that
   `pkg.Type` does not resolve to a different definition in the same image.
   Estimated unlock: 150-500.
3. **Array length.** `ArrayDyn.get_length(arr)` and the raw array `length` field
   (slot 0) are the same operation for known array wrappers. Canonicalise both
   to one `ArrayLength` load in `build.py:802-850` and `:913-942`; keep
   `ArraySize` separate. Estimated unlock: 150-400.
4. **Non-null facts across blocks.** `lift._facts` is per-block, so a fresh
   `InstanceClosure`/allocation defined in a predecessor loses its non-null fact
   and an emitted `JNotNull`/`Null`/`JAlways` guard is not folded. Make it a
   forward dataflow lattice with kill-on-redefinition (`lift.py:153-220`).
   Estimated unlock: 150-400.
5. **Decompiler lambda recovery.** `pseudo/closures.py` cannot hoist a captured
   context when the context parameter is aliased or shared across blocks;
   `pseudo/render.py:1742-1750` matches only the exact first-parameter name.
   Track aliases and accept multi-block captures with the existing
   `_captures_stable` proof, otherwise keep `.bind`. Removes the synthetic
   `__ClosureCtx_*` source and overlaps item 1.

**Do not relax `SafeCast` vs `UnsafeCast`.** All 809 occurrences are erased
generic/Dynamic casts where `SafeCast` can throw and `UnsafeCast` cannot
(`hlc.py:2033-2080`). They must be fixed at the source signature.

**Do not ignore field-index shifts.** crashlink resolves field indices to names,
so a shift that still names the same field is already proven equivalent; a
remaining mismatch is a real wrong-field access. A layout report (compare
`resolve_fields` maps between images) is the useful diagnostic, not a matcher
relaxation.

## Codified source-shape fixes

Several repeated decompiler artifacts have mechanical fixes now in `tools/`:

- **Closure capture contexts** (`__ClosureCtx_*` + `.bind`): `tools/convert_bind.py --root <dir>`
  rewrites multi-capture bound helpers into lambdas (`EnumAlloc` instead of `MakeEnum`).
- **Cooldown polarity**: `tools/fix_cooldown_polarity.py` rewrites
  `x >= inst.frames || !false` to `!(x < inst.frames) || !false` (the original
  `JNotLt`/`Bool False`/`JTrue` lowering). It converted 2,769 sites and moved
  369 functions to proven-equivalent. A further exact form used in pow/cine/pr:
  `if (inst == null || !(x < inst.frames) || !false) { ... }` ->
  `if (inst != null && x < inst.frames && false) {} else { ... }`.
- **Dynamic Void callbacks**: `tools/fix_dyn_callbacks.py` rewrites single-line
  `obj.dynOnX = (args) -> expr;` to `obj.dynOnX = function(args): Void { expr; };`.
  The expression form inserts a `JNotNull`/`InstanceClosure` re-wrap when `expr`
  returns non-Void; the block form matches the original single `InstanceClosure`.
- **hxbit generated readers**: `Serializer`/`enumSer/Macros` read-shape uses
  postfix `input.get(inPos++)`; write-side `out.b[out.pos++]` cannot be written
  in plain Haxe (`@:privateAccess` increment is rejected), and the expanded
  assignment is signature-equivalent, so it is left expanded.
- **Audio receiver ordering**: the original evaluates the receiver field first,
  then calls `hxd.Res.get_loader()`, then null-checks both before `loadCache(...)`.
  Hoisting `var a = <receiver>; var loader = hxd.Res.get_loader(); a.play*(...)`
  reproduces that evaluation order.
- **Vendor field order**: pure field-order diffs are checked with
  `tools/type_layout_diff.py`; examples fixed were `h2d.Interactive` dynamic
  callback order and `hxsl.CacheFile`'s `onMissingShader`/`onNewShader` swap
  (the latter fixed `$Assets.preloadShaders` to exact).

## Regeneration experiment with patched crashlink (2026-12-15)

After landing crashlink fixes for closure recovery, bool materialization,
array-length canonicalization, enum allocation, non-null flow, layout order,
and type recovery (through crashlink `75b636b`), the original `hlboot.dat` was
regenerated wholesale (`crashlink project --haxe-version 4.0 -j 4`, 1,513
files) and built standalone. It needed small output fixes to compile:
`Data` secondary abstracts were emitted `private` while referenced as
`Data.X` from other modules, a handful of empty-array casts widened to
`Array<Entity>` where a subclass array was expected, and one schema field was
rendered as both `duration` and `duration_` in different generated types.

Results (`--game-only`, patched crashlink for both scoring and regeneration):

- Wholesale regenerated build: 13,097/20,404 matched (64.2%), 75.4% average score.
- Curated tree scored with the patched matcher: 15,081 matched (73.9%),
  i.e. +56 equivalent over the previous crashlink (15,025) with no source change.
- Per-function hybrid potential (best of curated vs regenerated): 15,113.
  Only 32 functions are matched by the regeneration but not by the curated
  tree, mostly small cooldown/lock helpers where the new materialized-bool
  rendering wins; 2,016 functions are matched only by the curated tree.

Conclusion: do not replace the tree wholesale. The matcher improvements are
a free +56 once this crashlink version is released/pinned here. The renderer
improvements are worth harvesting per-function (32 candidates), but the
curated hand-tuned forms still win overall. The remaining compile blockers
in raw regeneration (private `Data.*` abstracts referenced cross-module,
empty-array widening, and the `duration`/`duration_` schema split) are
crashlink exporter bugs worth fixing upstream before any future wholesale
regeneration.

### Harvest candidates from the regeneration

The 32 functions matched only by the regenerated build (curated score in
parentheses) are the cheapest known wins; port their regenerated forms:
`$Data.loadFrom` (0.009), `$Data.loadJson` (0.009),
`Entity.disableRepellingForS` (0.179), `Options.getKeyMapping` (0.531),
`Options.setKeyMapping` (0.737), `User.br_getDifficultyData` (0.903),
`en.Hero._setPerkCooldownS` (0.385), `en.Hero.addInfection` (0.796),
`en.Hero.blink` (0.674), `en.Hero.lockControlFromSkill` (0.140),
`en.Hero.onCombatAction` (0.086), `en.Hero.setHeadMode` (0.312),
`en.Mob.delayedRevealS` (0.580), `en.Mob.interruptRunningEliteSkills` (0.324),
`en.Mob.queueAttack` (0.324), `en.PerfectDodgeCollision.applyAttackResult` (0.227),
`en.Pet.lockAiS` (0.280), `en.PrisonBatCine.initGfx` (0.069),
`en.TwitchPet.lockAiS` (0.272), `en.inter.TrainingWeaponSpawner.spawnItem` (0.473),
`en.mob.FlyZombie.fixedUpdate` (0.376), `en.mob.boss.GardenerBoss.lockAiF` (0.811),
`en.mob.boss.GardenerBoss.lockAiS` (0.474), `en.mob.boss.death.Death.lockAiS` (0.140),
`en.pet.FlyingSword.setDepopTimer` (0.231), `tool.SpeedrunData.saveBestRunTime` (0.817),
`tool.mod.script.$Struct.changeNextLevelsExit` (0.186),
`ui.$LineSection.__constructor__` (0.147), `ui.DebugHud.initLogsUi` (0.153),
`ui.DebugHud.updateLogsDisplay` (0.255), `ui.LeaderboardPanel.addEntry` (0.109),
`ui.OptionsBase.addRadioLangWidget` (0.435).

Near-wins where the regenerated form is much closer but still partial:
`Fx._slimeExplosion` (curated 0.074 vs regenerated 0.787) and
`ui.sel.GridSelector.moveSelection` (0.182 vs 0.792). Porting those forms
and fixing the residual diff is cheaper than reconstructing from scratch.

Additional crashlink exporter bugs found by the regeneration, to fix
upstream before any future wholesale regeneration:

- Secondary types in a module file are emitted `private` (e.g. `Data`
  abstracts) even when other modules reference them as `Data.X`.
- Empty-array initializers are widened to `Array<Entity>` (the base element
  type) instead of the declared subclass array type.
- One schema field is rendered under two names (`duration` vs `duration_`)
  in different generated types within the same module.
- Library-provided packages (`cdb` from castle, `hscript`, `steam` from
  hlsteam) are also exported as project types, colliding with `-lib`
  copies; the exporter should skip packages supplied by build libraries.
- Nested types can land in the wrong module (e.g. `steam.ugc.Item`
  rendered as `steam.UID.Item`), breaking `Pkg_*` import aliases.

## Compiler version is not the lever

The same source tree was built with Haxe 4.0.5, 4.1.5, 4.2.5 and 4.3.7 (all link; only
deprecation warnings) and each image was scored against the original:

| Compiler | Matched | Matched by this compiler only |
|---|---|---|
| 4.0.5 (the tree is tuned for it) | 15,573 | 367 vs 4.3.7, 565 vs 4.1.5, 579 vs 4.2.5 |
| 4.3.7 | 15,218 | 12 |
| 4.1.5 | 15,020 | 12 |
| 4.2.5 | 15,005 | 11 |

Of the 15,218 functions 4.3.7 matches, 15,206 are also matched by 4.0.5, and the union of
all four is 15,586 (76.4%), only 13 more than 4.0.5 alone. A different compiler therefore
does not unlock the unmatched functions: the differences below are in the source forms, not
in a compiler version, and 4.0.5 stays the build compiler. `NullCheck` is the most
widespread difference (inserted in ~2,400 unmatched functions and missing in ~2,600), which
points at evaluation order and placement rather than at a codegen change.

## Constructs the current source forms do not reproduce

The shipped bytecode differs from the build output for these. Earlier notes blamed an older
compiler; the sweep above shows that switching compiler fixes at most 12 functions in
total, so these are not cured by a compiler change (each construct was not checked
individually):

- `Std.is(x, T)` in the original compiles directly to `hl.BaseType.check(T, x)`;
  4.0.5 emits a call to `Std.is` instead. The `(cast T : hl.BaseType).check(x)`
  workaround adds an extra `NullCheck`. This blocks many callee bodies and
  `Std.is`-heavy functions.
- `Array<Dynamic>` literals in the original avoid `hl.types.$ArrayDyn.alloc`;
  4.0.5 emits the extra allocation in some contexts (`Tilemap Parser` ctor,
  many empty-array casts).
- Unsigned float conversion: original emits `ToUFloat` for `(x : UInt)`
  channel arithmetic in some `Color`/`Fx` paths; 4.0.5 sometimes emits
  `ToSFloat` depending on the expression shape.
- Omitted optional arguments in the original often compile to bare `Null`
  placeholders; 4.0.5 materializes the default (`Float`/`Bool` + `Ref`) unless
  the callee parameter itself is `Null<T>` without a concrete default. Adding
  `Null<...>` defaults can regress the callee (`SpriteLib.getTile` is verified
  to regress when its `Int=0`/`Float=0.0` params are made nullable).
- Literal-null guard blocks (`if (null != null)`) are folded away by 4.0.5 but
  survive in the original. They can be reproduced with a null-initialized typed
  local (`var x: T = null; if (x != null) ...`), which is why the bulk UI
  rewrite restored hundreds of constructors.
- Composite-assignment codegen (`this.f op= expr`) uses `Field/SetField r0` in
  the original; decompiled temp-local forms emit `GetThis/SetThis`. Reconstruct
  the compound assignment / inline temp.

These are matched by source-shape reconstruction where possible and by patching
the toolchain/std only when the source form cannot express it.

## Expression evaluation order / null-check placement

**Evidence:** `tool.Chain.init` has `NullCheck r11` before a call where the
recompiled build emits it after (`CallThis`, then `NullCheck`). Similar single
`NullCheck` moves appear in `libs.signals.BaseSignal.*`.

**Fix:** Restructure the source expression (usually hoist a field access into a
local, or inline a temporary) until Haxe schedules the null check identically.

**Automation:** The equivalence signature already ignores pure reordering but
treats throwing null checks as strict. Relaxing this globally would be unsound;
the matcher can only report the minimal scheduling difference.
