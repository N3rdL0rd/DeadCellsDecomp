// This file has been completely decompiled.
package tool.utils;

import level.ItemGen;
import libs.Rand;

class ItemUtils {
    public static function dropAndUnlockItem(game: pr.Game, itemKind: String, cx: Int, cy: Int): en.inter.ItemDrop {
        var isCustomMode: (Void -> Bool) = () -> pr.Game.ME != null && pr.Game.ME.data.cgData != null;
        var isScoring: (Void -> Bool) = __anon_36131;
        var cgData: (Void -> CustomGameData) = function(): CustomGameData {
        if (isCustomMode()) {
            return pr.Game.ME.data.cgData;
        }
        return null;
    };
        var quality: Int = 0;
        game.user.itemMeta.unlockItem(itemKind);
        var inventItem: tool.InventItem = tool.InventItem.fromItem(itemKind, game.curLevel.map.lootLevel);
        var lootGen: level.LootGen = new level.LootGen(game.user, [game.curLevel.map], game.curLevel.map.seed, game.data.tierDistribution, game.hero, false, true);
        var ig: ItemGen = new ItemGen(game.curLevel.map.seed, isScoring());
        var rseed: Rand = new Rand(game.curLevel.map.seed);
        var var61: Int = game.user.itemMeta.f_getMaxUpgradeLevel() + 1;
        for (up in 1...var61) {
            var r: Float;
            if (isCustomMode()) {
                var var34: Float;
                var34 = cgData().prctForge[up - 1];
                if (var34 >= 0.0) {
                    r = cgData().prctForge[up - 1];
                } else {
                    if (game.user != null) {
                        r = game.user.itemMeta.f_getIngameLootRatio(up);
                    } else {
                        r = 0.0;
                    }
                }
            } else {
                if (game.user != null) {
                    r = game.user.itemMeta.f_getIngameLootRatio(up);
                } else {
                    r = 0.0;
                }
            }
            if (r <= 0.0) {
                continue;
            }
            var var80: Float;
            var80 = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var80;
            if (r >= ((Std.int(var80) & 1073741823) : Int) % 10007 / 10007.0) {
                quality++;
            }
        }
        lootGen.finalizeItem(inventItem, null, false, null, null);
        ig.generateStats(inventItem, game.user, quality, inventItem.hasAffix("Legendary"), false, false, 0, null);
        var item: en.inter.ItemDrop = new en.inter.ItemDrop(game.curLevel, cx, cy, inventItem, true, false);
        item.init();
        item.onDropAsLoot();
        item.dx = 0.15 * game.hero.dir;
        return item;
    }

    public static function __anon_36131(): Bool {
        if (pr.Game.ME != null) {
            return pr.Game.ME.isScoring();
        }
        return false;
    }
}
