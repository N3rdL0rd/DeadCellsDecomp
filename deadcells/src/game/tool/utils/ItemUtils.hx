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
        for (up in 1...game.user.itemMeta.f_getMaxUpgradeLevel() + 1) {
            var r: Float;
            r = (isCustomMode() ? ((cgData().prctForge[up - 1]) >= 0.0 ? cgData().prctForge[up - 1] : (game.user != null ? game.user.itemMeta.f_getIngameLootRatio(up) : 0.0)) : (game.user != null ? game.user.itemMeta.f_getIngameLootRatio(up) : 0.0));
            if (r <= 0.0) {
                continue;
            }
            if (r >= rseed.rand()) {
                quality++;
            }
        }
        lootGen.finalizeItem(inventItem, null, (null : level.Room), null);
        ig.generateStats(inventItem, game.user, quality, inventItem.hasAffix("Legendary"), (null : Array<String>));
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
