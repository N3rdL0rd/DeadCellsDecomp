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
        var v: Null<Int> = (cast Data.gui.byId.get(k) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).color;
        if (v == null) {
            throw "Castle - GUI : there is no color value for " + k;
        }
        return cast(v, Int);
    }

    public static function getWeapon(k: String): Rows.WeaponRow {
        var varArr0_14 = (cast (cast (Data.weapon.all)) : Array<Rows.WeaponRow>);
        var varI0_14: Int = 0;
        while (true) {
            if (varI0_14 >= varArr0_14.length) break;
            var e = varArr0_14[varI0_14++];
            if (e.item == k) {
                return e;
            }
        }
        throw "Unknown weapon " + k;
    }

    public static function getBlueprintRarity(k: String): String {
        var varArr1_23 = (cast Data.mob.all : Array<Rows.MobRow>);
        var varI1_23: Int = 0;
        while (true) {
            if (varI1_23 >= varArr1_23.length) break;
            var m = varArr1_23[varI1_23++];
            var varArr1b_23 = m.blueprints;
            var varI1b_23: Int = 0;
            while (true) {
                if (varI1b_23 >= varArr1b_23.length) break;
                var b = varArr1b_23[varI1b_23++];
                if (b.item == k) {
                    return (b : Data.Mob_blueprints).rarity.id;
                }
            }
        }
        return null;
    }

    public static function getSkinInfo(k: String): Rows.SkinRow {
        var varArr2_34 = (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>);
        var varI2_34: Int = 0;
        while (true) {
            if (varI2_34 >= varArr2_34.length) break;
            var s = varArr2_34[varI2_34++];
            if (s.item == k) {
                return s;
            }
        }
        throw "there is no skin data for " + k;
    }

    public static function itemHasTag(it: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Data.Affix_forbiddenTags>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: Rows.ItemRowIcon; var id: String; var legendAffixes: Array<Data.Affix_forbiddenTags>; var moneyCost: Int; var name: String; var props: Rows.ItemRowProps; var synergy: Array<DynElem>; var tags: Array<Data.Affix_forbiddenTags>; var tier1: String; var tier2: String; }, tag: String): Bool {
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
            if (t.tag.id == tag) {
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
        var dinf: Module.DifficultyInfo = (cast Data.difficulty.all)[diff];
        var varArr4_64 = dinf.levelSettings;
        var varI4_64: Int = 0;
        while (true) {
            if (varI4_64 >= varArr4_64.length) break;
            var l = varArr4_64[varI4_64++];
            if (l.level == lid) {
                if (useLifeTier && l.mobLifeTier != null) {
                    return cast(l.mobLifeTier, Int);
                }
                return l.mobAtkTier;
            }
        }
        return Cdb.getMobTier("PrisonStart", diff);
    }

    public static function getExtraMobTierValue(lid: String, diff: Int, useLifeTier: Bool = false): Null<Int> {
        var dinf: Module.DifficultyInfo = (cast Data.difficulty.all)[diff];
        var varArr5_79 = dinf.levelSettings;
        var varI5_79: Int = 0;
        while (true) {
            if (varI5_79 >= varArr5_79.length) break;
            var inf = varArr5_79[varI5_79++];
            if (inf.level == lid) {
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
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind2: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var flag: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        var flag2: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var varArr6_115 = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var varI6_115: Int = 0;
        while (true) {
            if (varI6_115 >= varArr6_115.length) break;
            var i = varArr6_115[varI6_115++];
            var ii: tool.InventItem;
            ii = tool.InventItem.fromItem(i.id, null);
            if (ii._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iiKind: tool.InventItemKind;
                iiKind = ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam135):
                        enumParam = enumParam135;
                    case Active(enumParam136):
                        enumParam = enumParam136;
                    case Talisman(enumParam137):
                        enumParam = enumParam137;
                    case BagItem(enumParam138):
                        enumParam = enumParam138;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam139):
                        enumParam = enumParam139;
                    case PreciousLoot(enumParam140):
                        enumParam = enumParam140;
                    case Meta(enumParam141):
                        enumParam = enumParam141;
                    case Perk(enumParam142):
                        enumParam = enumParam142;
                    case Skin(enumParam143):
                        enumParam = enumParam143;
                    case Head(enumParam144):
                        enumParam = enumParam144;
                    case Aspect(enumParam145):
                        enumParam = enumParam145;
                    case BossRushStatueUnlock(enumParam146):
                        enumParam = enumParam146;
                }
                ii._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast ii._itemData);
            if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam147):
                            enumParam = enumParam147;
                        case Active(enumParam148):
                            enumParam = enumParam148;
                        case Talisman(enumParam149):
                            enumParam = enumParam149;
                        case BagItem(enumParam150):
                            enumParam = enumParam150;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam151):
                            enumParam = enumParam151;
                        case PreciousLoot(enumParam152):
                            enumParam = enumParam152;
                        case Meta(enumParam153):
                            enumParam = enumParam153;
                        case Perk(enumParam154):
                            enumParam = enumParam154;
                        case Skin(enumParam155):
                            enumParam = enumParam155;
                        case Head(enumParam156):
                            enumParam = enumParam156;
                        case Aspect(enumParam157):
                            enumParam = enumParam157;
                        case BossRushStatueUnlock(enumParam158):
                            enumParam = enumParam158;
                    }
                    ii._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast ii._itemData);
                flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
            } else {
                flag = true;
            }
            if (!flag) {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam159):
                            enumParam = enumParam159;
                        case Active(enumParam160):
                            enumParam = enumParam160;
                        case Talisman(enumParam161):
                            enumParam = enumParam161;
                        case BagItem(enumParam162):
                            enumParam = enumParam162;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam163):
                            enumParam = enumParam163;
                        case PreciousLoot(enumParam164):
                            enumParam = enumParam164;
                        case Meta(enumParam165):
                            enumParam = enumParam165;
                        case Perk(enumParam166):
                            enumParam = enumParam166;
                        case Skin(enumParam167):
                            enumParam = enumParam167;
                        case Head(enumParam168):
                            enumParam = enumParam168;
                        case Aspect(enumParam169):
                            enumParam = enumParam169;
                        case BossRushStatueUnlock(enumParam170):
                            enumParam = enumParam170;
                    }
                    ii._itemData = dataItem3.byId.get(enumParam);
                }
                flag2 = ii._itemData.group == 12;
            } else {
                flag2 = true;
            }
            if (flag2 && i.droppable && (!needUnlock || i.cellCost > 0)) {
                out.push(ii);
            } else {
                if (ii._itemData == null) {
                    dataItem4 = Data.item;
                    iiKind4 = ii.kind;
                    switch (iiKind4) {
                        case Weapon(enumParam171):
                            enumParam = enumParam171;
                        case Active(enumParam172):
                            enumParam = enumParam172;
                        case Talisman(enumParam173):
                            enumParam = enumParam173;
                        case BagItem(enumParam174):
                            enumParam = enumParam174;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam175):
                            enumParam = enumParam175;
                        case PreciousLoot(enumParam176):
                            enumParam = enumParam176;
                        case Meta(enumParam177):
                            enumParam = enumParam177;
                        case Perk(enumParam178):
                            enumParam = enumParam178;
                        case Skin(enumParam179):
                            enumParam = enumParam179;
                        case Head(enumParam180):
                            enumParam = enumParam180;
                        case Aspect(enumParam181):
                            enumParam = enumParam181;
                        case BossRushStatueUnlock(enumParam182):
                            enumParam = enumParam182;
                    }
                    ii._itemData = dataItem4.byId.get(enumParam);
                }
                if (ii._itemData.group == 9 && i.cellCost > 0) {
                    out.push(ii);
                }
            }
        }
        return out;
    }

    public static function getLoreRoomData(id: String): Rows.LoreRoomRow {
        if (id == null) {
            return null;
        }
        var varArr7_276 = (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>);
        var varI7_276: Int = 0;
        while (true) {
            if (varI7_276 >= varArr7_276.length) break;
            var data = varArr7_276[varI7_276++];
            if (data.room == id) {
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
