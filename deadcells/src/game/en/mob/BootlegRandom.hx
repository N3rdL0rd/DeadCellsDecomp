// This file has been completely decompiled.
package en.mob;

import libs.Rand;
import libs.RandList;

class BootlegRandom {
    public static var variantHistory: Array<en.mob.Variant> = [];
    public static var rand: Rand = new Rand(Std.random(99999));

    public static function create(level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int = -1, preventReveal: Bool = false): en.Mob {
        var createFunc: ((pr.Level, Int, Int, Int, Int, Bool) -> en.Mob);
        if (lifeTier < 0) {
            lifeTier = dmgTier;
        }
        var variant: en.mob.Variant = en.mob.BootlegRandom.chooseVariant(null);
        switch (variant) {
            case Sword:
                createFunc = en.mob.BootlegSwordsman.create;
            case Shovel:
                createFunc = en.mob.BootlegShovelman.create;
            case Bow:
                createFunc = en.mob.BootlegBowman.create;
            case Homunculus:
                createFunc = en.mob.BootlegHomunculus.create;
        }
        var bootlegRandomRand: Rand = en.mob.BootlegRandom.rand;
        var var36: Float = (bootlegRandomRand.seed * 16807.0) % 2147483647.0;
        bootlegRandomRand.seed = var36;
        var pick: Float = ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0;
        var shouldWake: Bool = pick < cast((cast Data.mob.byId.get("BootlegRandom") : Rows.MobRow).props.prct, Float);
        var reveal: Bool = !preventReveal && shouldWake;
        return createFunc(level_, cx, cy, dmgTier, lifeTier, reveal);
    }

    public static function chooseVariant(historySize: Null<Int> = 5): en.mob.Variant {
        var variantList: RandList = new RandList(null, cast null);
        var var26: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (var14 in en.mob.BootlegRandom.variantHistory) {
            if (var14 == en.mob.Variant.Sword) {
                var26.push(var14);
            }
        }
        var var32: Int = cast(historySize, Int) - var26.length;
        variantList.add(en.mob.Variant.Sword, ((var32 < 0 ? 0 : var32) : Int));
        var var39: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (var43 in en.mob.BootlegRandom.variantHistory) {
            if (var43 == en.mob.Variant.Shovel) {
                var39.push(var43);
            }
        }
        var var50: Int = cast(historySize, Int) - var39.length;
        variantList.add(en.mob.Variant.Shovel, ((var50 < 0 ? 0 : var50) : Int));
        var var59: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (var63 in en.mob.BootlegRandom.variantHistory) {
            if (var63 == en.mob.Variant.Bow) {
                var59.push(var63);
            }
        }
        var var70: Int = cast(historySize, Int) - var59.length;
        variantList.add(en.mob.Variant.Bow, ((var70 < 0 ? 0 : var70) : Int));
        var var79: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (var83 in en.mob.BootlegRandom.variantHistory) {
            if (var83 == en.mob.Variant.Homunculus) {
                var79.push(var83);
            }
        }
        var var90: Int = cast(historySize, Int) - var79.length;
        variantList.add(en.mob.Variant.Homunculus, ((var90 < 0 ? 0 : var90) : Int));
        var ret: en.mob.Variant = variantList.draw(null);
        en.mob.BootlegRandom.variantHistory.push(ret);
        if (en.mob.BootlegRandom.variantHistory.length > cast(historySize, Int)) {
            en.mob.BootlegRandom.variantHistory.shift();
        }
        if (ret == null) {
            ret = en.mob.Variant.Sword;
        }
        return ret;
    }
}
