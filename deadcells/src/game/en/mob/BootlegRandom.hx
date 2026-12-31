// This file has been completely decompiled.
package en.mob;

import libs.Rand;
import libs.RandList;

class BootlegRandom {
    public static var variantHistory: Array<en.mob.Variant> = [];
    public static var rand: Rand = new Rand(Std.random(99999));

    public static function create(level: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int = -1, preventReveal: Bool = false): en.Mob {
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
        var seed: Float = (bootlegRandomRand.seed * 16807.0) % 2147483647.0;
        bootlegRandomRand.seed = seed;
        var pick: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
        var shouldWake: Bool = pick < cast((cast Data.mob.byId.get("BootlegRandom") : Rows.MobRow).props.prct, Float);
        var reveal: Bool = !preventReveal && shouldWake;
        return createFunc(level, cx, cy, dmgTier, lifeTier, reveal);
    }

    public static function chooseVariant(historySize: Null<Int> = 5): en.mob.Variant {
        var variantList: RandList<en.mob.Variant> = new RandList(null, cast null);
        var variants: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item in en.mob.BootlegRandom.variantHistory) {
            if (item == en.mob.Variant.Sword) {
                variants.push(item);
            }
        }
        var diff: Int = cast(historySize, Int) - variants.length;
        variantList.add(en.mob.Variant.Sword, ((diff < 0 ? 0 : diff) : Int));
        var variants2: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item2 in en.mob.BootlegRandom.variantHistory) {
            if (item2 == en.mob.Variant.Shovel) {
                variants2.push(item2);
            }
        }
        var diff2: Int = cast(historySize, Int) - variants2.length;
        variantList.add(en.mob.Variant.Shovel, ((diff2 < 0 ? 0 : diff2) : Int));
        var variants3: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item3 in en.mob.BootlegRandom.variantHistory) {
            if (item3 == en.mob.Variant.Bow) {
                variants3.push(item3);
            }
        }
        var diff3: Int = cast(historySize, Int) - variants3.length;
        variantList.add(en.mob.Variant.Bow, ((diff3 < 0 ? 0 : diff3) : Int));
        var variants4: Array<en.mob.Variant> = ([] : Array<en.mob.Variant>);
        for (item4 in en.mob.BootlegRandom.variantHistory) {
            if (item4 == en.mob.Variant.Homunculus) {
                variants4.push(item4);
            }
        }
        var diff4: Int = cast(historySize, Int) - variants4.length;
        variantList.add(en.mob.Variant.Homunculus, ((diff4 < 0 ? 0 : diff4) : Int));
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
