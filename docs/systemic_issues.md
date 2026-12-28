# Common bytecode differences

Use `uv run tools/diff_opcodes.py --function Class.method --explain` to compare the opcodes and behavioural signatures. If several callers differ at the same field or method, check the shared declaration before editing each caller. After changing a declaration, [rebuild and score](matching_pipeline.md) both the declaration and its callers.

## Field and method indices

When `Field`, `SetField`, or `CallMethod` operands differ, compare the names at those indices. `tools/type_layout_diff.py` distinguishes reordered members from added or missing ones and ranks classes by the number of shifted slots.

Haxe emits fields in declaration order. Restore the original order of static fields, instance fields, and virtual methods. For example, changing the position of `loadFrom` and `loadJson` in `$Data` shifts field indices in callers such as `$Assets.getItem`.

**Do not ignore an index mismatch without checking the field name.** A different slot can refer to a different field even when the surrounding instructions match.

## Casts and parameter types

If the original uses `UnsafeCast` and the build emits `SafeCast`, check whether the callee lost a generic parameter. A signature such as `f<T:Base>(c:Class<T>):T` preserves the return type at the call site. Replacing it with `f(c:Class<Dynamic>):Base` can introduce a checked cast when the caller needs a subtype.

**Do not treat the two casts as interchangeable.** `SafeCast` can throw. Restore the type parameter on the callee, as in `getMainSkill<T:HeroMainSkill>(type:Class<T>):T`.

If a call passes `0.0` or `True` where the original passes `Null`, check the parameter default and whether the caller omits the argument. A `Null<T>` parameter without a concrete default can preserve the `Null` operand. Changing a concrete default to `null` can also change the callee's bytecode, as in `SpriteLib.getTile`.

## Module and type names

A name such as `libs._AsyncHttp.AsyncHttpWorker` identifies a private type inside a module. Declaring it in a separate file produces `libs.AsyncHttpWorker` instead. Put the private type in its original module. Keep secondary types accessible when other modules refer to them by a qualified name such as `Data.X`.

When importing generated source, avoid duplicating `cdb`, `hscript`, or `steam` types supplied by [linked libraries](notes.md#compile-time-layout). Check nested types against their module paths and use a consistent name for each schema field across generated types.

## Arrays

`ArrayDyn.get_length` instead of a direct `Field 0` read, or `hl.types.ArrayDyn` instead of `hl.types.ArrayObj`, can indicate a different static element type. Annotate the array with the original element type. Check empty literals in particular: widening an array of a subclass to `Array<Entity>` changes its type, and `Array<Dynamic>` can introduce a call to `hl.types.$ArrayDyn.alloc`.

## Closures and callbacks

Compare the closure body, captured receiver, and construction sequence. Generated names such as `__anon_9820` and `<none>` alone do not tell you whether two closures behave alike.

- If a bound helper constructs `__ClosureCtx_*` with `MakeEnum` instead of `EnumAlloc` and `SetEnumField`, reconstruct the lambda and remove the synthetic enum and helper. Preview multi-capture conversions with `tools/convert_bind.py --root <dir> --dry-run` before applying them.
- If an instance closure adds `JNotNull`, `Null`, and `JAlways`, check whether an intermediate nullable closure can be replaced by a method reference or lambda.
- If a `Void` callback returns an expression with a value, Haxe can wrap it in another `InstanceClosure`. `tools/fix_dyn_callbacks.py` replaces `obj.dynOnX = (args) -> expr;` with `obj.dynOnX = function(args): Void { expr; };`.

## Evaluation order and null checks

Moving a `NullCheck` across a call can change which effects occur before an exception. Preserve the order by storing a field access in a local variable or inlining a temporary. For example, some audio calls evaluate the receiver first, then call `hxd.Res.get_loader()`, then check both values before `loadCache(...)`.

Haxe 4.0.5 folds away `if (null != null)`. To preserve a guard present in the original, use a typed variable: `var x: T = null; if (x != null) ...`.

## Other Haxe 4.0.5 differences

- **Type checks:** `Std.is(x, T)` can emit a call to `Std.is` where the original calls `hl.BaseType.check(T, x)` directly. `(cast T : hl.BaseType).check(x)` introduces an extra `NullCheck`.
- **Unsigned conversion:** If colour-channel arithmetic emits `ToSFloat` instead of `ToUFloat`, check the `UInt` type and the shape of the expression being converted.
- **Compound assignment:** `this.f op= expr` can emit `Field` and `SetField` on `r0` where an explicit temporary produces `GetThis` and `SetThis`.
- **Cooldown comparisons:** `tools/fix_cooldown_polarity.py` rewrites `x >= inst.frames || !false` as `!(x < inst.frames) || !false` to produce `JNotLt`, `Bool False`, and `JTrue`.
- **hxbit readers and writers:** Readers use `input.get(inPos++)`. Haxe rejects the corresponding `@:privateAccess` increment in `out.b[out.pos++]`; keep the expanded assignment on the write side.
