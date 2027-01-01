// This file has been completely decompiled.
class Cdb {
    public static var NO_RANDOM: Bool = false;

    extern public static inline function rollRange(range: Array<Float>, ?rng: libs.Rand): Float {
        var rangeRng: libs.Rand = rng;
        return if (range.length == 1) {
            if (Cdb.NO_RANDOM) {
                range[0];
            } else {
                var rolled: Float = range[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                Type.typeof(range[0]) == Type.ValueType.TInt ? libs.MLib.round(rolled) : rolled;
            }
        } else if (rangeRng == null) {
            var low: Float = range[0];
            var high: Float = range[1];
            low + Math.random() * (high - low);
        } else {
            var base: Float = range[0];
            base + rangeRng.rand() * (range[1] - base);
        };
    }

    extern public static inline function rollTier(range: Array<Float>, ?rng: libs.Rand, deterministic: Bool = false): Float {
        var rangeRng: libs.Rand = rng;
        return if (range.length == 1) {
            if (deterministic || Cdb.NO_RANDOM) {
                range[0];
            } else {
                var rolled: Float = range[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                Type.typeof(range[0]) == Type.ValueType.TInt ? libs.MLib.round(rolled) : rolled;
            }
        } else if (deterministic) {
            (range[0] + range[1]) * 0.5;
        } else if (rangeRng == null) {
            var low: Float = range[0];
            var high: Float = range[1];
            low + Math.random() * (high - low);
        } else {
            var base: Float = range[0];
            base + rangeRng.rand() * (range[1] - base);
        };
    }

    extern public static inline function toFloat(value: Dynamic, ?rng: libs.Rand, deterministic: Bool = false): Float {
        var tierRng: libs.Rand = rng;
        var tierDet: Bool = deterministic;
        return if (value == null) {
            0.0;
        } else {
            switch (Type.typeof(value)) {
                case TInt, TFloat:
                    cast(value, Float);
                case TBool:
                    cast(value, Bool) == true ? 1.0 : 0.0;
                case TClass(Array):
                    var arr: Array<Float> = cast value;
                    Cdb.rollTier(arr, tierRng, tierDet);
                case TClass(String):
                    cast(Std.parseInt("0x" + (value == null ? null : Std.string(value)).substr(1, 999)), Int);
                default:
                    0.0;
            }
        };
    }

    public static function getGUIColor(k: String): Int {
        var v: Null<Int> = Data.gui.byId.get(k).color;
        if (v == null) {
            throw "Castle - GUI : there is no color value for " + k;
        }
        return cast(v, Int);
    }

    public static function getWeapon(k: String): Data.Weapon {
        var varArr0_14 = Data.weapon.all;
        var varI0_14: Int = 0;
        while (true) {
            if (varI0_14 >= varArr0_14.length) break;
            var e = varArr0_14[varI0_14++];
            if (e.itemId.toString() == k) {
                return e;
            }
        }
        throw "Unknown weapon " + k;
    }

    public static function getBlueprintRarity(k: String): String {
        var varArr1_23 = Data.mob.all;
        var varI1_23: Int = 0;
        while (true) {
            if (varI1_23 >= varArr1_23.length) break;
            var m = varArr1_23[varI1_23++];
            var varArr1b_23 = m.blueprints;
            var varI1b_23: Int = 0;
            while (true) {
                if (varI1b_23 >= varArr1b_23.length) break;
                var b = varArr1b_23[varI1b_23++];
                if (b.itemId.toString() == k) {
                    return (b : Data.Mob_blueprints).rarity.id.toString();
                }
            }
        }
        return null;
    }

    public static function getSkinInfo(k: String): Data.Skin {
        var varArr2_34 = Data.skin.all;
        var varI2_34: Int = 0;
        while (true) {
            if (varI2_34 >= varArr2_34.length) break;
            var s = varArr2_34[varI2_34++];
            if (s.itemId.toString() == k) {
                return s;
            }
        }
        throw "there is no skin data for " + k;
    }

    public static function itemHasTag(it: Data.Item, tag: String): Bool {
        if (it == null || it.tags.length == 0) {
            return false;
        }
        var varArr3_47 = it.tags;
        var varI3_47: Int = 0;
        while (true) {
            if (varI3_47 >= varArr3_47.length) break;
            var t = varArr3_47[varI3_47++];
            if (t == null || t.tag == null) {
                continue;
            }
            if (t.tag.id.toString() == tag) {
                return true;
            }
        }
        return false;
    }

    public static var BOSS_RUNE: String = "BossRune";
    public static var META_KEY: String = "MetaKey";

    public static function getMobTier(lid: String, diff: Int, useLifeTier: Bool = false): Int {
        if (tool.mod.script.ScriptManager.get_instance().doesOverrideStructure()) {
            return tool.mod.script.ScriptManager.get_instance().getMobTier(diff);
        }
        var dinf: Data.Difficulty = Data.difficulty.all[diff];
        var varArr4_64 = dinf.levelSettings;
        var varI4_64: Int = 0;
        while (true) {
            if (varI4_64 >= varArr4_64.length) break;
            var l = varArr4_64[varI4_64++];
            if (l.levelId.toString() == lid) {
                if (useLifeTier && l.mobLifeTier != null) {
                    return cast(l.mobLifeTier, Int);
                }
                return l.mobAtkTier;
            }
        }
        return Cdb.getMobTier("PrisonStart", diff);
    }

    public static function getExtraMobTierValue(lid: String, diff: Int, useLifeTier: Bool = false): Null<Int> {
        var dinf: Data.Difficulty = Data.difficulty.all[diff];
        var varArr5_79 = dinf.levelSettings;
        var varI5_79: Int = 0;
        while (true) {
            if (varI5_79 >= varArr5_79.length) break;
            var inf = varArr5_79[varI5_79++];
            if (inf.levelId.toString() == lid) {
                if (useLifeTier && inf.extraLifeTier != null) {
                    return inf.extraLifeTier;
                }
                if (inf.extraAtkTiers != null) {
                    return inf.extraAtkTiers;
                }
                return 1;
            }
        }
        return Cdb.getExtraMobTierValue("PrisonStart", diff);
    }

    public static function getAllItemsInGame(needUnlock: Bool): Array<tool.InventItem> {
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var flag: Bool;
        var flag2: Bool;
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var varArr6_115 = Data.item.all;
        var varI6_115: Int = 0;
        while (true) {
            if (varI6_115 >= varArr6_115.length) break;
            var i = varArr6_115[varI6_115++];
            var ii: tool.InventItem;
            ii = tool.InventItem.fromItem(i.id.toString(), null);
            itemData = (ii.getItemData());
            if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
                itemData2 = (ii.getItemData());
                flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
            } else {
                flag = true;
            }
            if (!flag) {
                flag2 = ii.getItemData().group == Data.Item_group.Perk;
            } else {
                flag2 = true;
            }
            if (flag2 && i.droppable && (!needUnlock || i.cellCost > 0)) {
                out.push(ii);
            } else {
                if (ii.getItemData().group == Data.Item_group.Meta && i.cellCost > 0) {
                    out.push(ii);
                }
            }
        }
        return out;
    }

    public static function getLoreRoomData(id: String): Data.LoreRoom {
        if (id == null) {
            return null;
        }
        var varArr7_276 = Data.loreRoom.all;
        var varI7_276: Int = 0;
        while (true) {
            if (varI7_276 >= varArr7_276.length) break;
            var data = varArr7_276[varI7_276++];
            if (data.roomId.toString() == id) {
                return data;
            }
        }
        return null;
    }

    public static function getCdbHashAtRuntime(): String {
        var cdbFormat: String = Data.root.format;
        if (cdbFormat == cdb.MultifileLoadSave.MULTIFILE_FORMAT) {
            Sys.println("CDB hash from multifile not supported yet");
            return "0000000000000000000000000000000000000000000000000000000000000000";
        }
        var b: haxe.io.Bytes = hxd.Res.load(Const.CDB_PATH).entry.getBytes();
        var hash: String = sys.ssl.Digest.make(b, cast "SHA256").toHex();
        return hash;
    }
}
