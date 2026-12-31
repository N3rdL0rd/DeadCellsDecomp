// This file has been completely decompiled.
package tool;

import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;

class InventItem implements hxbit.Serializable {
    public static var DEFAULT_TIER_IF_NULL: Int = 1;

    public static function fromItem(k: String, iLevel: Null<Int>): tool.InventItem {
        var ik: tool.InventItemKind = null;
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        if (inf == null) {
            throw "Invalid ItemKind: " + k;
        }
        if (!(inf.group != 0 && inf.group != 1 && inf.group != 2 && inf.group != 3)) {
            ik = tool.InventItemKind.Active(k);
        } else {
            if (inf.group == 8) {
                ik = tool.InventItemKind.BagItem(k);
            } else {
                if (inf.group == 10) {
                    ik = tool.InventItemKind.Consumable(k);
                } else {
                    if (inf.group == 11) {
                        ik = tool.InventItemKind.PreciousLoot(k);
                    } else {
                        if (!(inf.group != 4 && inf.group != 5 && inf.group != 6)) {
                            ik = tool.InventItemKind.Weapon(k);
                        } else {
                            if (inf.group == 7) {
                                ik = tool.InventItemKind.Talisman(k);
                            } else {
                                if (inf.group == 12) {
                                    ik = tool.InventItemKind.Perk(k);
                                } else {
                                    if (inf.group == 9) {
                                        ik = tool.InventItemKind.Meta(k);
                                    } else {
                                        if (inf.group == 13) {
                                            ik = tool.InventItemKind.Skin(k);
                                        } else {
                                            if (inf.group == 14) {
                                                ik = tool.InventItemKind.Head(k);
                                            } else {
                                                if (inf.group == 15) {
                                                    ik = tool.InventItemKind.Aspect(k);
                                                } else {
                                                    if (inf.group == 16) {
                                                        ik = tool.InventItemKind.BossRushStatueUnlock(k);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        if (ik == null) {
            throw 'Cannot convert $k(${inf.group}) into InventItem';
        }
        var i: tool.InventItem = new tool.InventItem(ik);
        if (iLevel != null) {
            i.setItemLevel(cast(iLevel, Int));
        }
        i.getItemData();
        var flag: Bool;
        if (i._itemData.tier1 == null) {
            flag = i.getItemData().tier2 != null;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            var itemData: Rows.ItemRow2 = i.getItemData();
            if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
                i.getItemData();
                var itemData2: Rows.ItemRow2;
                itemData2 = i._itemData;
                flag2 = itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        var flag3: Bool;
        if (i.hasTag("Unique")) {
            var itemData3: Rows.ItemRow2 = i.getItemData();
            if (itemData3.group != 0 && itemData3.group != 1 && itemData3.group != 2 && itemData3.group != 3) {
                i.getItemData();
                var itemData4: Rows.ItemRow2;
                itemData4 = i._itemData;
                flag3 = itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6;
            } else {
                flag3 = true;
            }
        } else {
            flag3 = false;
        }
        if (flag3 && i.canReceiveAffix("Unique")) {
            i.addAffix("Unique");
        }
        return i;
    }

    @:s public var kind: tool.InventItemKind;
    @:isVar @:s public var pairedItem(get, null): tool.InventItem;
    @:s public var posID: Int;
    @:s public var _itemLevel: Int;
    @:s public var affixes: Array<String>;
    @:s public var inactiveAffixes: Array<String>;
    @:s public var ammo(default, set): Int;

    @:extern inline function set_ammo(v: Int): Int {
        var flag: Bool;
        var flag2: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var enumParam: String;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam234):
                    enumParam = enumParam234;
                case Active(enumParam235):
                    enumParam = enumParam235;
                case Talisman(enumParam236):
                    enumParam = enumParam236;
                case BagItem(enumParam237):
                    enumParam = enumParam237;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam238):
                    enumParam = enumParam238;
                case PreciousLoot(enumParam239):
                    enumParam = enumParam239;
                case Meta(enumParam240):
                    enumParam = enumParam240;
                case Perk(enumParam241):
                    enumParam = enumParam241;
                case Skin(enumParam242):
                    enumParam = enumParam242;
                case Head(enumParam243):
                    enumParam = enumParam243;
                case Aspect(enumParam244):
                    enumParam = enumParam244;
                case BossRushStatueUnlock(enumParam245):
                    enumParam = enumParam245;
            }
            flag = enumParam != null;
                    }
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam2: String;
                var kind3: tool.InventItemKind = this.kind;
                switch (kind3) {
                    case Weapon(enumParam246):
                        enumParam2 = enumParam246;
                    case Active(enumParam247):
                        enumParam2 = enumParam247;
                    case Talisman(enumParam248):
                        enumParam2 = enumParam248;
                    case BagItem(enumParam249):
                        enumParam2 = enumParam249;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam250):
                        enumParam2 = enumParam250;
                    case PreciousLoot(enumParam251):
                        enumParam2 = enumParam251;
                    case Meta(enumParam252):
                        enumParam2 = enumParam252;
                    case Perk(enumParam253):
                        enumParam2 = enumParam253;
                    case Skin(enumParam254):
                        enumParam2 = enumParam254;
                    case Head(enumParam255):
                        enumParam2 = enumParam255;
                    case Aspect(enumParam256):
                        enumParam2 = enumParam256;
                    case BossRushStatueUnlock(enumParam257):
                        enumParam2 = enumParam257;
                }
                this._itemData = dataItem.byId.get(enumParam2);
            }
            flag2 = this._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (v < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < v) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = v;
                }
            }
            maxAmmo3 = maxAmmo2;
        } else {
            maxAmmo3 = v;
        }
        return this.ammo = maxAmmo3;
    }

    @:s public var permanentId: Int;
    @:s public var altItem: tool.InventItem;
    @:s public var overridedMoneyValue: Null<Int>;
    public var _itemData: Rows.ItemRow2;

    public dynamic function getCountdown(): { var i: Int; @:optional var max: Null<Int>; } {
        return null;
    }

    public function new(k: tool.InventItemKind) {
        this.kind = k;
        this._itemLevel = 1;
        this.posID = -1;
        this.affixes = ([] : Array<String>);
        this.inactiveAffixes = ([] : Array<String>);
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = this.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo2: Int = (flag2 && !this.hasTag("ManualAmmoRefill") ? this.getMaxAmmo() : 0);
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = this.getKindId() != null;
        }
        var flag4: Bool;
        if (flag3) {
            flag4 = this.getItemData().commonProps.ammo != null;
        } else {
            flag4 = false;
        }
        var maxAmmo3: Int;
        if (flag4) {
            var maxAmmo: Int = this.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo2 < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo < maxAmmo2) {
                    maxAmmo4 = maxAmmo;
                } else {
                    maxAmmo4 = maxAmmo2;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo2;
        }
        @:bypassAccessor this.ammo = maxAmmo3;
        var nextItemPermanentId: Int = (pr.Game.ME != null && pr.Game.ME.data != null ? pr.Game.ME.data.getNextItemPermanentId() : -1);
        this.permanentId = nextItemPermanentId;
    }

    public static function fixHealingKind(item: tool.InventItem): tool.InventItem {
        if (item != null && item.isWrongHealingKind()) {
            if (item.isSmallHealing()) {
                return item.clone(true, level.LootGen.getSmallHealingKind());
            }
            return item.clone(true, level.LootGen.getLargeHealingKind());
        }
        return item;
    }

    public static function canBeUpgraded(i: Rows.ItemRow2): Bool {
        return i.group == 0 || i.group == 1 || i.group == 3 || i.group == 4 || i.group == 5 || i.group == 6;
    }

    public function getRawItemLevel(): Int {
        return this._itemLevel;
    }

    public function getAdjustedItemLevel(): Int {
        var hero: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
        var isRichter: Bool = hero != null && Std.is(hero, en.hero.Richter);
        var itemLevel: Int = this._itemLevel;
        var n: Int = (this.hasAffix("Legendary") && !isRichter ? Std.int(cast 6) : this.getUpgradeLevel() * Std.int(cast 2));
        return itemLevel + n;
    }

    public function setItemLevel(v: Int): Int {
        this._itemLevel = v;
        return v;
    }

    public function onReload(): Void {
        for (k in this.affixes.copy()) {
            var dataAffix = Data.affix;
            var aInf: Dynamic = (cast dataAffix.byId.get(k) : Rows.AffixRow);
            if (aInf == null) {
                this.affixes.remove(k);
            }
        }
        for (k in this.inactiveAffixes.copy()) {
            var dataAffix2 = Data.affix;
            var aInf2: Dynamic = (cast dataAffix2.byId.get(k) : Rows.AffixRow);
            if (aInf2 == null) {
                this.inactiveAffixes.remove(k);
            }
        }
    }

    public function clone(keepPermanentId: Bool, newItemKind: String): tool.InventItem {
        var k: tool.InventItemKind = this.kind;
        var ni: tool.InventItem = null;
        var dataKind: String;
        var enumParam: String;
        if (newItemKind != null) {
            ni = tool.InventItem.fromItem(newItemKind, null);
            k = ni.kind;
            var niKind: tool.InventItemKind = ni.kind;
            switch (niKind) {
                case Weapon(dataKind2):
                    dataKind = dataKind2;
                case Active(dataKind2):
                    dataKind = dataKind2;
                case Talisman(dataKind2):
                    dataKind = dataKind2;
                case BagItem(dataKind2):
                    dataKind = dataKind2;
                case __D_Passive:
                    dataKind = null;
                case Consumable(dataKind2):
                    dataKind = dataKind2;
                case PreciousLoot(dataKind2):
                    dataKind = dataKind2;
                case Meta(dataKind2):
                    dataKind = dataKind2;
                case Perk(dataKind2):
                    dataKind = dataKind2;
                case Skin(dataKind2):
                    dataKind = dataKind2;
                case Head(dataKind2):
                    dataKind = dataKind2;
                case Aspect(dataKind2):
                    dataKind = dataKind2;
                case BossRushStatueUnlock(dataKind2):
                    dataKind = dataKind2;
            }
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(dataKind2):
                    dataKind = dataKind2;
                case Active(dataKind2):
                    dataKind = dataKind2;
                case Talisman(dataKind2):
                    dataKind = dataKind2;
                case BagItem(dataKind2):
                    dataKind = dataKind2;
                case __D_Passive:
                    dataKind = null;
                case Consumable(dataKind2):
                    dataKind = dataKind2;
                case PreciousLoot(dataKind2):
                    dataKind = dataKind2;
                case Meta(dataKind2):
                    dataKind = dataKind2;
                case Perk(dataKind2):
                    dataKind = dataKind2;
                case Skin(dataKind2):
                    dataKind = dataKind2;
                case Head(dataKind2):
                    dataKind = dataKind2;
                case Aspect(dataKind2):
                    dataKind = dataKind2;
                case BossRushStatueUnlock(dataKind2):
                    dataKind = dataKind2;
            }
        }
        var i: tool.InventItem = new tool.InventItem(k);
        if (keepPermanentId) {
            i.permanentId = this.permanentId;
        }
        i.posID = this.posID;
        i.setItemLevel(this._itemLevel);
        var ammo: Int = this.ammo;
        var flag: Bool;
        if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)) {
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam204):
                    enumParam = enumParam204;
                case Active(enumParam205):
                    enumParam = enumParam205;
                case Talisman(enumParam206):
                    enumParam = enumParam206;
                case BagItem(enumParam207):
                    enumParam = enumParam207;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam208):
                    enumParam = enumParam208;
                case PreciousLoot(enumParam209):
                    enumParam = enumParam209;
                case Meta(enumParam210):
                    enumParam = enumParam210;
                case Perk(enumParam211):
                    enumParam = enumParam211;
                case Skin(enumParam212):
                    enumParam = enumParam212;
                case Head(enumParam213):
                    enumParam = enumParam213;
                case Aspect(enumParam214):
                    enumParam = enumParam214;
                case BossRushStatueUnlock(enumParam215):
                    enumParam = enumParam215;
            }
            flag = enumParam != null;
        } else {
            flag = false;
        }
        var enumParam2: String;
        var flag2: Bool;
        if (flag) {
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iKind2: tool.InventItemKind;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(var68):
                        enumParam2 = var68;
                        enumParam = var68;
                    case Active(var69):
                        enumParam2 = var69;
                        enumParam = var69;
                    case Talisman(var70):
                        enumParam2 = var70;
                        enumParam = var70;
                    case BagItem(var71):
                        enumParam2 = var71;
                        enumParam = var71;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(var73):
                        enumParam2 = var73;
                        enumParam = var73;
                    case PreciousLoot(var74):
                        enumParam2 = var74;
                        enumParam = var74;
                    case Meta(var75):
                        enumParam2 = var75;
                        enumParam = var75;
                    case Perk(var76):
                        enumParam2 = var76;
                        enumParam = var76;
                    case Skin(var77):
                        enumParam2 = var77;
                        enumParam = var77;
                    case Head(var78):
                        enumParam2 = var78;
                        enumParam = var78;
                    case Aspect(var79):
                        enumParam2 = var79;
                        enumParam = var79;
                    case BossRushStatueUnlock(var80):
                        enumParam2 = var80;
                        enumParam = var80;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = i._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var ammo3: Int;
        if (flag2) {
            var maxAmmo: Int = i.getMaxAmmo();
            var maxAmmo2: Int;
            maxAmmo2 = (ammo < 0 ? 0 : (maxAmmo < ammo ? maxAmmo : ammo));
            ammo3 = maxAmmo2;
        } else {
            ammo3 = ammo;
        }
        @:bypassAccessor i.ammo = ammo3;
        if (ni != null && ni.hasAffix("Unique")) {
            i.addAffix("Unique");
        }
        var allAffixes: Array<String> = cast this.affixes.concat(cast this.inactiveAffixes);
        for (a in allAffixes) {
            var flag3: Bool;
            if (!i.canReceiveAffix(a)) {
                var flag4: Bool;
                if (this.hasAffix("Legendary")) {
                    if (this._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = this.kind;
                        switch (kind3) {
                            case Weapon(enumParam216):
                                enumParam2 = enumParam216;
                            case Active(enumParam217):
                                enumParam2 = enumParam217;
                            case Talisman(enumParam218):
                                enumParam2 = enumParam218;
                            case BagItem(enumParam219):
                                enumParam2 = enumParam219;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam220):
                                enumParam2 = enumParam220;
                            case PreciousLoot(enumParam221):
                                enumParam2 = enumParam221;
                            case Meta(enumParam222):
                                enumParam2 = enumParam222;
                            case Perk(enumParam223):
                                enumParam2 = enumParam223;
                            case Skin(enumParam224):
                                enumParam2 = enumParam224;
                            case Head(enumParam225):
                                enumParam2 = enumParam225;
                            case Aspect(enumParam226):
                                enumParam2 = enumParam226;
                            case BossRushStatueUnlock(enumParam227):
                                enumParam2 = enumParam227;
                        }
                        this._itemData = dataItem2.byId.get(enumParam2);
                    }
                    var list: Array<{ var affix: String; }>;
                    list = ([] : Array<{ var affix: String; }>);
                    for (legendAffixe in this._itemData.legendAffixes) {
                        enumParam2 = a;
                        if (legendAffixe.affix == a) {
                            list.push(legendAffixe);
                        }
                    }
                    flag4 = list.length > 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem3 = Data.item;
                        var iKind3: tool.InventItemKind;
                        iKind3 = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam228):
                                enumParam2 = enumParam228;
                            case Active(enumParam229):
                                enumParam2 = enumParam229;
                            case Talisman(enumParam230):
                                enumParam2 = enumParam230;
                            case BagItem(enumParam231):
                                enumParam2 = enumParam231;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam232):
                                enumParam2 = enumParam232;
                            case PreciousLoot(enumParam233):
                                enumParam2 = enumParam233;
                            case Meta(enumParam234):
                                enumParam2 = enumParam234;
                            case Perk(enumParam235):
                                enumParam2 = enumParam235;
                            case Skin(enumParam236):
                                enumParam2 = enumParam236;
                            case Head(enumParam237):
                                enumParam2 = enumParam237;
                            case Aspect(enumParam238):
                                enumParam2 = enumParam238;
                            case BossRushStatueUnlock(enumParam239):
                                enumParam2 = enumParam239;
                        }
                        i._itemData = dataItem3.byId.get(enumParam2);
                    }
                    var list2: Array<{ var affix: String; }>;
                    list2 = ([] : Array<{ var affix: String; }>);
                    for (legendAffixe2 in i._itemData.legendAffixes) {
                        enumParam2 = a;
                        if (legendAffixe2.affix == a) {
                            list2.push(legendAffixe2);
                        }
                    }
                    flag3 = list2.length > 0;
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            if (flag3) {
                i.affixes.push(a);
            } else {
                i.inactiveAffixes.push(a);
            }
        }
        return i;
    }

    public function get_pairedItem(): tool.InventItem {
        return this.pairedItem;
    }

    public function setPairedItem(value: tool.InventItem): tool.InventItem {
        this.pairedItem = value;
        return value;
    }

    public function createPairedItem(): tool.InventItem {
        if (this.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = tool.InventItem.fromItem(this.getItemData().commonProps.item, null);
            this.setPairedItem(otherItem);
            otherItem.setPairedItem(this);
            return otherItem;
        }
        return null;
    }

    public function getAffixSimilarityRatio(i: tool.InventItem): Float {
        var total: Int = 0;
        var ident: Int = 0;
        for (k in this.affixes) {
            if ((cast Data.affix.byId.get(k) : Rows.AffixRow).group != 2 && (cast Data.affix.byId.get(k) : Rows.AffixRow).group != 3) {
                continue;
            }
            if (i.hasAffix(k)) {
                ident++;
            }
            total++;
        }
        var value: Float = ident / total;
        var r: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
        return r;
    }

    public function getRandomTierAffixCount(): Int {
        if (this.getItemData().group != 7) {
            return 0;
        }
        if (this.getAdjustedItemLevel() <= 1) {
            return 0;
        }
        var value: Float = this.getAdjustedItemLevel() / 3.0;
        if (value >= 0.0) {
            return Std.int(value);
        }
        var value2: Int = Std.int(value);
        return (value == value2 ? value2 : value2 - 1);
    }

    public function getMiscAffixCount(): Int {
        if (this.getAdjustedItemLevel() <= 1) {
            return (this.getItemData().group == 7 ? 1 : 0);
        }
        var value: Float = (this.getAdjustedItemLevel() + 1) / 3.0;
        if (value >= 0.0) {
            return Std.int(value);
        }
        var value2: Int = Std.int(value);
        return (value == value2 ? value2 : value2 - 1);
    }

    public function getStatBonusCount(): Int {
        if (this.getItemData().group == 7) {
            if (this.getAdjustedItemLevel() <= 1) {
                return 0;
            }
            var value: Float = (this.getAdjustedItemLevel() - 1) / 3.0;
            if (value >= 0.0) {
                return Std.int(value);
            }
            var value2: Int = Std.int(value);
            return (value == value2 ? value2 : value2 - 1);
        }
        if (this.getAdjustedItemLevel() <= 1) {
            return 0;
        }
        var value3: Float = this.getAdjustedItemLevel() / 3.0;
        var value4: Int;
        if (value3 >= 0.0) {
            value4 = Std.int(value3);
        } else {
            var value5: Int;
            value5 = Std.int(value3);
            value4 = (value3 == value5 ? value5 : value5 - 1);
        }
        var value6: Float = (this.getAdjustedItemLevel() - 1) / 3.0;
        var value7: Int;
        if (value6 >= 0.0) {
            value7 = Std.int(value6);
        } else {
            var value8: Int;
            value8 = Std.int(value6);
            value7 = (value6 == value8 ? value8 : value8 - 1);
        }
        return value4 + value7;
    }

    public function getDamageBonus(): Float {
        if (!this.hasDamageBonus()) {
            return 0.0;
        }
        var ratio: Float = (this.getAdjustedItemLevel() - 1) / (Std.int(cast 19) - 1);
        var scrollCompensation: Float = 0.75 * ratio;
        return this.getStatBonusCount() * 0.25 + scrollCompensation;
    }

    public function canBeForged(): Bool {
        return this.canReceiveAffix("QualityUp");
    }

    public function getForgeRerollCost(): Int {
        if (pr.Game.ME.isTraining()) {
            return 0;
        }
        if (pr.Game.ME.isBossRush()) {
            return Std.int(cast 200);
        }
        var round: Int = Std.int(cast 10);
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("ForgeRerollCost"));
        var values: Array<Float> = (info == null ? null : info.value0);
        var ratio: Float = values[this.hasAffix("Legendary") ? 4 : this.getUpgradeLevel()];
        var n: Int = 0;
        var affixesLength: Int = this.affixes.length;
        for (i in 0...affixesLength) {
            if (this.affixes[i] == "Rerolled") {
                n++;
            }
        }
        var count: Int = 1 + n;
        var defaultPriceWithoutAffixes: Int = this.getDefaultPriceWithoutAffixes();
        var log: Float = Math.log(1.0 + count * ratio);
        return Math.floor(defaultPriceWithoutAffixes * log / round) * round;
    }

    public function getForgeRefineCost(): Int {
        if (pr.Game.ME.isTraining()) {
            return 0;
        }
        if (pr.Game.ME.isBossRush()) {
            return Std.int(cast 800);
        }
        var round: Int = Std.int(cast 10);
        var defaultPriceWithAffixes: Int = this.getDefaultPriceWithAffixes();
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("ForgeRefineCost"));
        var defaultPriceWithAffixes2: Float = defaultPriceWithAffixes;
        var values: Array<Float> = (info == null ? null : info.value0);
        return Math.floor(defaultPriceWithAffixes2 * values[this.getUpgradeLevel()] / round) * round;
    }

    public function getUpgradeLevel(): Int {
        var result: Int = 0;
        var affixesLength: Int = this.affixes.length;
        for (i in 0...affixesLength) {
            if (this.affixes[i] == "QualityUp") {
                result++;
            }
        }
        return result;
    }

    public function getDamageReduction(): Float {
        if (!this.hasDamageReduction()) {
            return 0.0;
        }
        var statBonusCount: Int = this.getStatBonusCount();
        return statBonusCount * (this.getItemData().group == 7 ? 0.05 : 0.01);
    }

    public function hasLevels(): Bool {
        if (!this.hasDamageBonus() && !this.hasDamageReduction()) {
            return tool.InventItem.canBeUpgraded(this.getItemData());
        }
        return true;
    }

    public function hasDamageBonus(): Bool {
        if (!this.hasAffix("DefensiveItem") && !this.hasTag("NoDamage") && !this.hasTag("NegligibleDamage")) {
            this.getItemData();
        } else {
            return false;
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2: Rows.ItemRow2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        if (!flag) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.group == 7;
    }

    public function hasDamageReduction(): Bool {
        if (!this.hasAffix("DefensiveItem")) {
            if (!this.hasDamageBonus()) {
                this.getItemData();
            } else {
                return false;
            }
            var itemData: Rows.ItemRow2 = this._itemData;
            var flag: Bool;
            if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                this.getItemData();
                var itemData2: Rows.ItemRow2;
                itemData2 = this._itemData;
                flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
            } else {
                flag = true;
            }
            if (!flag) {
                this.getItemData();
            } else {
                return true;
            }
            return this._itemData.group == 7;
        }
        return true;
    }

    public function refillAmmo(): Void {
        var maxAmmo: Int = this.getMaxAmmo();
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = this.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo3: Int;
        if (flag2) {
            var maxAmmo2: Int = this.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    maxAmmo4 = maxAmmo2;
                } else {
                    maxAmmo4 = maxAmmo;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo;
        }
        @:bypassAccessor this.ammo = maxAmmo3;
        HUD.ME.updateAmmo(this);
    }

    public function getMaxAmmo(): Int {
        var flag: Bool;
        if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)) {
            flag = this.getKindId() != null;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return 0;
        }
        var commonPropsAmmo: Int = cast(this.getItemData().commonProps.ammo, Int);
        var power: Null<Int>;
        if (this.hasTag("LimitedAmmo") && !this.hasTag("NoAmmoPerk") && !this.hasTag("VeryFewAmmo")) {
            var hero: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
            if (hero != null) {
                var hero2: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
                if (hero2.inventory.hasItem("P_Ammo")) {
                    power = (cast Data.item.byId.get("P_Ammo") : Rows.ItemRow2).props.power;
                } else {
                    power = 1;
                }
            } else {
                power = 1;
            }
        } else {
            power = 1;
        }
        var n: Int = commonPropsAmmo * cast(power, Int);
        var n2: Int;
        if (this.hasTag("LimitedAmmo") && !this.hasTag("NoAmmoPerk") && this.hasTag("VeryFewAmmo")) {
            var hero3: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
            if (hero3 != null) {
                var hero4: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
                if (hero4.inventory.hasItem("P_Ammo")) {
                    n2 = 1;
                } else {
                    n2 = 0;
                }
            } else {
                n2 = 0;
            }
        } else {
            n2 = 0;
        }
        var n3: Int = n + n2;
        var power2: Null<Int> = (this.hasAffix("ExtraAmmo") ? (cast Data.affix.byId.get("ExtraAmmo") : Rows.AffixRow).props.power : 0);
        var n4: Int = n3 + cast(power2, Int);
        var power3: Null<Int> = (this.hasAffix("ExtraAmmoFew") ? (cast Data.affix.byId.get("ExtraAmmoFew") : Rows.AffixRow).props.power : 0);
        var value: Float = n4 + cast(power3, Int);
        return Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
    }

    public function restoreAmmoOnReload(level: pr.Level): Void {
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = this.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2 || this.hasTag("ManualAmmoRefill")) {
            return;
        }
        var n: Int = this.getMaxAmmo();
        var inlineL41: Array<en.loot.Ammo> = pr.Level.inlineL41(level.entitiesByClass, 60619);
        for (e in inlineL41) {
            if (e.item == this) {
                n--;
            }
        }
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = this.getKindId() != null;
        }
        var flag4: Bool;
        if (flag3) {
            flag4 = this.getItemData().commonProps.ammo != null;
        } else {
            flag4 = false;
        }
        var ammo: Int;
        if (flag4) {
            var maxAmmo: Int = this.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor this.ammo = ammo;
    }

    public function canBeSold(useMeta: Null<Bool> = true): Bool {
        var itemData: Rows.ItemRow2 = this.getItemData();
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2: Rows.ItemRow2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (!flag2 && !this.isSmallHealing() && !this.isLargeHealing()) {
            var kind5: tool.InventItemKind = this.kind;
            flag3 = switch (kind5) {
                case Consumable("FlaskRefill"):
                    true;
                default:
                    false;
            };
        } else {
            flag3 = true;
        }
        if (flag3 && this.getSellValue(useMeta) > 0) {
            return !this.hasAffix("CantBeSold");
        }
        return false;
    }

    public function getSellValue(useMeta: Null<Bool> = true): Int {
        if (!cast(useMeta, Bool) || Main.ME == null || Main.ME.user == null) {
            return Const.prettifyPrice(this.getDefaultPriceWithAffixes() * cast((cast Data.item.byId.get("Recycling2") : Rows.ItemRow2).props.prct, Float));
        }
        var recycleCount: Int = (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numRecycling >= 0) ? pr.Game.ME.data.cgData.numRecycling :
Main.ME.user.itemMeta.getRecycleCount();
        if (recycleCount > 0 && this.hasAffix("StartItem")) {
            return 1;
        }
        var defaultPriceWithAffixes: Float = this.getDefaultPriceWithAffixes();
        var value: Null<Float> = recycleCount == 2 ?
(cast Data.item.byId.get("Recycling2") : Rows.ItemRow2).props.prct : (recycleCount == 1 ?
(cast Data.item.byId.get("Recycling1") : Rows.ItemRow2).props.prct : cast 0);
        var value2: Float = cast(value, Float);
        defaultPriceWithAffixes *= value2;
        return Const.prettifyPrice(defaultPriceWithAffixes);
    }

    public function canReceiveAffixes(): Bool {
        var itemData: Rows.ItemRow2 = this.getItemData();
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2: Rows.ItemRow2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        if (flag2) {
            return !this.hasTag("NoAffix");
        }
        return false;
    }

    public function canReceiveAffix(k: String): Bool {
        var get2: Rows.AffixRow;
        var commonProps: Rows.AffixRowCommonProps;
        var get3: Rows.AffixRow;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        if (k == null || !this.canReceiveAffixes()) return false;
        var aInf: Rows.AffixRow = Data.affix.byId.get(k);
        if (!aInf.allowStacking && this.hasAffix(k)) {
            return false;
        }
        var countDamageAffixes: Int = 0;
        var fa: { var affix: String; } = null;
        for (fa2 in aInf.forbiddenAffixes) {
            fa = fa2;
            if (this.hasAffix(fa.affix)) {
                return false;
            }
        }
        var k1_2: String;
        for (k in this.affixes) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
            var byId: haxe.ds.StringMap<Dynamic> = dataAffix.byId;
            get2 = dataAffix.byId.get(k);
            commonProps = get2.commonProps;
            if (cast(get2.commonProps.isDmgAffix, Bool)) {
                countDamageAffixes++;
            }
            var affixById: haxe.ds.StringMap<Dynamic> = Data.affix.byId;
            k1_2 = k;
            get3 = affixById.get(k);
            for (fa in get3.forbiddenAffixes) {
                k1_2 = fa.affix;
                if (k1_2 == aInf.id) {
                    return false;
                }
            }
        }
        if (aInf.bonusItem != null) {
            for (i in aInf.bonusItem) {
                if (i.item == this.getKindId()) {
                    return true;
                }
            }
        }
        if (aInf.itemRestriction != null) {
            var aInfItemRestriction: Int = cast(aInf.itemRestriction, Int);
            switch (aInfItemRestriction) {
                case 0:
                    itemData = this.getItemData();
                    if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                        return false;
                    }
                case 1:
                    itemData2 = this.getItemData();
                    if (itemData2.group != 0 && itemData2.group != 1 && itemData2.group != 2 && itemData2.group != 3) {
                        return false;
                    }
                case 2:
                    itemData3 = this.getItemData();
                    var flag: Bool;
                    if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
                        itemData4 = this.getItemData();
                        flag = !(itemData4.group == 0 || itemData4.group == 1 || itemData4.group == 2 || itemData4.group == 3);
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        return false;
                    }
                case 3:
                    if (this.getItemData().group != 7) {
                        return false;
                    }
            }
        }
        var enumParam: String = "Legendary";
        if (k == "Legendary") {
            if (!this.canBeSold(false)) {
                return false;
            }
            itemData5 = this.getItemData();
            var flag2: Bool;
            if (itemData5.group != 4 && itemData5.group != 5 && itemData5.group != 6) {
                itemData6 = this.getItemData();
                flag2 = !(itemData6.group == 0 || itemData6.group == 1 || itemData6.group == 2 || itemData6.group == 3);
            } else {
                flag2 = false;
            }
            if (flag2) {
                return false;
            }
        }
        for (i in aInf.forbiddenItem) {
            if (i.item == this.getKindId()) {
                return false;
            }
        }
        var t: { var tag: String; } = null;
        for (t2 in (cast aInf.forbiddenTags : Array<{ var tag: String; }>)) {
            t = t2;
            if (this.hasTag(t.tag)) {
                return false;
            }
        }
        for (t in aInf.requiredTags) {
            if (!this.hasTag(t.tag)) {
                return false;
            }
        }
        if (cast(aInf.commonProps.isDmgAffix, Bool) && countDamageAffixes >= Std.int(cast 2)) {
            return false;
        }
        return true;
    }

    public function hasTag(k: String): Bool {
        var inf: Rows.ItemRow2 = this.getItemData();
        if (inf == null) {
            return false;
        }
        var tags: Array<{ var tag: String; }> = inf.tags;
        var tagIndex: Int = 0;
        while (tagIndex < tags.length) {
            if (tags[tagIndex++].tag == k) {
                return true;
            }
        }
        return false;
    }

    public function removeAllAffixes(k: String): Void {
        var i: Int = 0;
        while (i < this.affixes.length) {
            var affixe: String;
            affixe = this.affixes[i];
            if (affixe == k) {
                this.affixes.splice(i, 1);
            } else {
                i++;
            }
        }
        i = 0;
        while (i < this.inactiveAffixes.length) {
            var inactiveAffixe: String;
            inactiveAffixe = this.inactiveAffixes[i];
            if (inactiveAffixe == k) {
                this.inactiveAffixes.splice(i, 1);
            } else {
                i++;
            }
        }
    }

    public function removeOneAffix(k: String): Void {
        var i: Int = 0;
        while (i < this.affixes.length) {
            if (this.affixes[i] == k) {
                this.affixes.splice(i, 1);
                return;
            }
            i++;
        }
        i = 0;
        while (i < this.inactiveAffixes.length) {
            if (this.inactiveAffixes[i] == k) {
                this.inactiveAffixes.splice(i, 1);
                return;
            }
            i++;
        }
    }

    public function addAffix(k: String, ignoreChecks: Bool = false): tool.InventItem {
        if (k == null) {
            tool.log.LogUtils.logError('Illegal affix $k on ${Std.string(this)}', cast { fileName: "src/tool/InventItem.hx", lineNumber: 488, className: "tool.InventItem", methodName: "addAffix" });
            return this;
        }
        if (!ignoreChecks && !this.canReceiveAffix(k)) {
            tool.log.LogUtils.logWarning('Tried to add illegal affix $k on ${Std.string(this)}', cast { fileName: "src/tool/InventItem.hx", lineNumber: 493, className: "tool.InventItem", methodName: "addAffix" });
            return this;
        }
        this.affixes.push(k);
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = this.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2 && !this.hasTag("ManualAmmoRefill")) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                flag3 = this.getKindId() != null;
            }
            var flag4: Bool;
            if (flag3) {
                flag4 = this.getItemData().commonProps.ammo != null;
            } else {
                flag4 = false;
            }
            var maxAmmo3: Int;
            if (flag4) {
                var maxAmmo2: Int;
                maxAmmo2 = this.getMaxAmmo();
                var maxAmmo4: Int;
                if (maxAmmo < 0) {
                    maxAmmo4 = 0;
                } else {
                    if (maxAmmo2 < maxAmmo) {
                        maxAmmo4 = maxAmmo2;
                    } else {
                        maxAmmo4 = maxAmmo;
                    }
                }
                maxAmmo3 = maxAmmo4;
            } else {
                maxAmmo3 = maxAmmo;
            }
            @:bypassAccessor this.ammo = maxAmmo3;
        }
        if (this.get_pairedItem() != null && cast((cast Data.affix.byId.get(k) : Rows.AffixRow).commonProps.syncBetweenPairedItems, Bool)) {
            var pairedItem: tool.InventItem = this.get_pairedItem();
            var n: Int = 0;
            var affixesLength: Int = pairedItem.affixes.length;
            for (i in 0...affixesLength) {
                if (pairedItem.affixes[i] == k) {
                    n++;
                }
            }
            var n2: Int = 0;
            var affixesLength2: Int = this.affixes.length;
            for (i2 in 0...affixesLength2) {
                if (this.affixes[i2] == k) {
                    n2++;
                }
            }
            flag3 = n < n2;
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.get_pairedItem().addAffix(k, ignoreChecks);
        }
        return this;
    }

    public function addInactiveAffix(k: String): Void {
        var flag: Bool;
        if (!this.hasAffix(k)) {
            var n: Int = -1;
            var n2: Int = -1;
            for (inactiveAffixe in this.inactiveAffixes) {
                n2++;
                if (inactiveAffixe == k) {
                    n = n2;
                    break;
                }
            }
            flag = n >= 0;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        this.inactiveAffixes.push(k);
    }

    public function clearAffixes(): Void {
        this.affixes = ([] : Array<String>);
        this.inactiveAffixes = ([] : Array<String>);
    }

    public function hasAffix(k: String): Bool {
        return this.affixes.indexOf(k, null) != -1;
    }

    public function authorizeDoublons(): Bool {
        if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.authorizeDoublons || this.hasAffix("Legendary") || this.hasTag("IgnoreDoubleItemRestriction")) {
            return !this.hasTag("Unique");
        }
        return false;
    }

    public function isUsefulFor(h: en.Hero): Bool {
        return h.isItemUseful(this);
    }

    public function isHealing(): Bool {
        if (!this.isSmallHealing()) {
            return this.isLargeHealing();
        }
        return true;
    }

    public function isHealingOrFlask(): Bool {
        var enumParam: String;
        if (!this.isHealing()) {
            enumParam = this.getKindId();
        } else {
            return true;
        }
        return enumParam == "FlaskRefill";
    }

    public function isSmallHealing(): Bool {
        return this.hasTag("SmallHealConsumable");
    }

    public function isLargeHealing(): Bool {
        return this.hasTag("LargeHealConsumable");
    }

    public function isWrongHealingKind(): Bool {
        if (this.isHealing()) {
            var options: Options = (Main.ME == null ? null : Main.ME.options);
            if (options != null && Main.ME.options.get_foodKindEnum() != FoodKind.Random) {
                var enumParam: String;
                var flag: Bool;
                if (this.isSmallHealing()) {
                    var smallHealingKind: String;
                    smallHealingKind = level.LootGen.getSmallHealingKind();
                    flag = smallHealingKind != this.getKindId();
                } else {
                    flag = false;
                }
                if (!flag) {
                    var largeHealingKind: String;
                    if (this.isLargeHealing()) {
                        largeHealingKind = level.LootGen.getLargeHealingKind();
                        enumParam = this.getKindId();
                    } else {
                        return false;
                    }
                    return largeHealingKind != enumParam;
                }
                return true;
            }
        }
        return false;
    }

    public function toString(): String {
        var str: String = "(#" + this.permanentId + ") ";
        var str2: String;
        if (this.posID != -1) {
            var itemData: Rows.ItemRow2 = this.getItemData();
            str2 = (itemData.group != 4 && itemData.group != 5 && itemData.group != 6 ? "Ski" : "Wea") + this.posID + "-";
        } else {
            str2 = "";
        }
        var str3: String = str + str2;
        var kind6: tool.InventItemKind = this.kind;
        var enumParam2: String;
        switch (kind6) {
            case Weapon(enumParam206):
                enumParam2 = enumParam206;
            case Active(enumParam207):
                enumParam2 = enumParam207;
            case Talisman(enumParam208):
                enumParam2 = enumParam208;
            case BagItem(enumParam209):
                enumParam2 = enumParam209;
            case __D_Passive:
                enumParam2 = "";
            case Consumable(enumParam210):
                enumParam2 = enumParam210;
            case PreciousLoot(enumParam211):
                enumParam2 = enumParam211;
            case Meta(enumParam212):
                enumParam2 = enumParam212;
            case Perk(enumParam213):
                enumParam2 = enumParam213;
            case Skin(enumParam214):
                enumParam2 = enumParam214;
            case Head(enumParam215):
                enumParam2 = enumParam215;
            case Aspect(enumParam216):
                enumParam2 = enumParam216;
            case BossRushStatueUnlock(enumParam217):
                enumParam2 = enumParam217;
        }
        var str4: String = str3 + enumParam2;
        var enumParam3: String;
        var itemData2: Rows.ItemRow2 = this.getItemData();
        var flag: Bool;
        if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
            var itemData3: Rows.ItemRow2 = this.getItemData();
            flag = itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        if (flag2) {
            enumParam3 = "-" + this.getNameSuffix();
        } else {
            enumParam3 = "";
        }
        var str5: String = str4 + enumParam3;
        if (this.affixes.length > 0) {
            enumParam3 = "<" + this.affixes.join(",");
            enumParam3 = enumParam3 + ">";
        } else {
            enumParam3 = "";
        }
        var str6: String = str5 + enumParam3;
        var kind9: tool.InventItemKind = this.kind;
        var str7: String;
        var prettifyPrice: Int;
        switch (kind9) {
            case PreciousLoot(k):
                var kind4: tool.InventItemKind = this.kind;
                switch (kind4) {
                    case PreciousLoot(_):
                        prettifyPrice = Const.prettifyPrice(cast(this.getItemData().props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                str7 = " val=" + prettifyPrice + " gold";
            default:
                str7 = "";
        }
        return str6 + str7;
    }

    public function getActiveCooldown(brutalityTier: Int, tacticTier: Int, survivalTier: Int): Float {
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
            return 0.0;
        }
        var castCD2: Float = this.getItemData().castCD;
        var value: Float;
        if (!this.isGroup(1)) {
            var hero: en.Hero = pr.Game.ME != null ? pr.Game.ME.hero : null;
            if (hero != null) {
                var hero2: en.Hero = pr.Game.ME != null ? pr.Game.ME.hero : null;
                if (hero2.inventory.hasItem("P_Cooldown")) {
                    value = 1.0 - 0.8 * (20.0 < tacticTier ? 1.0 : Math.pow(tacticTier / (cast 20.0), 0.33));
                } else {
                    value = 1.0;
                }
            } else {
                value = 1.0;
            }
        } else {
            value = 1.0;
        }
        castCD2 = castCD2 * value;
        var value2: Float;
        if (this.isGroup(1)) {
            var hero3: en.Hero = pr.Game.ME != null ? pr.Game.ME.hero : null;
            if (hero3 != null) {
                var hero4: en.Hero = pr.Game.ME != null ? pr.Game.ME.hero : null;
                if (hero4.inventory.hasItem("P_CooldownGrenade")) {
                    value2 = 1.0 - 0.8 * (20.0 < brutalityTier ? 1.0 : Math.pow(brutalityTier / (cast 20.0), 0.33));
                } else {
                    value2 = 1.0;
                }
            } else {
                value2 = 1.0;
            }
        } else {
            value2 = 1.0;
        }
        castCD2 = castCD2 * value2;
        return castCD2;
    }

    public function getHeartsCost(): Int {
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
            return 0;
        }
        return Std.int(this.getItemData().castCD / 3.0);
    }

    public function getGameplayDesc(extraTier: Null<Int> = 0): String {
        var kind2: tool.InventItemKind = this.kind;
        var enumParam: String;
        var langT12: String;
        var enumParam2: String;
        switch (kind2) {
            case Weapon(_):
                var langT: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem = Data.item;
                    var kind3: tool.InventItemKind;
                    var kind3 = this.kind;
                    var enumParam:String;
                    switch (kind3) {
                        case Weapon(enumParam366):
                            enumParam = enumParam366;
                        case Active(enumParam367):
                            enumParam = enumParam367;
                        case Talisman(enumParam368):
                            enumParam = enumParam368;
                        case BagItem(enumParam369):
                            enumParam = enumParam369;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam370):
                            enumParam = enumParam370;
                        case PreciousLoot(enumParam371):
                            enumParam = enumParam371;
                        case Meta(enumParam372):
                            enumParam = enumParam372;
                        case Perk(enumParam373):
                            enumParam = enumParam373;
                        case Skin(enumParam374):
                            enumParam = enumParam374;
                        case Head(enumParam375):
                            enumParam = enumParam375;
                        case Aspect(enumParam376):
                            enumParam = enumParam376;
                        case BossRushStatueUnlock(enumParam377):
                            enumParam = enumParam377;
                    }
                    this._itemData = dataItem.byId.get(enumParam);
                }
                langT12 = langT.get(this._itemData.gameplayDesc, null);
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem2 = Data.item;
                    var kind4: tool.InventItemKind;
                    var kind4 = this.kind;
                    var enumParam2:String;
                    switch (kind4) {
                        case Weapon(enumParam378):
                            enumParam2 = enumParam378;
                        case Active(enumParam379):
                            enumParam2 = enumParam379;
                        case Talisman(enumParam380):
                            enumParam2 = enumParam380;
                        case BagItem(enumParam381):
                            enumParam2 = enumParam381;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam382):
                            enumParam2 = enumParam382;
                        case PreciousLoot(enumParam383):
                            enumParam2 = enumParam383;
                        case Meta(enumParam384):
                            enumParam2 = enumParam384;
                        case Perk(enumParam385):
                            enumParam2 = enumParam385;
                        case Skin(enumParam386):
                            enumParam2 = enumParam386;
                        case Head(enumParam387):
                            enumParam2 = enumParam387;
                        case Aspect(enumParam388):
                            enumParam2 = enumParam388;
                        case BossRushStatueUnlock(enumParam389):
                            enumParam2 = enumParam389;
                    }
                    this._itemData = dataItem2.byId.get(enumParam2);
                }
                langT12 = langT2.get(this._itemData.gameplayDesc, null);
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem3 = Data.item;
                    var kind5: tool.InventItemKind;
                    var kind5 = this.kind;
                    var enumParam2:String;
                    switch (kind5) {
                        case Weapon(enumParam390):
                            enumParam2 = enumParam390;
                        case Active(enumParam391):
                            enumParam2 = enumParam391;
                        case Talisman(enumParam392):
                            enumParam2 = enumParam392;
                        case BagItem(enumParam393):
                            enumParam2 = enumParam393;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam394):
                            enumParam2 = enumParam394;
                        case PreciousLoot(enumParam395):
                            enumParam2 = enumParam395;
                        case Meta(enumParam396):
                            enumParam2 = enumParam396;
                        case Perk(enumParam397):
                            enumParam2 = enumParam397;
                        case Skin(enumParam398):
                            enumParam2 = enumParam398;
                        case Head(enumParam399):
                            enumParam2 = enumParam399;
                        case Aspect(enumParam400):
                            enumParam2 = enumParam400;
                        case BossRushStatueUnlock(enumParam401):
                            enumParam2 = enumParam401;
                    }
                    this._itemData = dataItem3.byId.get(enumParam2);
                }
                langT12 = langT3.get(this._itemData.gameplayDesc, null);
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem4 = Data.item;
                    var kind6: tool.InventItemKind;
                    var kind6 = this.kind;
                    var enumParam2:String;
                    switch (kind6) {
                        case Weapon(enumParam402):
                            enumParam2 = enumParam402;
                        case Active(enumParam403):
                            enumParam2 = enumParam403;
                        case Talisman(enumParam404):
                            enumParam2 = enumParam404;
                        case BagItem(enumParam405):
                            enumParam2 = enumParam405;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam406):
                            enumParam2 = enumParam406;
                        case PreciousLoot(enumParam407):
                            enumParam2 = enumParam407;
                        case Meta(enumParam408):
                            enumParam2 = enumParam408;
                        case Perk(enumParam409):
                            enumParam2 = enumParam409;
                        case Skin(enumParam410):
                            enumParam2 = enumParam410;
                        case Head(enumParam411):
                            enumParam2 = enumParam411;
                        case Aspect(enumParam412):
                            enumParam2 = enumParam412;
                        case BossRushStatueUnlock(enumParam413):
                            enumParam2 = enumParam413;
                    }
                    this._itemData = dataItem4.byId.get(enumParam2);
                }
                langT12 = langT4.get(this._itemData.gameplayDesc, null);
            case __D_Passive:
                langT12 = null;
            case Consumable(_):
                var langT5: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem5 = Data.item;
                    var kind7: tool.InventItemKind;
                    var kind7 = this.kind;
                    var enumParam2:String;
                    switch (kind7) {
                        case Weapon(enumParam414):
                            enumParam2 = enumParam414;
                        case Active(enumParam415):
                            enumParam2 = enumParam415;
                        case Talisman(enumParam416):
                            enumParam2 = enumParam416;
                        case BagItem(enumParam417):
                            enumParam2 = enumParam417;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam418):
                            enumParam2 = enumParam418;
                        case PreciousLoot(enumParam419):
                            enumParam2 = enumParam419;
                        case Meta(enumParam420):
                            enumParam2 = enumParam420;
                        case Perk(enumParam421):
                            enumParam2 = enumParam421;
                        case Skin(enumParam422):
                            enumParam2 = enumParam422;
                        case Head(enumParam423):
                            enumParam2 = enumParam423;
                        case Aspect(enumParam424):
                            enumParam2 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            enumParam2 = enumParam425;
                    }
                    this._itemData = dataItem5.byId.get(enumParam2);
                }
                langT12 = langT5.get(this._itemData.gameplayDesc, null);
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem6 = Data.item;
                    var kind8: tool.InventItemKind;
                    var kind8 = this.kind;
                    var enumParam2:String;
                    switch (kind8) {
                        case Weapon(enumParam426):
                            enumParam2 = enumParam426;
                        case Active(enumParam427):
                            enumParam2 = enumParam427;
                        case Talisman(enumParam428):
                            enumParam2 = enumParam428;
                        case BagItem(enumParam429):
                            enumParam2 = enumParam429;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam430):
                            enumParam2 = enumParam430;
                        case PreciousLoot(enumParam431):
                            enumParam2 = enumParam431;
                        case Meta(enumParam432):
                            enumParam2 = enumParam432;
                        case Perk(enumParam433):
                            enumParam2 = enumParam433;
                        case Skin(enumParam434):
                            enumParam2 = enumParam434;
                        case Head(enumParam435):
                            enumParam2 = enumParam435;
                        case Aspect(enumParam436):
                            enumParam2 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            enumParam2 = enumParam437;
                    }
                    this._itemData = dataItem6.byId.get(enumParam2);
                }
                langT12 = langT6.get(this._itemData.gameplayDesc, null);
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem7 = Data.item;
                    var kind9: tool.InventItemKind;
                    var kind9 = this.kind;
                    var enumParam2:String;
                    switch (kind9) {
                        case Weapon(enumParam438):
                            enumParam2 = enumParam438;
                        case Active(enumParam439):
                            enumParam2 = enumParam439;
                        case Talisman(enumParam440):
                            enumParam2 = enumParam440;
                        case BagItem(enumParam441):
                            enumParam2 = enumParam441;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam442):
                            enumParam2 = enumParam442;
                        case PreciousLoot(enumParam443):
                            enumParam2 = enumParam443;
                        case Meta(enumParam444):
                            enumParam2 = enumParam444;
                        case Perk(enumParam445):
                            enumParam2 = enumParam445;
                        case Skin(enumParam446):
                            enumParam2 = enumParam446;
                        case Head(enumParam447):
                            enumParam2 = enumParam447;
                        case Aspect(enumParam448):
                            enumParam2 = enumParam448;
                        case BossRushStatueUnlock(enumParam449):
                            enumParam2 = enumParam449;
                    }
                    this._itemData = dataItem7.byId.get(enumParam2);
                }
                langT12 = langT7.get(this._itemData.gameplayDesc, null);
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem8 = Data.item;
                    var kind10: tool.InventItemKind;
                    var kind10 = this.kind;
                    var enumParam2:String;
                    switch (kind10) {
                        case Weapon(enumParam450):
                            enumParam2 = enumParam450;
                        case Active(enumParam451):
                            enumParam2 = enumParam451;
                        case Talisman(enumParam452):
                            enumParam2 = enumParam452;
                        case BagItem(enumParam453):
                            enumParam2 = enumParam453;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam454):
                            enumParam2 = enumParam454;
                        case PreciousLoot(enumParam455):
                            enumParam2 = enumParam455;
                        case Meta(enumParam456):
                            enumParam2 = enumParam456;
                        case Perk(enumParam457):
                            enumParam2 = enumParam457;
                        case Skin(enumParam458):
                            enumParam2 = enumParam458;
                        case Head(enumParam459):
                            enumParam2 = enumParam459;
                        case Aspect(enumParam460):
                            enumParam2 = enumParam460;
                        case BossRushStatueUnlock(enumParam461):
                            enumParam2 = enumParam461;
                    }
                    this._itemData = dataItem8.byId.get(enumParam2);
                }
                langT12 = langT8.get(this._itemData.gameplayDesc, null);
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem9 = Data.item;
                    var kind11: tool.InventItemKind;
                    var kind11 = this.kind;
                    var enumParam2:String;
                    switch (kind11) {
                        case Weapon(enumParam462):
                            enumParam2 = enumParam462;
                        case Active(enumParam463):
                            enumParam2 = enumParam463;
                        case Talisman(enumParam464):
                            enumParam2 = enumParam464;
                        case BagItem(enumParam465):
                            enumParam2 = enumParam465;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam466):
                            enumParam2 = enumParam466;
                        case PreciousLoot(enumParam467):
                            enumParam2 = enumParam467;
                        case Meta(enumParam468):
                            enumParam2 = enumParam468;
                        case Perk(enumParam469):
                            enumParam2 = enumParam469;
                        case Skin(enumParam470):
                            enumParam2 = enumParam470;
                        case Head(enumParam471):
                            enumParam2 = enumParam471;
                        case Aspect(enumParam472):
                            enumParam2 = enumParam472;
                        case BossRushStatueUnlock(enumParam473):
                            enumParam2 = enumParam473;
                    }
                    this._itemData = dataItem9.byId.get(enumParam2);
                }
                langT12 = langT9.get(this._itemData.gameplayDesc, null);
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem10 = Data.item;
                    var kind12: tool.InventItemKind;
                    var kind12 = this.kind;
                    var enumParam2:String;
                    switch (kind12) {
                        case Weapon(enumParam474):
                            enumParam2 = enumParam474;
                        case Active(enumParam475):
                            enumParam2 = enumParam475;
                        case Talisman(enumParam476):
                            enumParam2 = enumParam476;
                        case BagItem(enumParam477):
                            enumParam2 = enumParam477;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam478):
                            enumParam2 = enumParam478;
                        case PreciousLoot(enumParam479):
                            enumParam2 = enumParam479;
                        case Meta(enumParam480):
                            enumParam2 = enumParam480;
                        case Perk(enumParam481):
                            enumParam2 = enumParam481;
                        case Skin(enumParam482):
                            enumParam2 = enumParam482;
                        case Head(enumParam483):
                            enumParam2 = enumParam483;
                        case Aspect(enumParam484):
                            enumParam2 = enumParam484;
                        case BossRushStatueUnlock(enumParam485):
                            enumParam2 = enumParam485;
                    }
                    this._itemData = dataItem10.byId.get(enumParam2);
                }
                langT12 = langT10.get(this._itemData.gameplayDesc, null);
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem11 = Data.item;
                    var kind13: tool.InventItemKind;
                    var kind13 = this.kind;
                    var enumParam2:String;
                    switch (kind13) {
                        case Weapon(enumParam486):
                            enumParam2 = enumParam486;
                        case Active(enumParam487):
                            enumParam2 = enumParam487;
                        case Talisman(enumParam488):
                            enumParam2 = enumParam488;
                        case BagItem(enumParam489):
                            enumParam2 = enumParam489;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam490):
                            enumParam2 = enumParam490;
                        case PreciousLoot(enumParam491):
                            enumParam2 = enumParam491;
                        case Meta(enumParam492):
                            enumParam2 = enumParam492;
                        case Perk(enumParam493):
                            enumParam2 = enumParam493;
                        case Skin(enumParam494):
                            enumParam2 = enumParam494;
                        case Head(enumParam495):
                            enumParam2 = enumParam495;
                        case Aspect(enumParam496):
                            enumParam2 = enumParam496;
                        case BossRushStatueUnlock(enumParam497):
                            enumParam2 = enumParam497;
                    }
                    this._itemData = dataItem11.byId.get(enumParam2);
                }
                langT12 = langT11.get(this._itemData.gameplayDesc, null);
            case BossRushStatueUnlock(_):
                langT12 = null;
        }
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            var enumParam:String;
            switch (kind14) {
                case Weapon(enumParam498):
                    enumParam = enumParam498;
                case Active(enumParam499):
                    enumParam = enumParam499;
                case Talisman(enumParam500):
                    enumParam = enumParam500;
                case BagItem(enumParam501):
                    enumParam = enumParam501;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam502):
                    enumParam = enumParam502;
                case PreciousLoot(enumParam503):
                    enumParam = enumParam503;
                case Meta(enumParam504):
                    enumParam = enumParam504;
                case Perk(enumParam505):
                    enumParam = enumParam505;
                case Skin(enumParam506):
                    enumParam = enumParam506;
                case Head(enumParam507):
                    enumParam = enumParam507;
                case Aspect(enumParam508):
                    enumParam = enumParam508;
                case BossRushStatueUnlock(enumParam509):
                    enumParam = enumParam509;
            }
            this._itemData = dataItem12.byId.get(enumParam);
        }
        var props: Rows.ItemRowProps = this._itemData.props;
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            var enumParam:String;
            switch (kind15) {
                case Weapon(enumParam510):
                    enumParam = enumParam510;
                case Active(enumParam511):
                    enumParam = enumParam511;
                case Talisman(enumParam512):
                    enumParam = enumParam512;
                case BagItem(enumParam513):
                    enumParam = enumParam513;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam514):
                    enumParam = enumParam514;
                case PreciousLoot(enumParam515):
                    enumParam = enumParam515;
                case Meta(enumParam516):
                    enumParam = enumParam516;
                case Perk(enumParam517):
                    enumParam = enumParam517;
                case Skin(enumParam518):
                    enumParam = enumParam518;
                case Head(enumParam519):
                    enumParam = enumParam519;
                case Aspect(enumParam520):
                    enumParam = enumParam520;
                case BossRushStatueUnlock(enumParam521):
                    enumParam = enumParam521;
            }
            this._itemData = dataItem13.byId.get(enumParam);
        }
        var desc: String = this._replaceVars(langT12, [props, this._itemData.commonProps], null, extraTier);
        return (desc != null ? desc : "");
    }

    public function getAmbiantDesc(): String {
        var kind2: tool.InventItemKind = this.kind;
        var enumParam: String;
        var langT13: String;
        var enumParam2: String;
        switch (kind2) {
            case Weapon(_):
                var langT: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem = Data.item;
                    var kind3: tool.InventItemKind;
                    var kind3 = this.kind;
                    var enumParam:String;
                    switch (kind3) {
                        case Weapon(enumParam389):
                            enumParam = enumParam389;
                        case Active(enumParam390):
                            enumParam = enumParam390;
                        case Talisman(enumParam391):
                            enumParam = enumParam391;
                        case BagItem(enumParam392):
                            enumParam = enumParam392;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam393):
                            enumParam = enumParam393;
                        case PreciousLoot(enumParam394):
                            enumParam = enumParam394;
                        case Meta(enumParam395):
                            enumParam = enumParam395;
                        case Perk(enumParam396):
                            enumParam = enumParam396;
                        case Skin(enumParam397):
                            enumParam = enumParam397;
                        case Head(enumParam398):
                            enumParam = enumParam398;
                        case Aspect(enumParam399):
                            enumParam = enumParam399;
                        case BossRushStatueUnlock(enumParam400):
                            enumParam = enumParam400;
                    }
                    this._itemData = dataItem.byId.get(enumParam);
                }
                langT13 = langT.get(this._itemData.ambiantDesc, null);
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem2 = Data.item;
                    var kind4: tool.InventItemKind;
                    var kind4 = this.kind;
                    var enumParam2:String;
                    switch (kind4) {
                        case Weapon(enumParam401):
                            enumParam2 = enumParam401;
                        case Active(enumParam402):
                            enumParam2 = enumParam402;
                        case Talisman(enumParam403):
                            enumParam2 = enumParam403;
                        case BagItem(enumParam404):
                            enumParam2 = enumParam404;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam405):
                            enumParam2 = enumParam405;
                        case PreciousLoot(enumParam406):
                            enumParam2 = enumParam406;
                        case Meta(enumParam407):
                            enumParam2 = enumParam407;
                        case Perk(enumParam408):
                            enumParam2 = enumParam408;
                        case Skin(enumParam409):
                            enumParam2 = enumParam409;
                        case Head(enumParam410):
                            enumParam2 = enumParam410;
                        case Aspect(enumParam411):
                            enumParam2 = enumParam411;
                        case BossRushStatueUnlock(enumParam412):
                            enumParam2 = enumParam412;
                    }
                    this._itemData = dataItem2.byId.get(enumParam2);
                }
                langT13 = langT2.get(this._itemData.ambiantDesc, null);
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem3 = Data.item;
                    var kind5: tool.InventItemKind;
                    var kind5 = this.kind;
                    var enumParam2:String;
                    switch (kind5) {
                        case Weapon(enumParam413):
                            enumParam2 = enumParam413;
                        case Active(enumParam414):
                            enumParam2 = enumParam414;
                        case Talisman(enumParam415):
                            enumParam2 = enumParam415;
                        case BagItem(enumParam416):
                            enumParam2 = enumParam416;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam417):
                            enumParam2 = enumParam417;
                        case PreciousLoot(enumParam418):
                            enumParam2 = enumParam418;
                        case Meta(enumParam419):
                            enumParam2 = enumParam419;
                        case Perk(enumParam420):
                            enumParam2 = enumParam420;
                        case Skin(enumParam421):
                            enumParam2 = enumParam421;
                        case Head(enumParam422):
                            enumParam2 = enumParam422;
                        case Aspect(enumParam423):
                            enumParam2 = enumParam423;
                        case BossRushStatueUnlock(enumParam424):
                            enumParam2 = enumParam424;
                    }
                    this._itemData = dataItem3.byId.get(enumParam2);
                }
                langT13 = langT3.get(this._itemData.ambiantDesc, null);
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem4 = Data.item;
                    var kind6: tool.InventItemKind;
                    var kind6 = this.kind;
                    var enumParam2:String;
                    switch (kind6) {
                        case Weapon(enumParam425):
                            enumParam2 = enumParam425;
                        case Active(enumParam426):
                            enumParam2 = enumParam426;
                        case Talisman(enumParam427):
                            enumParam2 = enumParam427;
                        case BagItem(enumParam428):
                            enumParam2 = enumParam428;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam429):
                            enumParam2 = enumParam429;
                        case PreciousLoot(enumParam430):
                            enumParam2 = enumParam430;
                        case Meta(enumParam431):
                            enumParam2 = enumParam431;
                        case Perk(enumParam432):
                            enumParam2 = enumParam432;
                        case Skin(enumParam433):
                            enumParam2 = enumParam433;
                        case Head(enumParam434):
                            enumParam2 = enumParam434;
                        case Aspect(enumParam435):
                            enumParam2 = enumParam435;
                        case BossRushStatueUnlock(enumParam436):
                            enumParam2 = enumParam436;
                    }
                    this._itemData = dataItem4.byId.get(enumParam2);
                }
                langT13 = langT4.get(this._itemData.ambiantDesc, null);
            case __D_Passive:
                langT13 = null;
            case Consumable(_):
                var langT5: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem5 = Data.item;
                    var kind7: tool.InventItemKind;
                    var kind7 = this.kind;
                    var enumParam2:String;
                    switch (kind7) {
                        case Weapon(enumParam437):
                            enumParam2 = enumParam437;
                        case Active(enumParam438):
                            enumParam2 = enumParam438;
                        case Talisman(enumParam439):
                            enumParam2 = enumParam439;
                        case BagItem(enumParam440):
                            enumParam2 = enumParam440;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam441):
                            enumParam2 = enumParam441;
                        case PreciousLoot(enumParam442):
                            enumParam2 = enumParam442;
                        case Meta(enumParam443):
                            enumParam2 = enumParam443;
                        case Perk(enumParam444):
                            enumParam2 = enumParam444;
                        case Skin(enumParam445):
                            enumParam2 = enumParam445;
                        case Head(enumParam446):
                            enumParam2 = enumParam446;
                        case Aspect(enumParam447):
                            enumParam2 = enumParam447;
                        case BossRushStatueUnlock(enumParam448):
                            enumParam2 = enumParam448;
                    }
                    this._itemData = dataItem5.byId.get(enumParam2);
                }
                langT13 = langT5.get(this._itemData.ambiantDesc, null);
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem6 = Data.item;
                    var kind8: tool.InventItemKind;
                    var kind8 = this.kind;
                    var enumParam2:String;
                    switch (kind8) {
                        case Weapon(enumParam449):
                            enumParam2 = enumParam449;
                        case Active(enumParam450):
                            enumParam2 = enumParam450;
                        case Talisman(enumParam451):
                            enumParam2 = enumParam451;
                        case BagItem(enumParam452):
                            enumParam2 = enumParam452;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam453):
                            enumParam2 = enumParam453;
                        case PreciousLoot(enumParam454):
                            enumParam2 = enumParam454;
                        case Meta(enumParam455):
                            enumParam2 = enumParam455;
                        case Perk(enumParam456):
                            enumParam2 = enumParam456;
                        case Skin(enumParam457):
                            enumParam2 = enumParam457;
                        case Head(enumParam458):
                            enumParam2 = enumParam458;
                        case Aspect(enumParam459):
                            enumParam2 = enumParam459;
                        case BossRushStatueUnlock(enumParam460):
                            enumParam2 = enumParam460;
                    }
                    this._itemData = dataItem6.byId.get(enumParam2);
                }
                langT13 = langT6.get(this._itemData.ambiantDesc, null);
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem7 = Data.item;
                    var kind9: tool.InventItemKind;
                    var kind9 = this.kind;
                    var enumParam2:String;
                    switch (kind9) {
                        case Weapon(enumParam461):
                            enumParam2 = enumParam461;
                        case Active(enumParam462):
                            enumParam2 = enumParam462;
                        case Talisman(enumParam463):
                            enumParam2 = enumParam463;
                        case BagItem(enumParam464):
                            enumParam2 = enumParam464;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam465):
                            enumParam2 = enumParam465;
                        case PreciousLoot(enumParam466):
                            enumParam2 = enumParam466;
                        case Meta(enumParam467):
                            enumParam2 = enumParam467;
                        case Perk(enumParam468):
                            enumParam2 = enumParam468;
                        case Skin(enumParam469):
                            enumParam2 = enumParam469;
                        case Head(enumParam470):
                            enumParam2 = enumParam470;
                        case Aspect(enumParam471):
                            enumParam2 = enumParam471;
                        case BossRushStatueUnlock(enumParam472):
                            enumParam2 = enumParam472;
                    }
                    this._itemData = dataItem7.byId.get(enumParam2);
                }
                langT13 = langT7.get(this._itemData.ambiantDesc, null);
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem8 = Data.item;
                    var kind10: tool.InventItemKind;
                    var kind10 = this.kind;
                    var enumParam2:String;
                    switch (kind10) {
                        case Weapon(enumParam473):
                            enumParam2 = enumParam473;
                        case Active(enumParam474):
                            enumParam2 = enumParam474;
                        case Talisman(enumParam475):
                            enumParam2 = enumParam475;
                        case BagItem(enumParam476):
                            enumParam2 = enumParam476;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam477):
                            enumParam2 = enumParam477;
                        case PreciousLoot(enumParam478):
                            enumParam2 = enumParam478;
                        case Meta(enumParam479):
                            enumParam2 = enumParam479;
                        case Perk(enumParam480):
                            enumParam2 = enumParam480;
                        case Skin(enumParam481):
                            enumParam2 = enumParam481;
                        case Head(enumParam482):
                            enumParam2 = enumParam482;
                        case Aspect(enumParam483):
                            enumParam2 = enumParam483;
                        case BossRushStatueUnlock(enumParam484):
                            enumParam2 = enumParam484;
                    }
                    this._itemData = dataItem8.byId.get(enumParam2);
                }
                langT13 = langT8.get(this._itemData.ambiantDesc, null);
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem9 = Data.item;
                    var kind11: tool.InventItemKind;
                    var kind11 = this.kind;
                    var enumParam2:String;
                    switch (kind11) {
                        case Weapon(enumParam485):
                            enumParam2 = enumParam485;
                        case Active(enumParam486):
                            enumParam2 = enumParam486;
                        case Talisman(enumParam487):
                            enumParam2 = enumParam487;
                        case BagItem(enumParam488):
                            enumParam2 = enumParam488;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam489):
                            enumParam2 = enumParam489;
                        case PreciousLoot(enumParam490):
                            enumParam2 = enumParam490;
                        case Meta(enumParam491):
                            enumParam2 = enumParam491;
                        case Perk(enumParam492):
                            enumParam2 = enumParam492;
                        case Skin(enumParam493):
                            enumParam2 = enumParam493;
                        case Head(enumParam494):
                            enumParam2 = enumParam494;
                        case Aspect(enumParam495):
                            enumParam2 = enumParam495;
                        case BossRushStatueUnlock(enumParam496):
                            enumParam2 = enumParam496;
                    }
                    this._itemData = dataItem9.byId.get(enumParam2);
                }
                langT13 = langT9.get(this._itemData.ambiantDesc, null);
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem10 = Data.item;
                    var kind12: tool.InventItemKind;
                    var kind12 = this.kind;
                    var enumParam2:String;
                    switch (kind12) {
                        case Weapon(enumParam497):
                            enumParam2 = enumParam497;
                        case Active(enumParam498):
                            enumParam2 = enumParam498;
                        case Talisman(enumParam499):
                            enumParam2 = enumParam499;
                        case BagItem(enumParam500):
                            enumParam2 = enumParam500;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam501):
                            enumParam2 = enumParam501;
                        case PreciousLoot(enumParam502):
                            enumParam2 = enumParam502;
                        case Meta(enumParam503):
                            enumParam2 = enumParam503;
                        case Perk(enumParam504):
                            enumParam2 = enumParam504;
                        case Skin(enumParam505):
                            enumParam2 = enumParam505;
                        case Head(enumParam506):
                            enumParam2 = enumParam506;
                        case Aspect(enumParam507):
                            enumParam2 = enumParam507;
                        case BossRushStatueUnlock(enumParam508):
                            enumParam2 = enumParam508;
                    }
                    this._itemData = dataItem10.byId.get(enumParam2);
                }
                langT13 = langT10.get(this._itemData.ambiantDesc, null);
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem11 = Data.item;
                    var kind13: tool.InventItemKind;
                    var kind13 = this.kind;
                    var enumParam2:String;
                    switch (kind13) {
                        case Weapon(enumParam509):
                            enumParam2 = enumParam509;
                        case Active(enumParam510):
                            enumParam2 = enumParam510;
                        case Talisman(enumParam511):
                            enumParam2 = enumParam511;
                        case BagItem(enumParam512):
                            enumParam2 = enumParam512;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam513):
                            enumParam2 = enumParam513;
                        case PreciousLoot(enumParam514):
                            enumParam2 = enumParam514;
                        case Meta(enumParam515):
                            enumParam2 = enumParam515;
                        case Perk(enumParam516):
                            enumParam2 = enumParam516;
                        case Skin(enumParam517):
                            enumParam2 = enumParam517;
                        case Head(enumParam518):
                            enumParam2 = enumParam518;
                        case Aspect(enumParam519):
                            enumParam2 = enumParam519;
                        case BossRushStatueUnlock(enumParam520):
                            enumParam2 = enumParam520;
                    }
                    this._itemData = dataItem11.byId.get(enumParam2);
                }
                langT13 = langT11.get(this._itemData.ambiantDesc, null);
            case BossRushStatueUnlock(_):
                var langT12: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem12 = Data.item;
                    var kind14: tool.InventItemKind;
                    var kind14 = this.kind;
                    var enumParam2:String;
                    switch (kind14) {
                        case Weapon(enumParam521):
                            enumParam2 = enumParam521;
                        case Active(enumParam522):
                            enumParam2 = enumParam522;
                        case Talisman(enumParam523):
                            enumParam2 = enumParam523;
                        case BagItem(enumParam524):
                            enumParam2 = enumParam524;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam525):
                            enumParam2 = enumParam525;
                        case PreciousLoot(enumParam526):
                            enumParam2 = enumParam526;
                        case Meta(enumParam527):
                            enumParam2 = enumParam527;
                        case Perk(enumParam528):
                            enumParam2 = enumParam528;
                        case Skin(enumParam529):
                            enumParam2 = enumParam529;
                        case Head(enumParam530):
                            enumParam2 = enumParam530;
                        case Aspect(enumParam531):
                            enumParam2 = enumParam531;
                        case BossRushStatueUnlock(enumParam532):
                            enumParam2 = enumParam532;
                    }
                    this._itemData = dataItem12.byId.get(enumParam2);
                }
                langT13 = langT12.get(this._itemData.ambiantDesc, null);
        }
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            var enumParam:String;
            switch (kind15) {
                case Weapon(enumParam533):
                    enumParam = enumParam533;
                case Active(enumParam534):
                    enumParam = enumParam534;
                case Talisman(enumParam535):
                    enumParam = enumParam535;
                case BagItem(enumParam536):
                    enumParam = enumParam536;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam537):
                    enumParam = enumParam537;
                case PreciousLoot(enumParam538):
                    enumParam = enumParam538;
                case Meta(enumParam539):
                    enumParam = enumParam539;
                case Perk(enumParam540):
                    enumParam = enumParam540;
                case Skin(enumParam541):
                    enumParam = enumParam541;
                case Head(enumParam542):
                    enumParam = enumParam542;
                case Aspect(enumParam543):
                    enumParam = enumParam543;
                case BossRushStatueUnlock(enumParam544):
                    enumParam = enumParam544;
            }
            this._itemData = dataItem13.byId.get(enumParam);
        }
        var props: Rows.ItemRowProps = this._itemData.props;
        if (this._itemData == null) {
            var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind16: tool.InventItemKind = this.kind;
            var enumParam:String;
            switch (kind16) {
                case Weapon(enumParam545):
                    enumParam = enumParam545;
                case Active(enumParam546):
                    enumParam = enumParam546;
                case Talisman(enumParam547):
                    enumParam = enumParam547;
                case BagItem(enumParam548):
                    enumParam = enumParam548;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam549):
                    enumParam = enumParam549;
                case PreciousLoot(enumParam550):
                    enumParam = enumParam550;
                case Meta(enumParam551):
                    enumParam = enumParam551;
                case Perk(enumParam552):
                    enumParam = enumParam552;
                case Skin(enumParam553):
                    enumParam = enumParam553;
                case Head(enumParam554):
                    enumParam = enumParam554;
                case Aspect(enumParam555):
                    enumParam = enumParam555;
                case BossRushStatueUnlock(enumParam556):
                    enumParam = enumParam556;
            }
            this._itemData = dataItem14.byId.get(enumParam);
        }
        return this._replaceVars(langT13, [props, this._itemData.commonProps], null, null);
    }

    public function getAffixDesc(k: String): String {
        var inf: Rows.AffixRow = Data.affix.byId.get(k);
        return this._replaceVars(Lang.t.get(inf.desc, null), [inf.props], true, null);
    }

    public function _replaceVars(str: String, props: Array<Dynamic>, isAffix: Null<Bool> = false, extraTier: Null<Int> = 0): String {
        if (str == null || str.indexOf("::", null) < 0 || props == null) {
            return str;
        }
        var parts: Array<String> = str.split("::");
        var i: Int = 0;
        var out: String = "";
        var hero: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
        var enumParam: String;
        var inf: Rows.ItemRow2 = this.getItemData();
        var t: Int = (((hero == null ? tool.InventItem.DEFAULT_TIER_IF_NULL : hero.getRelevantTierFor(this))) : Int) + cast(extraTier, Int);
        for (e in parts) {
            if (((i % 2) : Int) == 0) {
                enumParam = out + e;
                out = enumParam;
                i++; continue;
            }
            var k = (e.charAt(0)=="+" || e.charAt(0)=="*" || e.charAt(0)=="$") ? e.substr(1,null) : e;
            var partProp: Dynamic = Math.NaN;
            for(p in props){
                if (Reflect.hasField(p, k)) {
                    var field2: Dynamic = Reflect.field(p, k);
                    partProp = field2;
                    break;
                }
            }
            var v:Float; if (e=="cdr" || e=="cdrg") {
                var d:Float=0.8*((t:Float)>(20:Float) ? 1.0 : Math.pow((t:Float)/(20:Float),0.33))*100.0;
                v=Std.int(d>0 ? d+0.5 : d<0 ? d-0.5 : 0.0);
            } else if(e=="actcdr"){
                var scaledValueCap:Float = inf.commonProps.scaledValueCap==null ? 999.0 : cast(inf.commonProps.scaledValueCap,Float);
                var value:Float=cast(inf.commonProps.actcdr,Float) + (((t-1):Float)*cast(inf.commonProps.actcdrIncPerTier, Float));
                v = (((value < scaledValueCap ? value : scaledValueCap)) : Float);
            } else if(e.charAt(0)=="+"){ var base:Float; {var v:Float;
                    if (inf.commonProps.customScaling != null && !cast(isAffix, Bool)) {
                        var partProp2: Float;
                        {var defaultValue:libs.Rand=null;
                            if(partProp==null) partProp2=0.0; else switch(Type.typeof(partProp)){
                                case TInt,TFloat: partProp2=cast(partProp,Float);
                                case TBool: partProp2=cast(partProp,Bool)==true?1.0:0.0;
                                case TClass(cl):
                                    switch(cl){case Array:
                                        var a:Array<Float> = partProp;
                                        partProp2 = a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                        case String:
                                            partProp2=cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                        default: partProp2=0.0;}
                                default: partProp2=0.0;
                            }}
                        v = Const.scaleValueToTier(partProp2, t, cast(inf.commonProps.customScaling, Float));
                    } else {
                        var partProp3: Float;
                        {var defaultValue:libs.Rand=null;
                            if(partProp==null) partProp3=0.0; else switch(Type.typeof(partProp)){
                                case TInt,TFloat: partProp3=cast(partProp,Float);
                                case TBool: partProp3=cast(partProp,Bool)==true?1.0:0.0;
                                case TClass(cl):
                                    switch(cl){case Array:
                                        var a:Array<Float> = partProp;
                                        partProp3 = a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                        case String:
                                            partProp3=cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                        default: partProp3=0.0;}
                                default: partProp3=0.0;
                            }}
                        var partProp4: Dynamic = partProp3;
                        v = Const.scaleHeroValueToTier(partProp4, t);
                    }
                    if (inf.commonProps.scaledValueCap != null && !cast(isAffix, Bool)) {
                        var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
                        v = v < commonPropsScaledValueCap ? v : commonPropsScaledValueCap;
                    }
                    base=v;} v=base*(1.0+this.getDamageBonus());
            } else if (e.charAt(0)=="*"){ var enumParam2:String;
                enumParam2 = this.getKindId();
                if (enumParam2 == null) {
                    var str2: String = "Missing specific scaling method for field " + k;
                    var str3: String = str2 + " in ";
                    throw str3 + this.getKindId();
                }
                switch (enumParam2) {
                    case "DiverseDeckJuggernaut":
                        var v2=0.0;
                        if (k == "count") {
                            var field3: Dynamic = Reflect.field(inf.props, "prct3");
                            var prct: Float;
                            {var defaultValue:libs.Rand=null; var tmpvar412:Float;
                                if(field3==null) prct=0.0; else switch(Type.typeof(field3)){
                                    case TInt,TFloat: prct = cast(field3,Float);
                                    case TBool: prct = cast(field3,Bool)==true?1.0:0.0;
                                    case TClass(cl):
                                        switch(cl){case Array:
                                            var a:Array<Float> = field3;
                                            prct =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                            case String:
                                                prct = cast(Std.parseInt("0x"+(field3==null?null:Std.string(field3)).substr(1,999)),Int);
                                            default: prct = 0.0;}
                                    default: prct = 0.0;
                                }}
                            if(hero!=null){
                                var value2: Float = prct * (((hero.maxLife)) : Float);
                                if (value2 > 0.0) {
                                    var n: Int = Std.int(value2 + 0.5);
                                    v2 = ((((n:Float) < value2 ? n + 1 : n)) : Int);
                                } else {
                                    if (value2 < 0.0) {
                                        var n2: Int = Std.int(value2 - 0.5);
                                        v2 = ((((n2:Float) < value2 ? n2 + 1 : n2)) : Int);
                                    } else {
                                        v2 = 0.0;
                                    }
                                }
                            } else {
                                var value3: Float = 100.0 * prct;
                                if (value3 > 0.0) {
                                    var n3: Int = Std.int(value3 + 0.5);
                                    v2 = ((((n3:Float) < value3 ? n3 + 1 : n3)) : Int);
                                } else {
                                    if (value3 < 0.0) {
                                        var n4: Int = Std.int(value3 - 0.5);
                                        v2 = ((((n4:Float) < value3 ? n4 + 1 : n4)) : Int);
                                    } else {
                                        v2 = 0.0;
                                    }
                                }
                            }
                            v=v2;
                        } else {
                            if (k == "life") {
                                var field4: Dynamic = Reflect.field(inf.props, "prct2");
                                var prct: Float;
                                {var defaultValue:libs.Rand=null; var tmpvar488:Float;
                                    if(field4==null) prct=0.0; else switch(Type.typeof(field4)){
                                        case TInt,TFloat: prct = cast(field4,Float);
                                        case TBool: prct = cast(field4,Bool)==true?1.0:0.0;
                                        case TClass(cl):
                                            switch(cl){case Array:
                                                var a:Array<Float> = field4;
                                                prct =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                                case String:
                                                    prct = cast(Std.parseInt("0x"+(field4==null?null:Std.string(field4)).substr(1,999)),Int);
                                                default: prct = 0.0;}
                                        default: prct = 0.0;
                                    }}
                                if (hero != null) {
                                    var value4: Float = prct * (((hero.maxLife)) : Float);
                                    if (value4 > 0.0) {
                                        var n5: Int = Std.int(value4 + 0.5);
                                        v2 = ((((n5:Float) < value4 ? n5 + 1 : n5)) : Int);
                                    } else {
                                        if (value4 < 0.0) {
                                            var n6: Int = Std.int(value4 - 0.5);
                                            v2 = ((((n6:Float) < value4 ? n6 + 1 : n6)) : Int);
                                        } else {
                                            v2 = 0.0;
                                        }
                                    }
                                } else {
                                    var value5: Float = 100.0 * prct;
                                    if (value5 > 0.0) {
                                        var n7: Int = Std.int(value5 + 0.5);
                                        v2 = ((((n7:Float) < value5 ? n7 + 1 : n7)) : Int);
                                    } else {
                                        if (value5 < 0.0) {
                                            var n8: Int = Std.int(value5 - 0.5);
                                            v2 = ((((n8:Float) < value5 ? n8 + 1 : n8)) : Int);
                                        } else {
                                            v2 = 0.0;
                                        }
                                    }
                                }
                                v=v2;
                            } else {
                                var scale: Float = 1.0 + cast(inf.commonProps.customScaling,Float) * (((t - 1)) : Float);
                                var commonPropsScaledValueCap2: Float = cast(inf.commonProps.scaledValueCap, Float);
                                scale = (scale<0.0 ? 0.0 : commonPropsScaledValueCap2<scale ? commonPropsScaledValueCap2 : scale);
                                var field5: Dynamic = Reflect.field(inf.props, k);
                                var field7: Float;
                                {var defaultValue:libs.Rand=null;
                                    if(field5==null) field7=0.0; else switch(Type.typeof(field5)){
                                        case TInt,TFloat: field7=cast(field5,Float);
                                        case TBool: field7=cast(field5,Bool)==true?1.0:0.0;
                                        case TClass(cl):
                                            switch(cl){case Array:
                                                var a:Array<Float> = field5;
                                                field7 = a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                                case String:
                                                    field7=cast(Std.parseInt("0x"+(field5==null?null:Std.string(field5)).substr(1,999)),Int);
                                                default: field7=0.0;}
                                        default: field7=0.0;
                                    }}
                                var value6: Float = field7 * scale;
                                if (value6 >= 0.0) {
                                    v2 = ((Std.int(value6)) : Int);
                                } else {
                                    var value7: Int = Std.int(value6);
                                    v2 = (((value6 == (value7:Float) ? value7 : value7 - 1)) : Int);
                                }
                                v=v2;
                            }
                        }
                    case "P_AttackSpeed_Combo", "P_Backpack_Melee", "P_Backpack_Ranged", "P_Backpack_Shield", "P_DeployedDmg", "P_DmgKill", "P_DmgNearRanged", "P_DmgRevenge", "P_Food", "P_Hot", "P_NoMobAround", "ExtraHeal":
                        var defaultValue:libs.Rand=null;
                        var v3:Float; if(partProp==null) v3=0.0; else switch(Type.typeof(partProp)){
                            case TInt,TFloat: v3=cast(partProp,Float);
                            case TBool: v3=cast(partProp,Bool)==true?1.0:0.0;
                            case TClass(cl):
                                switch(cl){case Array:
                                    var a:Array<Float> = partProp;
                                    v3 = a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                    case String:
                                        v3=cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                    default: v3=0.0;}
                            default: v3=0.0;
                        }
                        var v3 = v3 + cast(inf.commonProps.customScaling,Float)*(t-1);
                        if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                            var commonPropsScaledValueCap3: Float = cast(inf.commonProps.scaledValueCap, Float);
                            v3 = (v3<0.0 ? 0.0 : commonPropsScaledValueCap3<v3 ? commonPropsScaledValueCap3 : v3);
                        }
                        v=v3;
                    case "LeechBuff":
                        var defaultValue:libs.Rand=null;
                        var value8: Float = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
                            case TInt,TFloat: cast(partProp,Float);
                            case TBool: cast(partProp,Bool)==true?1.0:0.0;
                            case TClass(cl):
                                switch(cl){case Array:
                                    var a:Array<Float> = partProp;
                                    a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                    case String:
                                        cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                    default: 0.0;}
                            default: 0.0;
                        }) - cast(inf.commonProps.customScaling,Float) * (((t - 1)) : Float);
                        var commonPropsScaledValueCap4: Float = cast(inf.commonProps.scaledValueCap, Float);
                        var partProp6: Float;
                        {var defaultValue:libs.Rand=null; var tmpvar731:Float;
                            if(partProp==null) partProp6=0.0; else switch(Type.typeof(partProp)){
                                case TInt,TFloat: partProp6 = cast(partProp,Float);
                                case TBool: partProp6 = cast(partProp,Bool)==true?1.0:0.0;
                                case TClass(cl):
                                    switch(cl){case Array:
                                        var a:Array<Float> = partProp;
                                        partProp6 =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                        case String:
                                            partProp6 = cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                        default: partProp6 = 0.0;}
                                default: partProp6 = 0.0;
                            }}
                        var v4:Float;                                     if (value8 < commonPropsScaledValueCap4) {
                            v4 = commonPropsScaledValueCap4;
                        } else {
                            if (partProp6 < value8) {
                                v4 = partProp6;
                            } else {
                                v4 = value8;
                            }
                        }
                        v=v4;
                    case "Lightning", "LightningWhip", "MagnetGrenade", "ThunderShield", "Wings":
                        if (k == "ShockAffectDuration") {
                            var resolve: Dynamic = Data.truelle.resolve(k, null);
                            var resolve3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                            resolve3 = resolve;
                            v = cast(resolve3.value0, Float);
                        } else {
                            var str4: String = "Missing specific scaling method for field " + k;
                            var str5: String = str4 + " in ";
                            throw str5 + this.getKindId();
                        }
                    case "P_CorruptedHealing":
                        if (k == "prct") {
                            var defaultValue:libs.Rand=null;
                            var v2 = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
                                case TInt,TFloat: cast(partProp,Float);
                                case TBool: cast(partProp,Bool)==true?1.0:0.0;
                                case TClass(cl):
                                    switch(cl){case Array:
                                        var a:Array<Float> = partProp;
                                        a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                        case String:
                                            cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                        default: 0.0;}
                                default: 0.0;
                            }) + cast(inf.commonProps.customScaling,Float) * (((t - 1)) : Float);
                            if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                                var commonPropsScaledValueCap5: Float = cast(inf.commonProps.scaledValueCap, Float);
                                v2 = (v2<0.0 ? 0.0 : commonPropsScaledValueCap5<v2 ? commonPropsScaledValueCap5 : v2);
                            }
                            v=v2;
                        } else {
                            if (k == "count") {
                                var propsLimit: Float = cast(inf.props.limit, Float);
                                var value10:Float = (cast(inf.props.count,Int):Float)*Math.pow(cast(inf.props.frict,Float), ((t-1):Float));
                                var propsLimit2: Float = (value10 < propsLimit ? propsLimit : value10);
                                var max:Int;                                             if (propsLimit2 > 0.0) {
                                    var n9: Int = Std.int(propsLimit2 + 0.5);
                                    var value11: Float = n9;
                                    max = (((value11 < propsLimit2 ? n9 + 1 : n9)) : Int);
                                } else {
                                    if (propsLimit2 < 0.0) {
                                        var n10: Int = Std.int(propsLimit2 - 0.5);
                                        var value12: Float = n10;
                                        max = (((value12 < propsLimit2 ? n10 + 1 : n10)) : Int);
                                    } else {
                                        max = 0;
                                    }
                                }
                                v = max;
                            } else {
                                var str6: String = "Missing specific scaling method for field " + k;
                                var str7: String = str6 + " in ";
                                throw str7 + this.getKindId();
                            }
                        }
                    case "Hook", "SmokeBomb":
                        var defaultValue:libs.Rand=null;
                        var value13: Float = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
                            case TInt,TFloat: cast(partProp,Float);
                            case TBool: cast(partProp,Bool)==true?1.0:0.0;
                            case TClass(cl):
                                switch(cl){case Array:
                                    var a:Array<Float> = partProp;
                                    a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                    case String:
                                        cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                    default: 0.0;}
                            default: 0.0;
                        }) + cast(inf.commonProps.customScaling,Float) * (((t - 1)) : Float);
                        var partProp7: Float;
                        {var defaultValue:libs.Rand=null; var tmpvar963:Float;
                            if(partProp==null) partProp7=0.0; else switch(Type.typeof(partProp)){
                                case TInt,TFloat: partProp7 = cast(partProp,Float);
                                case TBool: partProp7 = cast(partProp,Bool)==true?1.0:0.0;
                                case TClass(cl):
                                    switch(cl){case Array:
                                        var a:Array<Float> = partProp;
                                        partProp7 =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                        case String:
                                            partProp7 = cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                        default: partProp7 = 0.0;}
                                default: partProp7 = 0.0;
                            }}
                        var commonPropsScaledValueCap6: Float = cast(inf.commonProps.scaledValueCap, Float);
                        var v4:Float;                                     if (value13 < partProp7) {
                            v4 = partProp7;
                        } else {
                            if (commonPropsScaledValueCap6 < value13) {
                                v4 = commonPropsScaledValueCap6;
                            } else {
                                v4 = value13;
                            }
                        }
                        v=v4;
                    default:
                        var str8: String = "Missing specific scaling method for field " + k;
                        var str9: String = str8 + " in ";
                        throw str9 + this.getKindId();
                }
            } else {v=e.charAt(0)=="$" ? Const.prettifyPrice(cast(partProp,Float)) : cast(partProp,Float);
            }
            if(Math.isNaN(v)){
                out += ("?"+e+"?");
            } else {
                if(e.indexOf("prct",null)==0 || e.indexOf("+prct",null)==0 || e.indexOf("*prct",null)==0){
                    if(!cast(isAffix,Bool) && this.isHealing()){
                        var hasFood:Bool;
                        if((pr.Game.ME!=null?pr.Game.ME.hero:null)==null) hasFood=false;
                        else hasFood=(pr.Game.ME!=null?pr.Game.ME.hero:null).inventory.hasItem("P_Food");
                        if(hasFood) v *= (1.0 + cast((cast Data.item.byId.get("P_Food"):Rows.ItemRow2).props.prct2,Float));
                    }
                    var enumParam4:String;
                    var kind = this.kind;
                    switch (kind) {
                        case Weapon(enumParam1113):
                            enumParam4 = enumParam1113;
                        case Active(enumParam1114):
                            enumParam4 = enumParam1114;
                        case Talisman(enumParam1115):
                            enumParam4 = enumParam1115;
                        case BagItem(enumParam1116):
                            enumParam4 = enumParam1116;
                        case __D_Passive:
                            enumParam4 = null;
                        case Consumable(enumParam1117):
                            enumParam4 = enumParam1117;
                        case PreciousLoot(enumParam1118):
                            enumParam4 = enumParam1118;
                        case Meta(enumParam1119):
                            enumParam4 = enumParam1119;
                        case Perk(enumParam1120):
                            enumParam4 = enumParam1120;
                        case Skin(enumParam1121):
                            enumParam4 = enumParam1121;
                        case Head(enumParam1122):
                            enumParam4 = enumParam1122;
                        case Aspect(enumParam1123):
                            enumParam4 = enumParam1123;
                        case BossRushStatueUnlock(enumParam1124):
                            enumParam4 = enumParam1124;
                    }
                    if(enumParam4=="SpeedRunner" && cast(inf.props.prct2,Float)<v) v=cast(inf.props.prct2,Float); v*=100.0; } if(inf.commonProps.ceilToolTipValues==true){
                    if (v > 0.0) {
                        var n11: Int = Std.int(v + 0.5);
                        var value15: Float = n11;
                        v = (((value15 < v ? n11 + 1 : n11)) : Int);
                    } else {
                        if (v < 0.0) {
                            var n12: Int = Std.int(v - 0.5);
                            var value16: Float = n12;
                            v = (((value16 < v ? n12 + 1 : n12)) : Int);
                        } else {
                            v = 0.0;
                        }
                    }
                }
                var value17: Float;
                if (v < 10.0) {
                    var value18 = (v < 1.0 ? 2 : 1);
                    if (value18 <= 0) {
                        value17 = Std.int((v > 0.0 ? v + 0.5 : (v < 0.0 ? v - 0.5 : 0.0)));
                    } else {
                        var value19: Float = Math.pow(10.0, ((value18) : Float));
                        var value20: Float = v * value19;
                        value17 = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / value19;
                    }
                } else {
                    var value18 = Std.int((v > 0.0 ? v + 0.5 : (v < 0.0 ? v - 0.5 : 0.0)));
                    value17 = ((value18) : Float);
                }
                out += value17;
            }
            i++;
        }
        return Std.string(out);
    }

    public function getNameSuffix(): String {
        return (Lang.roman(this.getRawItemLevel()) : LocaleString).add(Lang.getItemUpgradeSuffix(this.getUpgradeLevel(), this.hasAffix("Legendary")));
    }

    public function getHtmlName(mainTier: String, neutral: Bool = false): String {
        if (this.hasAffix("Legendary")) {
            var langT: GetText = Lang.t;
            var kind2: tool.InventItemKind = this.kind;
            var rtResult229: String;
            switch (kind2) {
                case Weapon(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult229 = "";
                case Consumable(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult229 = (rtName : LocaleString).add(rtSuffix);
            }
            return langT.untranslated("{" + rtResult229 + "@LE}");
        }
        if (this.hasAffix("Colorless")) {
            var langT2: GetText = Lang.t;
            var kind3: tool.InventItemKind = this.kind;
            var rtResult5116: String;
            switch (kind3) {
                case Weapon(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult5116 = "";
                case Consumable(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult5116 = (rtName : LocaleString).add(rtSuffix);
            }
            return langT2.untranslated("{" + rtResult5116 + "@CL}");
        }
        var flag: Bool;
        if (mainTier == null) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                var rtItemKind: String;
                var str2: String;
                switch (kind4) {
                    case Weapon(var301):
                        str2 = var301;
                        rtItemKind = var301;
                    case Active(var302):
                        str2 = var302;
                        rtItemKind = var302;
                    case Talisman(var303):
                        str2 = var303;
                        rtItemKind = var303;
                    case BagItem(var304):
                        str2 = var304;
                        rtItemKind = var304;
                    case __D_Passive:
                        rtItemKind = null;
                    case Consumable(var306):
                        str2 = var306;
                        rtItemKind = var306;
                    case PreciousLoot(var307):
                        str2 = var307;
                        rtItemKind = var307;
                    case Meta(var308):
                        str2 = var308;
                        rtItemKind = var308;
                    case Perk(var309):
                        str2 = var309;
                        rtItemKind = var309;
                    case Skin(var310):
                        str2 = var310;
                        rtItemKind = var310;
                    case Head(var311):
                        str2 = var311;
                        rtItemKind = var311;
                    case Aspect(var312):
                        str2 = var312;
                        rtItemKind = var312;
                    case BossRushStatueUnlock(var313):
                        str2 = var313;
                        rtItemKind = var313;
                }
                this._itemData = dataItem.byId.get(rtItemKind);
            }
            flag = this._itemData.tier1 != null;
        } else {
            flag = false;
        }
        if (flag) {
            return this.getHtmlName(this.getItemData().tier1);
        }
        if (mainTier == "Brutality") {
            var langT3: GetText = Lang.t;
            var kind6: tool.InventItemKind = this.kind;
            var rtResult13380: String;
            switch (kind6) {
                case Weapon(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult13380 = "";
                case Consumable(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult13380 = (rtName : LocaleString).add(rtSuffix);
            }
            return langT3.untranslated("{" + rtResult13380 + "@BR}");
        }
        if (mainTier == "Tactic") {
            var langT4: GetText;
            langT4 = Lang.t;
            var kind7: tool.InventItemKind;
            kind7 = this.kind;
            var rtResult18293: String;
            switch (kind7) {
                case Weapon(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult18293 = "";
                case Consumable(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult18293 = (rtName : LocaleString).add(rtSuffix);
            }
            return langT4.untranslated("{" + rtResult18293 + "@TA}");
        }
        if (mainTier == "Survival") {
            var langT5: GetText;
            langT5 = Lang.t;
            var kind8: tool.InventItemKind;
            kind8 = this.kind;
            var rtResult23208: String;
            switch (kind8) {
                case Weapon(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult23208 = "";
                case Consumable(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = this.getOnlyName(neutral);
                    var rtSuffix: String;
                    if (this.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult23208 = (rtName : LocaleString).add(rtSuffix);
            }
            return langT5.untranslated("{" + rtResult23208 + "@SU}");
        }
        var kind9: tool.InventItemKind = this.kind;
        switch (kind9) {
            case Weapon(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Active(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Talisman(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case BagItem(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case __D_Passive:
                return "";
            case Consumable(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case PreciousLoot(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Meta(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Perk(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Skin(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Head(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case Aspect(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            case BossRushStatueUnlock(_):
                var rtName = this.getOnlyName(neutral);
                var rtSuffix: String;
                if (this.hasLevels()) {
                    rtSuffix = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    rtSuffix = "";
                }
                return (rtName : LocaleString).add(rtSuffix);
            default:
                return null;
        }
    }

    public function getOnlyName(neutral: Bool = false): String {
        var kind2: tool.InventItemKind = this.kind;
        var enumParam: String;
        var str: String;
        switch (kind2) {
            case Weapon(_):
                var kind3: tool.InventItemKind = this.kind;
                switch (kind3) {
                    case Weapon(var8):
                        enumParam = var8;
                        str = var8;
                    case Active(var19):
                        enumParam = var19;
                        str = var19;
                    case Talisman(var20):
                        enumParam = var20;
                        str = var20;
                    case BagItem(var21):
                        enumParam = var21;
                        str = var21;
                    case __D_Passive:
                        str = null;
                    case Consumable(var23):
                        enumParam = var23;
                        str = var23;
                    case PreciousLoot(var24):
                        enumParam = var24;
                        str = var24;
                    case Meta(var25):
                        enumParam = var25;
                        str = var25;
                    case Perk(var26):
                        enumParam = var26;
                        str = var26;
                    case Skin(var27):
                        enumParam = var27;
                        str = var27;
                    case Head(var28):
                        enumParam = var28;
                        str = var28;
                    case Aspect(var29):
                        enumParam = var29;
                        str = var29;
                    case BossRushStatueUnlock(var30):
                        enumParam = var30;
                        str = var30;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT: GetText;
                        langT = Lang.t;
                        return langT.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Active(_):
                var kind6: tool.InventItemKind = this.kind;
                switch (kind6) {
                    case Weapon(var79):
                        enumParam = var79;
                        str = var79;
                    case Active(var80):
                        enumParam = var80;
                        str = var80;
                    case Talisman(var81):
                        enumParam = var81;
                        str = var81;
                    case BagItem(var82):
                        enumParam = var82;
                        str = var82;
                    case __D_Passive:
                        str = null;
                    case Consumable(var84):
                        enumParam = var84;
                        str = var84;
                    case PreciousLoot(var85):
                        enumParam = var85;
                        str = var85;
                    case Meta(var86):
                        enumParam = var86;
                        str = var86;
                    case Perk(var87):
                        enumParam = var87;
                        str = var87;
                    case Skin(var88):
                        enumParam = var88;
                        str = var88;
                    case Head(var89):
                        enumParam = var89;
                        str = var89;
                    case Aspect(var90):
                        enumParam = var90;
                        str = var90;
                    case BossRushStatueUnlock(var91):
                        enumParam = var91;
                        str = var91;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT2: GetText;
                        langT2 = Lang.t;
                        return langT2.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Talisman(_):
                var kind9: tool.InventItemKind = this.kind;
                switch (kind9) {
                    case Weapon(var148):
                        enumParam = var148;
                        str = var148;
                    case Active(var149):
                        enumParam = var149;
                        str = var149;
                    case Talisman(var150):
                        enumParam = var150;
                        str = var150;
                    case BagItem(var151):
                        enumParam = var151;
                        str = var151;
                    case __D_Passive:
                        str = null;
                    case Consumable(var153):
                        enumParam = var153;
                        str = var153;
                    case PreciousLoot(var154):
                        enumParam = var154;
                        str = var154;
                    case Meta(var155):
                        enumParam = var155;
                        str = var155;
                    case Perk(var156):
                        enumParam = var156;
                        str = var156;
                    case Skin(var157):
                        enumParam = var157;
                        str = var157;
                    case Head(var158):
                        enumParam = var158;
                        str = var158;
                    case Aspect(var159):
                        enumParam = var159;
                        str = var159;
                    case BossRushStatueUnlock(var160):
                        enumParam = var160;
                        str = var160;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT3: GetText;
                        langT3 = Lang.t;
                        return langT3.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case BagItem(_):
                var kind12: tool.InventItemKind = this.kind;
                switch (kind12) {
                    case Weapon(var217):
                        enumParam = var217;
                        str = var217;
                    case Active(var218):
                        enumParam = var218;
                        str = var218;
                    case Talisman(var219):
                        enumParam = var219;
                        str = var219;
                    case BagItem(var220):
                        enumParam = var220;
                        str = var220;
                    case __D_Passive:
                        str = null;
                    case Consumable(var222):
                        enumParam = var222;
                        str = var222;
                    case PreciousLoot(var223):
                        enumParam = var223;
                        str = var223;
                    case Meta(var224):
                        enumParam = var224;
                        str = var224;
                    case Perk(var225):
                        enumParam = var225;
                        str = var225;
                    case Skin(var226):
                        enumParam = var226;
                        str = var226;
                    case Head(var227):
                        enumParam = var227;
                        str = var227;
                    case Aspect(var228):
                        enumParam = var228;
                        str = var228;
                    case BossRushStatueUnlock(var229):
                        enumParam = var229;
                        str = var229;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT4: GetText;
                        langT4 = Lang.t;
                        return langT4.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case __D_Passive:
                return "";
            case Consumable(_):
                var kind15: tool.InventItemKind = this.kind;
                switch (kind15) {
                    case Weapon(var287):
                        enumParam = var287;
                        str = var287;
                    case Active(var288):
                        enumParam = var288;
                        str = var288;
                    case Talisman(var289):
                        enumParam = var289;
                        str = var289;
                    case BagItem(var290):
                        enumParam = var290;
                        str = var290;
                    case __D_Passive:
                        str = null;
                    case Consumable(var292):
                        enumParam = var292;
                        str = var292;
                    case PreciousLoot(var293):
                        enumParam = var293;
                        str = var293;
                    case Meta(var294):
                        enumParam = var294;
                        str = var294;
                    case Perk(var295):
                        enumParam = var295;
                        str = var295;
                    case Skin(var296):
                        enumParam = var296;
                        str = var296;
                    case Head(var297):
                        enumParam = var297;
                        str = var297;
                    case Aspect(var298):
                        enumParam = var298;
                        str = var298;
                    case BossRushStatueUnlock(var299):
                        enumParam = var299;
                        str = var299;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT5: GetText;
                        langT5 = Lang.t;
                        return langT5.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case PreciousLoot(_):
                var kind18: tool.InventItemKind = this.kind;
                switch (kind18) {
                    case Weapon(var356):
                        enumParam = var356;
                        str = var356;
                    case Active(var357):
                        enumParam = var357;
                        str = var357;
                    case Talisman(var358):
                        enumParam = var358;
                        str = var358;
                    case BagItem(var359):
                        enumParam = var359;
                        str = var359;
                    case __D_Passive:
                        str = null;
                    case Consumable(var361):
                        enumParam = var361;
                        str = var361;
                    case PreciousLoot(var362):
                        enumParam = var362;
                        str = var362;
                    case Meta(var363):
                        enumParam = var363;
                        str = var363;
                    case Perk(var364):
                        enumParam = var364;
                        str = var364;
                    case Skin(var365):
                        enumParam = var365;
                        str = var365;
                    case Head(var366):
                        enumParam = var366;
                        str = var366;
                    case Aspect(var367):
                        enumParam = var367;
                        str = var367;
                    case BossRushStatueUnlock(var368):
                        enumParam = var368;
                        str = var368;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT6: GetText;
                        langT6 = Lang.t;
                        return langT6.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Meta(_):
                var kind21: tool.InventItemKind = this.kind;
                switch (kind21) {
                    case Weapon(var425):
                        enumParam = var425;
                        str = var425;
                    case Active(var426):
                        enumParam = var426;
                        str = var426;
                    case Talisman(var427):
                        enumParam = var427;
                        str = var427;
                    case BagItem(var428):
                        enumParam = var428;
                        str = var428;
                    case __D_Passive:
                        str = null;
                    case Consumable(var430):
                        enumParam = var430;
                        str = var430;
                    case PreciousLoot(var431):
                        enumParam = var431;
                        str = var431;
                    case Meta(var432):
                        enumParam = var432;
                        str = var432;
                    case Perk(var433):
                        enumParam = var433;
                        str = var433;
                    case Skin(var434):
                        enumParam = var434;
                        str = var434;
                    case Head(var435):
                        enumParam = var435;
                        str = var435;
                    case Aspect(var436):
                        enumParam = var436;
                        str = var436;
                    case BossRushStatueUnlock(var437):
                        enumParam = var437;
                        str = var437;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT7: GetText;
                        langT7 = Lang.t;
                        return langT7.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Perk(_):
                var kind24: tool.InventItemKind = this.kind;
                switch (kind24) {
                    case Weapon(var494):
                        enumParam = var494;
                        str = var494;
                    case Active(var495):
                        enumParam = var495;
                        str = var495;
                    case Talisman(var496):
                        enumParam = var496;
                        str = var496;
                    case BagItem(var497):
                        enumParam = var497;
                        str = var497;
                    case __D_Passive:
                        str = null;
                    case Consumable(var499):
                        enumParam = var499;
                        str = var499;
                    case PreciousLoot(var500):
                        enumParam = var500;
                        str = var500;
                    case Meta(var501):
                        enumParam = var501;
                        str = var501;
                    case Perk(var502):
                        enumParam = var502;
                        str = var502;
                    case Skin(var503):
                        enumParam = var503;
                        str = var503;
                    case Head(var504):
                        enumParam = var504;
                        str = var504;
                    case Aspect(var505):
                        enumParam = var505;
                        str = var505;
                    case BossRushStatueUnlock(var506):
                        enumParam = var506;
                        str = var506;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT8: GetText;
                        langT8 = Lang.t;
                        return langT8.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Skin(_):
                var kind27: tool.InventItemKind = this.kind;
                switch (kind27) {
                    case Weapon(var563):
                        enumParam = var563;
                        str = var563;
                    case Active(var564):
                        enumParam = var564;
                        str = var564;
                    case Talisman(var565):
                        enumParam = var565;
                        str = var565;
                    case BagItem(var566):
                        enumParam = var566;
                        str = var566;
                    case __D_Passive:
                        str = null;
                    case Consumable(var568):
                        enumParam = var568;
                        str = var568;
                    case PreciousLoot(var569):
                        enumParam = var569;
                        str = var569;
                    case Meta(var570):
                        enumParam = var570;
                        str = var570;
                    case Perk(var571):
                        enumParam = var571;
                        str = var571;
                    case Skin(var572):
                        enumParam = var572;
                        str = var572;
                    case Head(var573):
                        enumParam = var573;
                        str = var573;
                    case Aspect(var574):
                        enumParam = var574;
                        str = var574;
                    case BossRushStatueUnlock(var575):
                        enumParam = var575;
                        str = var575;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT9: GetText;
                        langT9 = Lang.t;
                        return langT9.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Head(_):
                var kind30: tool.InventItemKind = this.kind;
                switch (kind30) {
                    case Weapon(var632):
                        enumParam = var632;
                        str = var632;
                    case Active(var633):
                        enumParam = var633;
                        str = var633;
                    case Talisman(var634):
                        enumParam = var634;
                        str = var634;
                    case BagItem(var635):
                        enumParam = var635;
                        str = var635;
                    case __D_Passive:
                        str = null;
                    case Consumable(var637):
                        enumParam = var637;
                        str = var637;
                    case PreciousLoot(var638):
                        enumParam = var638;
                        str = var638;
                    case Meta(var639):
                        enumParam = var639;
                        str = var639;
                    case Perk(var640):
                        enumParam = var640;
                        str = var640;
                    case Skin(var641):
                        enumParam = var641;
                        str = var641;
                    case Head(var642):
                        enumParam = var642;
                        str = var642;
                    case Aspect(var643):
                        enumParam = var643;
                        str = var643;
                    case BossRushStatueUnlock(var644):
                        enumParam = var644;
                        str = var644;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT10: GetText;
                        langT10 = Lang.t;
                        return langT10.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case Aspect(_):
                var kind33: tool.InventItemKind = this.kind;
                switch (kind33) {
                    case Weapon(var701):
                        enumParam = var701;
                        str = var701;
                    case Active(var702):
                        enumParam = var702;
                        str = var702;
                    case Talisman(var703):
                        enumParam = var703;
                        str = var703;
                    case BagItem(var704):
                        enumParam = var704;
                        str = var704;
                    case __D_Passive:
                        str = null;
                    case Consumable(var706):
                        enumParam = var706;
                        str = var706;
                    case PreciousLoot(var707):
                        enumParam = var707;
                        str = var707;
                    case Meta(var708):
                        enumParam = var708;
                        str = var708;
                    case Perk(var709):
                        enumParam = var709;
                        str = var709;
                    case Skin(var710):
                        enumParam = var710;
                        str = var710;
                    case Head(var711):
                        enumParam = var711;
                        str = var711;
                    case Aspect(var712):
                        enumParam = var712;
                        str = var712;
                    case BossRushStatueUnlock(var713):
                        enumParam = var713;
                        str = var713;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT11: GetText;
                        langT11 = Lang.t;
                        return langT11.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            case BossRushStatueUnlock(_):
                var kind36: tool.InventItemKind = this.kind;
                switch (kind36) {
                    case Weapon(var770):
                        enumParam = var770;
                        str = var770;
                    case Active(var771):
                        enumParam = var771;
                        str = var771;
                    case Talisman(var772):
                        enumParam = var772;
                        str = var772;
                    case BagItem(var773):
                        enumParam = var773;
                        str = var773;
                    case __D_Passive:
                        str = null;
                    case Consumable(var775):
                        enumParam = var775;
                        str = var775;
                    case PreciousLoot(var776):
                        enumParam = var776;
                        str = var776;
                    case Meta(var777):
                        enumParam = var777;
                        str = var777;
                    case Perk(var778):
                        enumParam = var778;
                        str = var778;
                    case Skin(var779):
                        enumParam = var779;
                        str = var779;
                    case Head(var780):
                        enumParam = var780;
                        str = var780;
                    case Aspect(var781):
                        enumParam = var781;
                        str = var781;
                    case BossRushStatueUnlock(var782):
                        enumParam = var782;
                        str = var782;
                }
                if (str != null) {
                    if (!neutral) {
                        var langT12: GetText;
                        langT12 = Lang.t;
                        return langT12.get(this.getItemData().name, null);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this.getItemData()));
                }
                return "#" + this.toString();
            default:
                return null;
        }
    }

    public function getDefaultPriceWithAffixes(): Int {
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            return this.getBrPriceWithAffixes();
        }
        var overridedMoneyValue: Null<Int> = this.overridedMoneyValue;
        var str: String;
        if (overridedMoneyValue != null) {
            overridedMoneyValue = this.overridedMoneyValue;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case __D_Passive:
                    overridedMoneyValue = 0;
                case Consumable(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case BossRushStatueUnlock(_):
                    overridedMoneyValue = 0;
            }
        }
        var p: Float = cast(overridedMoneyValue, Int);
        var mul: Float = 1.0;
        for (k in this.affixes) {
            var affixById: haxe.ds.StringMap<Dynamic> = Data.affix.byId;
            str = k;
            mul += (cast affixById.get(k) : Rows.AffixRow).costImpact;
        }
        var value: Float = p * mul;
        p = value;
        var itemData = this.getItemData();
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        if (flag2 && this.overridedMoneyValue == null) {
            var value2: Float = this.getRawItemLevel() - 1;
            var value3: Float = value + (cast 100) * value2;
            p = Std.int(value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0));
        }
        return Const.prettifyPrice(p);
    }

    public function getBrPriceWithAffixes(): Int {
        var p: Float = Std.int(cast 1750);
        var mul: Float = 1.0;
        for (k in this.affixes) {
            if ((cast Data.affix.byId.get(k) : Rows.AffixRow).id == "ShopRerolled") {
                mul += 0.1;
            }
        }
        p *= mul;
        return Const.prettifyPrice(p);
    }

    public function getDefaultPriceWithoutAffixes(): Int {
        var overridedMoneyValue: Null<Int> = this.overridedMoneyValue;
        if (overridedMoneyValue != null) {
            overridedMoneyValue = this.overridedMoneyValue;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case __D_Passive:
                    overridedMoneyValue = 0;
                case Consumable(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            overridedMoneyValue = this.getItemData().moneyCost;
                        }
                    }
                case BossRushStatueUnlock(_):
                    overridedMoneyValue = 0;
            }
        }
        var p: Float = cast(overridedMoneyValue, Int);
        var itemData: Rows.ItemRow2 = this.getItemData();
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2: Rows.ItemRow2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        if (flag2) {
            var value: Float = this.getRawItemLevel() - 1;
            var value2: Float = p + (cast 100) * value;
            p = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
        }
        return Const.prettifyPrice(p);
    }

    public function hasTierScaling(): Bool {
        if (this.getItemData().tier1 == null) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.tier2 != null;
    }

    public function isAffectedByTier(owner: Entity, k: String): Bool {
        if (k == null) {
            return false;
        }
        if (this.hasAffix("Colorless")) {
            return owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Brutality") && owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Tactic") && owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Survival");
        }
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            var str: String;
            switch (kind2) {
                case Weapon(var30):
                    enumParam = var30;
                    str = var30;
                case Active(var31):
                    enumParam = var31;
                    str = var31;
                case Talisman(var32):
                    enumParam = var32;
                    str = var32;
                case BagItem(var33):
                    enumParam = var33;
                    str = var33;
                case __D_Passive:
                    str = null;
                case Consumable(var35):
                    enumParam = var35;
                    str = var35;
                case PreciousLoot(var36):
                    enumParam = var36;
                    str = var36;
                case Meta(var37):
                    enumParam = var37;
                    str = var37;
                case Perk(var38):
                    enumParam = var38;
                    str = var38;
                case Skin(var39):
                    enumParam = var39;
                    str = var39;
                case Head(var40):
                    enumParam = var40;
                    str = var40;
                case Aspect(var41):
                    enumParam = var41;
                    str = var41;
                case BossRushStatueUnlock(var42):
                    enumParam = var42;
                    str = var42;
            }
            this._itemData = dataItem.byId.get(str);
        }
        var tier12: String = this._itemData.tier1;
        var str2: String = k;
        var flag: Bool;
        if (tier12 != k) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(var52):
                        enumParam = var52;
                        str2 = var52;
                    case Active(var53):
                        enumParam = var53;
                        str2 = var53;
                    case Talisman(var54):
                        enumParam = var54;
                        str2 = var54;
                    case BagItem(var55):
                        enumParam = var55;
                        str2 = var55;
                    case __D_Passive:
                        str2 = null;
                    case Consumable(var57):
                        enumParam = var57;
                        str2 = var57;
                    case PreciousLoot(var58):
                        enumParam = var58;
                        str2 = var58;
                    case Meta(var59):
                        enumParam = var59;
                        str2 = var59;
                    case Perk(var60):
                        enumParam = var60;
                        str2 = var60;
                    case Skin(var61):
                        enumParam = var61;
                        str2 = var61;
                    case Head(var62):
                        enumParam = var62;
                        str2 = var62;
                    case Aspect(var63):
                        enumParam = var63;
                        str2 = var63;
                    case BossRushStatueUnlock(var64):
                        enumParam = var64;
                        str2 = var64;
                }
                this._itemData = dataItem2.byId.get(str2);
            }
            var tier22: String = this._itemData.tier2;
            str2 = k;
            flag = tier22 == k;
        } else {
            flag = true;
        }
        if (!flag) {
            return false;
        }
        if (this._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(var76):
                    enumParam = var76;
                    str2 = var76;
                case Active(var77):
                    enumParam = var77;
                    str2 = var77;
                case Talisman(var78):
                    enumParam = var78;
                    str2 = var78;
                case BagItem(var79):
                    enumParam = var79;
                    str2 = var79;
                case __D_Passive:
                    str2 = null;
                case Consumable(var81):
                    enumParam = var81;
                    str2 = var81;
                case PreciousLoot(var82):
                    enumParam = var82;
                    str2 = var82;
                case Meta(var83):
                    enumParam = var83;
                    str2 = var83;
                case Perk(var84):
                    enumParam = var84;
                    str2 = var84;
                case Skin(var85):
                    enumParam = var85;
                    str2 = var85;
                case Head(var86):
                    enumParam = var86;
                    str2 = var86;
                case Aspect(var87):
                    enumParam = var87;
                    str2 = var87;
                case BossRushStatueUnlock(var88):
                    enumParam = var88;
                    str2 = var88;
            }
            this._itemData = dataItem3.byId.get(str2);
        }
        var tier13: String = this._itemData.tier1;
        var str3: String = k;
        var flag2: Bool;
        if (tier13 != k) {
            if (this._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(var100):
                        enumParam = var100;
                        str3 = var100;
                    case Active(var101):
                        enumParam = var101;
                        str3 = var101;
                    case Talisman(var102):
                        enumParam = var102;
                        str3 = var102;
                    case BagItem(var103):
                        enumParam = var103;
                        str3 = var103;
                    case __D_Passive:
                        str3 = null;
                    case Consumable(var105):
                        enumParam = var105;
                        str3 = var105;
                    case PreciousLoot(var106):
                        enumParam = var106;
                        str3 = var106;
                    case Meta(var107):
                        enumParam = var107;
                        str3 = var107;
                    case Perk(var108):
                        enumParam = var108;
                        str3 = var108;
                    case Skin(var109):
                        enumParam = var109;
                        str3 = var109;
                    case Head(var110):
                        enumParam = var110;
                        str3 = var110;
                    case Aspect(var111):
                        enumParam = var111;
                        str3 = var111;
                    case BossRushStatueUnlock(var112):
                        enumParam = var112;
                        str3 = var112;
                }
                this._itemData = dataItem4.byId.get(str3);
            }
            var tier23: String = this._itemData.tier2;
            str3 = k;
            flag2 = tier23 == k;
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (flag2) {
            if (this._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = this.kind;
                switch (kind6) {
                    case Weapon(var123):
                        enumParam = var123;
                        str3 = var123;
                    case Active(var124):
                        enumParam = var124;
                        str3 = var124;
                    case Talisman(var125):
                        enumParam = var125;
                        str3 = var125;
                    case BagItem(var126):
                        enumParam = var126;
                        str3 = var126;
                    case __D_Passive:
                        str3 = null;
                    case Consumable(var128):
                        enumParam = var128;
                        str3 = var128;
                    case PreciousLoot(var129):
                        enumParam = var129;
                        str3 = var129;
                    case Meta(var130):
                        enumParam = var130;
                        str3 = var130;
                    case Perk(var131):
                        enumParam = var131;
                        str3 = var131;
                    case Skin(var132):
                        enumParam = var132;
                        str3 = var132;
                    case Head(var133):
                        enumParam = var133;
                        str3 = var133;
                    case Aspect(var134):
                        enumParam = var134;
                        str3 = var134;
                    case BossRushStatueUnlock(var135):
                        enumParam = var135;
                        str3 = var135;
                }
                this._itemData = dataItem5.byId.get(str3);
            }
            var flag4: Bool;
            if (this._itemData.tier1 != null) {
                if (this._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = this.kind;
                    switch (kind7) {
                        case Weapon(var146):
                            enumParam = var146;
                            str3 = var146;
                        case Active(var147):
                            enumParam = var147;
                            str3 = var147;
                        case Talisman(var148):
                            enumParam = var148;
                            str3 = var148;
                        case BagItem(var149):
                            enumParam = var149;
                            str3 = var149;
                        case __D_Passive:
                            str3 = null;
                        case Consumable(var151):
                            enumParam = var151;
                            str3 = var151;
                        case PreciousLoot(var152):
                            enumParam = var152;
                            str3 = var152;
                        case Meta(var153):
                            enumParam = var153;
                            str3 = var153;
                        case Perk(var154):
                            enumParam = var154;
                            str3 = var154;
                        case Skin(var155):
                            enumParam = var155;
                            str3 = var155;
                        case Head(var156):
                            enumParam = var156;
                            str3 = var156;
                        case Aspect(var157):
                            enumParam = var157;
                            str3 = var157;
                        case BossRushStatueUnlock(var158):
                            enumParam = var158;
                            str3 = var158;
                    }
                    this._itemData = dataItem6.byId.get(str3);
                }
                str3 = null;
                flag4 = this._itemData.tier2 != null;
            } else {
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            return true;
        }
        if (this._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = this.kind;
            switch (kind8) {
                case Weapon(var172):
                    enumParam = var172;
                    str3 = var172;
                case Active(var173):
                    enumParam = var173;
                    str3 = var173;
                case Talisman(var174):
                    enumParam = var174;
                    str3 = var174;
                case BagItem(var175):
                    enumParam = var175;
                    str3 = var175;
                case __D_Passive:
                    str3 = null;
                case Consumable(var177):
                    enumParam = var177;
                    str3 = var177;
                case PreciousLoot(var178):
                    enumParam = var178;
                    str3 = var178;
                case Meta(var179):
                    enumParam = var179;
                    str3 = var179;
                case Perk(var180):
                    enumParam = var180;
                    str3 = var180;
                case Skin(var181):
                    enumParam = var181;
                    str3 = var181;
                case Head(var182):
                    enumParam = var182;
                    str3 = var182;
                case Aspect(var183):
                    enumParam = var183;
                    str3 = var183;
                case BossRushStatueUnlock(var184):
                    enumParam = var184;
                    str3 = var184;
            }
            this._itemData = dataItem7.byId.get(str3);
        }
        var tier14: String = this._itemData.tier1;
        var str4: String = k;
        var other: String;
        if (tier14 == k) {
            if (this._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = this.kind;
                switch (kind9) {
                    case Weapon(enumParam241):
                        str4 = enumParam241;
                    case Active(enumParam242):
                        str4 = enumParam242;
                    case Talisman(enumParam243):
                        str4 = enumParam243;
                    case BagItem(enumParam244):
                        str4 = enumParam244;
                    case __D_Passive:
                        str4 = null;
                    case Consumable(enumParam245):
                        str4 = enumParam245;
                    case PreciousLoot(enumParam246):
                        str4 = enumParam246;
                    case Meta(enumParam247):
                        str4 = enumParam247;
                    case Perk(enumParam248):
                        str4 = enumParam248;
                    case Skin(enumParam249):
                        str4 = enumParam249;
                    case Head(enumParam250):
                        str4 = enumParam250;
                    case Aspect(enumParam251):
                        str4 = enumParam251;
                    case BossRushStatueUnlock(enumParam252):
                        str4 = enumParam252;
                }
                this._itemData = dataItem8.byId.get(str4);
            }
            other = this._itemData.tier2;
        } else {
            if (this._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem9 = Data.item;
                var kind10: tool.InventItemKind;
                kind10 = this.kind;
                switch (kind10) {
                    case Weapon(enumParam253):
                        enumParam = enumParam253;
                    case Active(enumParam254):
                        enumParam = enumParam254;
                    case Talisman(enumParam255):
                        enumParam = enumParam255;
                    case BagItem(enumParam256):
                        enumParam = enumParam256;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam257):
                        enumParam = enumParam257;
                    case PreciousLoot(enumParam258):
                        enumParam = enumParam258;
                    case Meta(enumParam259):
                        enumParam = enumParam259;
                    case Perk(enumParam260):
                        enumParam = enumParam260;
                    case Skin(enumParam261):
                        enumParam = enumParam261;
                    case Head(enumParam262):
                        enumParam = enumParam262;
                    case Aspect(enumParam263):
                        enumParam = enumParam263;
                    case BossRushStatueUnlock(enumParam264):
                        enumParam = enumParam264;
                }
                this._itemData = dataItem9.byId.get(enumParam);
            }
            other = this._itemData.tier1;
        }
        return owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId(other);
    }

    public function isTierCategory(k: String): Bool {
        var tier: String = this.getItemData().tier1;
        var str: String = k;
        if (tier != k) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.tier2 == k;
    }

    public function getItemKind(): String {
        var kind: tool.InventItemKind = this.kind;
        var k: String;
        switch (kind) {
            case Weapon(k2):
                k = k2;
                return k2;
            case Active(k2):
                k = k2;
                return k2;
            case Talisman(k2):
                k = k2;
                return k2;
            case BagItem(k2):
                k = k2;
                return k2;
            case __D_Passive:
                return null;
            case Consumable(k2):
                k = k2;
                return k2;
            case PreciousLoot(k2):
                k = k2;
                return k2;
            case Meta(k2):
                k = k2;
                return k2;
            case Perk(k2):
                k = k2;
                return k2;
            case Skin(k2):
                k = k2;
                return k2;
            case Head(k2):
                k = k2;
                return k2;
            case Aspect(k2):
                k = k2;
                return k2;
            case BossRushStatueUnlock(k2):
                k = k2;
                return k2;
            default:
                return null;
        }
    }

    public function isSame(i: tool.InventItem): Bool {
        var enumParam: String;
        var str: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(var8):
                    enumParam = var8;
                    str = var8;
                case Active(var19):
                    enumParam = var19;
                    str = var19;
                case Talisman(var20):
                    enumParam = var20;
                    str = var20;
                case BagItem(var21):
                    enumParam = var21;
                    str = var21;
                case __D_Passive:
                    str = null;
                case Consumable(var23):
                    enumParam = var23;
                    str = var23;
                case PreciousLoot(var24):
                    enumParam = var24;
                    str = var24;
                case Meta(var25):
                    enumParam = var25;
                    str = var25;
                case Perk(var26):
                    enumParam = var26;
                    str = var26;
                case Skin(var27):
                    enumParam = var27;
                    str = var27;
                case Head(var28):
                    enumParam = var28;
                    str = var28;
                case Aspect(var29):
                    enumParam = var29;
                    str = var29;
                case BossRushStatueUnlock(var30):
                    enumParam = var30;
                    str = var30;
            }
            this._itemData = dataItem.byId.get(str);
        }
        var group: Int = this._itemData.group;
        var flag: Bool;
        if (group == 7) {
            if (i._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var iKind2: tool.InventItemKind;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(var39):
                        enumParam = var39;
                        str = var39;
                    case Active(var40):
                        enumParam = var40;
                        str = var40;
                    case Talisman(var41):
                        enumParam = var41;
                        str = var41;
                    case BagItem(var42):
                        enumParam = var42;
                        str = var42;
                    case __D_Passive:
                        str = null;
                    case Consumable(var44):
                        enumParam = var44;
                        str = var44;
                    case PreciousLoot(var45):
                        enumParam = var45;
                        str = var45;
                    case Meta(var46):
                        enumParam = var46;
                        str = var46;
                    case Perk(var47):
                        enumParam = var47;
                        str = var47;
                    case Skin(var48):
                        enumParam = var48;
                        str = var48;
                    case Head(var49):
                        enumParam = var49;
                        str = var49;
                    case Aspect(var50):
                        enumParam = var50;
                        str = var50;
                    case BossRushStatueUnlock(var51):
                        enumParam = var51;
                        str = var51;
                }
                i._itemData = dataItem2.byId.get(str);
            }
            flag = i._itemData.group != 7;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (flag) {
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(var60):
                    enumParam = var60;
                    str = var60;
                case Active(var61):
                    enumParam = var61;
                    str = var61;
                case Talisman(var62):
                    enumParam = var62;
                    str = var62;
                case BagItem(var63):
                    enumParam = var63;
                    str = var63;
                case __D_Passive:
                    str = null;
                case Consumable(var65):
                    enumParam = var65;
                    str = var65;
                case PreciousLoot(var66):
                    enumParam = var66;
                    str = var66;
                case Meta(var67):
                    enumParam = var67;
                    str = var67;
                case Perk(var68):
                    enumParam = var68;
                    str = var68;
                case Skin(var69):
                    enumParam = var69;
                    str = var69;
                case Head(var70):
                    enumParam = var70;
                    str = var70;
                case Aspect(var71):
                    enumParam = var71;
                    str = var71;
                case BossRushStatueUnlock(var72):
                    enumParam = var72;
                    str = var72;
            }
            flag2 = str != i.getKindId();
        } else {
            flag2 = false;
        }
        if (flag2) {
            return false;
        }
        if (this.affixes.length != i.affixes.length) {
            return false;
        }
        var iAffixes: Array<String> = cast i.affixes;
        var k: String = null;
        for (k2 in iAffixes) {
            k = k2;
            if (!this.hasAffix(k)) {
                return false;
            }
        }
        for (k in this.affixes) {
            if (!i.hasAffix(k)) {
                return false;
            }
        }
        return true;
    }

    public function isGroup(g: Int): Bool {
        return this.getItemData().group == g;
    }

    public function getGroup(): Null<Int> {
        if (this.getItemData() == null) {
            return null;
        }
        return this.getItemData().group;
    }

    /** The id of the item's kind, e.g. the `id` of `Weapon(id)`. */
    @:extern public inline function getKindId(): String {
        return switch (this.kind) {
            case Weapon(id): id;
            case Active(id): id;
            case Talisman(id): id;
            case BagItem(id): id;
            case __D_Passive: null;
            case Consumable(id): id;
            case PreciousLoot(id): id;
            case Meta(id): id;
            case Perk(id): id;
            case Skin(id): id;
            case Head(id): id;
            case Aspect(id): id;
            case BossRushStatueUnlock(id): id;
        }
    }

    /** The CastleDB row of this item, looked up on first use. */
    @:extern public inline function getItemData(): Rows.ItemRow2 {
        if (this._itemData == null) {
            var items: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var id: String = this.getKindId();
            this._itemData = items.byId.get(id);
        }
        return this._itemData;
    }

    public function getWeaponData(): Rows.WeaponRow {
        var get3: Dynamic = null;
        var get2: Dynamic;
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            return null;
        }
        try {
            return Cdb.getWeapon(this.getKindId());
        } catch (get2:Dynamic) {
            var altItemKind: String = this.getItemData().commonProps.item;
            if (altItemKind != null) {
                try {
                    return Cdb.getWeapon(altItemKind);
                } catch (get3:Dynamic) {
                    return null;
                }
            } else {
                return null;
            }
        }
    }

    public function getShieldAbsorb(): Float {
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6 || !this.hasTag("Shield")) {
            return 0.0;
        }
        var props: Rows.ItemRowProps = this.getItemData().props;
        var v: Null<Float>;
        if (props.prct == null) {
            v = 0.75;
        } else {
            v = this.getItemData().props.prct;
        }
        if (this.hasAffix("ShieldAbsorb")) {
            var value: Float = cast(v, Float);
            v = value + cast((cast Data.affix.byId.get("ShieldAbsorb") : Rows.AffixRow).props.prct, Float);
        }
        return cast(v, Float);
    }

    public function getBaseWeaponDPS(withCrit: Null<Bool> = false): Int {
        var enumParam:String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            var str: String;
            switch (kind2) {
                case Weapon(var8):
                    enumParam = var8;
                    str = var8;
                case Active(var64):
                    enumParam = var64;
                    str = var64;
                case Talisman(var65):
                    enumParam = var65;
                    str = var65;
                case BagItem(var66):
                    enumParam = var66;
                    str = var66;
                case __D_Passive:
                    str = null;
                case Consumable(var68):
                    enumParam = var68;
                    str = var68;
                case PreciousLoot(var69):
                    enumParam = var69;
                    str = var69;
                case Meta(var70):
                    enumParam = var70;
                    str = var70;
                case Perk(var71):
                    enumParam = var71;
                    str = var71;
                case Skin(var72):
                    enumParam = var72;
                    str = var72;
                case Head(var73):
                    enumParam = var73;
                    str = var73;
                case Aspect(var74):
                    enumParam = var74;
                    str = var74;
                case BossRushStatueUnlock(var75):
                    enumParam = var75;
                    str = var75;
            }
            this._itemData = dataItem.byId.get(str);
        }
        var power: Float;
        var ammo: Null<Int>;
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            return 0;
        }
        var d: Float = 0.0;
        var t: Float = 0.0;
        var wInf: Rows.WeaponRow = this.getWeaponData();
        var i: Int = 0;
        var dmgBonus: Float = 1.0;
        if (this.hasAffix("HeavyDamage")) {
            var propsPrct: Dynamic = (cast Data.affix.byId.get("HeavyDamage") : Rows.AffixRow).props.prct;
            var propsPrct8: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct == null) {
                propsPrct8 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct8 = cast(propsPrct, Float);
                    case TBool:
                        propsPrct8 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct8 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct8 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct8 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct8 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct8 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct8 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                    default:
                        propsPrct8 = 0.0;
                }
            }
            dmgBonus += propsPrct8;
        }
        if (this.hasAffix("HeavyDamageRare")) {
            var propsPrct2: Dynamic = (cast Data.affix.byId.get("HeavyDamageRare") : Rows.AffixRow).props.prct;
            var propsPrct14: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct2 == null) {
                propsPrct14 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct2);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct14 = cast(propsPrct2, Float);
                    case TBool:
                        propsPrct14 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct2;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct14 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct14 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct14 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct14 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct14 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct14 = cast(Std.parseInt("0x" + (propsPrct2 == null ? null : Std.string(propsPrct2)).substr(1, 999)), Int);
                    default:
                        propsPrct14 = 0.0;
                }
            }
            dmgBonus += propsPrct14;
        }
        if (this.hasAffix("MoreDamage")) {
            var propsPrct3: Dynamic = (cast Data.affix.byId.get("MoreDamage") : Rows.AffixRow).props.prct;
            var propsPrct15: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct3 == null) {
                propsPrct15 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct3);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct15 = cast(propsPrct3, Float);
                    case TBool:
                        propsPrct15 = (cast(propsPrct3, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct3;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct15 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct15 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct15 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct15 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct15 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct15 = cast(Std.parseInt("0x" + (propsPrct3 == null ? null : Std.string(propsPrct3)).substr(1, 999)), Int);
                    default:
                        propsPrct15 = 0.0;
                }
            }
            dmgBonus += propsPrct15;
        }
        if (this.hasAffix("DoubleDamage")) {
            var propsPrct4: Dynamic = (cast Data.affix.byId.get("DoubleDamage") : Rows.AffixRow).props.prct;
            var propsPrct16: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct4 == null) {
                propsPrct16 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct4);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct16 = cast(propsPrct4, Float);
                    case TBool:
                        propsPrct16 = (cast(propsPrct4, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct4;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct16 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct16 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct16 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct16 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct16 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct16 = cast(Std.parseInt("0x" + (propsPrct4 == null ? null : Std.string(propsPrct4)).substr(1, 999)), Int);
                    default:
                        propsPrct16 = 0.0;
                }
            }
            dmgBonus += propsPrct16;
        }
        if (this.hasAffix("DoubleDamageFree")) {
            var propsPrct5: Dynamic = (cast Data.affix.byId.get("DoubleDamageFree") : Rows.AffixRow).props.prct;
            var propsPrct17: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct5 == null) {
                propsPrct17 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct5);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct17 = cast(propsPrct5, Float);
                    case TBool:
                        propsPrct17 = (cast(propsPrct5, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct5;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct17 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct17 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct17 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct17 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct17 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct17 = cast(Std.parseInt("0x" + (propsPrct5 == null ? null : Std.string(propsPrct5)).substr(1, 999)), Int);
                    default:
                        propsPrct17 = 0.0;
                }
            }
            dmgBonus += propsPrct17;
        }
        if (this.hasAffix("QuadDamage")) {
            var propsPrct6: Dynamic = (cast Data.affix.byId.get("QuadDamage") : Rows.AffixRow).props.prct;
            var propsPrct18: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct6 == null) {
                propsPrct18 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct6);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct18 = cast(propsPrct6, Float);
                    case TBool:
                        propsPrct18 = (cast(propsPrct6, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct6;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct18 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct18 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct18 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct18 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct18 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct18 = cast(Std.parseInt("0x" + (propsPrct6 == null ? null : Std.string(propsPrct6)).substr(1, 999)), Int);
                    default:
                        propsPrct18 = 0.0;
                }
            }
            dmgBonus += propsPrct18;
        }
        if (this.hasAffix("QuadDamageFree")) {
            var propsPrct7: Dynamic = (cast Data.affix.byId.get("QuadDamageFree") : Rows.AffixRow).props.prct;
            var propsPrct19: Float;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsPrct7 == null) {
                propsPrct19 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct7);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPrct19 = cast(propsPrct7, Float);
                    case TBool:
                        propsPrct19 = (cast(propsPrct7, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct9: Array<Float>;
                        propsPrct9 = propsPrct7;
                        if (propsPrct9.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsPrct19 = propsPrct9[0];
                            } else {
                                var propsPrct10: Float = propsPrct9[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPrct10 * value;
                                propsPrct19 = (Type.typeof(propsPrct9[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag) {
                                propsPrct19 = (propsPrct9[0] + propsPrct9[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct11: Float = propsPrct9[0];
                                    var propsPrct12: Float = propsPrct9[1];
                                    propsPrct19 = propsPrct11 + Math.random() * (propsPrct12 - propsPrct11);
                                } else {
                                    var propsPrct13: Float = propsPrct9[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPrct19 = propsPrct13 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct9[1] - propsPrct13);
                                }
                            }
                        }
                    case TClass(String):
                        propsPrct19 = cast(Std.parseInt("0x" + (propsPrct7 == null ? null : Std.string(propsPrct7)).substr(1, 999)), Int);
                    default:
                        propsPrct19 = 0.0;
                }
            }
            dmgBonus += propsPrct19;
        }
        var chain = wInf.strikeChain;
        var strike = 0;
        while (strike < chain.length) {
            var c = chain[strike++];
            var cPower: Dynamic = c.power;
            var rng:libs.Rand = null;
            if (cPower == null) {
                power = 0.0;
            } else {
                var typeof9: Type.ValueType = Type.typeof(cPower);
                switch (typeof9) {
                    case TInt, TFloat:
                        power = cast(cPower, Float);
                    case TBool:
                        power = (cast(cPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var values: Array<Float> = cPower;
                        power = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                    case TClass(String):
                        power = cast(Std.parseInt("0x" + (cPower == null ? null : Std.string(cPower)).substr(1, 999)), Int);
                    default:
                        power = 0.0;
                }
            }
            var value3: Float = cast 2;
            var critMul: Float;
            var critMul2: Null<Float> = (c.critMul != null ? c.critMul : cast 1);
            critMul = value3 * cast(critMul2, Float);
            var critBonus: Float = 0.0;
            var hasAffix2: Bool = this.hasAffix("SuperCrit");
            if (hasAffix2) {
                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var get2: Dynamic = dataAffix.byId.get("SuperCrit");
                var get5: Rows.AffixRow;
                get5 = get2;
                var props3: Rows.AffixRowProps;
                props3 = get5.props;
                critBonus += cast(props3.prct, Float);
            }
            var hasAffix3: Bool = this.hasAffix("HeavyCrit");
            if (hasAffix3) {
                var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var get3: Dynamic = dataAffix2.byId.get("HeavyCrit");
                var get6: Rows.AffixRow;
                get6 = get3;
                var props4: Rows.AffixRowProps;
                props4 = get6.props;
                critBonus += cast(props4.prct, Float);
            }
            var hasAffix4: Bool = this.hasAffix("MegaCrit");
            if (hasAffix4) {
                var dataAffix3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var get4: Dynamic = dataAffix3.byId.get("MegaCrit");
                var get7: Rows.AffixRow;
                get7 = get4;
                var props5: Rows.AffixRowProps;
                props5 = get7.props;
                critBonus += cast(props5.prct, Float);
            }
            var value4: Float = critMul + critMul * critBonus / dmgBonus;
            critMul = value4;
            var wInfItem: String = wInf.item;
            if (wInfItem == null) {
                d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                if (wInf.strikeChain.length == 1) {
                    var cCoolDown: Float = c.coolDown;
                    var cLockCtrlAfter: Float = c.lockCtrlAfter;
                    var cCharge: Float = c.charge;
                    var cCoolDown4: Float = (cLockCtrlAfter < cCoolDown ? cCoolDown : cLockCtrlAfter);
                    t += cCharge + cCoolDown4;
                } else {
                    t += c.charge + c.lockCtrlAfter;
                }
            } else {
                var props2: Rows.ItemRowProps;
                var props6: Rows.ItemRowProps;
                var props7: Rows.ItemRowProps;
                var cProps3: Rows.StrikeRowProps;
                var infProps: Rows.ItemRowProps;
                var cProps4: Rows.StrikeRowProps;
                var infProps2: Rows.ItemRowProps;
                var infProps3: Rows.ItemRowProps;
                var infProps4: Rows.ItemRowProps;
                var props8: Rows.ItemRowProps;
                var infProps5: Rows.ItemRowProps;
                var cProps24: Rows.StrikeRowProps;
                switch (wInfItem) {
                    case "AlucardShield":
                        if (i < 3) {
                            if (i > 0) {
                                d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                            }
                            t += c.charge + c.lockCtrlAfter;
                        }
                    case "BaseballBat":
                        if (cast(withCrit, Bool)) {
                            if (c.canCrit) {
                                d += power * critMul;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        } else {
                            if (!c.canCrit) {
                                d += power;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        }
                    case "BehemothHammer":
                        d += power * (cast(withCrit, Bool) && c.canCrit ? critMul * 2.0 : 1.0 + c.charge / cast(c.props.threshold, Float));
                        var cCoolDown3: Float = c.coolDown;
                        var cLockCtrlAfter8: Float = c.lockCtrlAfter;
                        var threshold: Null<Float>;
                        if (cast(withCrit, Bool)) {
                            threshold = c.props.threshold;
                        } else {
                            threshold = c.charge;
                        }
                        var threshold2: Float = cast(threshold, Float);
                        var cCoolDown12: Float;
                        if (cLockCtrlAfter8 < cCoolDown3) {
                            cCoolDown12 = cCoolDown3;
                        } else {
                            cCoolDown12 = cLockCtrlAfter8;
                        }
                        t += threshold2 + cCoolDown12;
                    case "Boomerang":
                        var item3 = (wInf : Data.Weapon).item;
                        props2 = item3.props;
                        var hits: Int = cast(props2.count, Int) + 5;
                        var cPower2: Dynamic = c.power;
                        var cPower4: Float;
                        var rng:libs.Rand = null;
                        if (cPower2 == null) {
                            cPower4 = 0.0;
                        } else {
                            var typeof10: Type.ValueType = Type.typeof(cPower2);
                            switch (typeof10) {
                                case TInt, TFloat:
                                    cPower4 = cast(cPower2, Float);
                                case TBool:
                                    cPower4 = (cast(cPower2, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var values: Array<Float> = cPower2;
                                    cPower4 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                case TClass(String):
                                    cPower4 = cast(Std.parseInt("0x" + (cPower2 == null ? null : Std.string(cPower2)).substr(1, 999)), Int);
                                default:
                                    cPower4 = 0.0;
                            }
                        }
                        d += cPower4 * hits;
                        var value5: Float = c.charge + c.coolDown;
                        var item5 = (wInf : Data.Weapon).item;
                        props6 = item5.props;
                        t += value5 + cast(props6.tick, Float) * hits + 0.65;
                    case "CombinedTickScythe":
                        var rightS = tool.InventItem.fromItem("TickScytheRight", this.getRawItemLevel());
                        var leftS = tool.InventItem.fromItem("TickScytheLeft", this.getRawItemLevel());
                        var mult = 1.0 + this.getDamageBonus() * dmgBonus;
                        var baseWeaponDPS: Int = rightS.getBaseWeaponDPS(withCrit);
                        var baseWeaponDPS2: Int = leftS.getBaseWeaponDPS(withCrit);
                        var value6: Float = (baseWeaponDPS + baseWeaponDPS2) / 2.0 * mult;
                        return Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
                    case "ExplosiveCrossBow":
                        var propsPower3: Float;
                        if (cast(withCrit, Bool) && c.canCrit) {
                            propsPower3 = value4 * power;
                        } else {
                            var cProps2: Rows.StrikeRowProps;
                            cProps2 = c.props;
                            var propsPower2: Dynamic = cProps2.power2;
                            var rng:libs.Rand = null;
                            if (propsPower2 == null) {
                                propsPower3 = 0.0;
                            } else {
                                var typeof11: Type.ValueType = Type.typeof(propsPower2);
                                switch (typeof11) {
                                    case TInt, TFloat:
                                        propsPower3 = cast(propsPower2, Float);
                                    case TBool:
                                        propsPower3 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                                    case TClass(Array):
                                        var values: Array<Float> = propsPower2;
                                        propsPower3 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                    case TClass(String):
                                        propsPower3 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                                    default:
                                        propsPower3 = 0.0;
                                }
                            }
                        }
                        d += propsPower3;
                        var cCoolDown5: Float = c.coolDown;
                        var cLockCtrlAfter9: Float = c.lockCtrlAfter;
                        var cCharge3: Float = c.charge;
                        var cCoolDown8: Float;
                        if (cLockCtrlAfter9 < cCoolDown5) {
                            cCoolDown8 = cCoolDown5;
                        } else {
                            cCoolDown8 = cLockCtrlAfter9;
                        }
                        t += cCharge3 + cCoolDown8;
                    case "FlameThrower":
                        if (this._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = this.kind;
                            var enumParam:String;
                            switch (kind3) {
                                case Weapon(enumParam2082):
                                    enumParam = enumParam2082;
                                case Active(enumParam2083):
                                    enumParam = enumParam2083;
                                case Talisman(enumParam2084):
                                    enumParam = enumParam2084;
                                case BagItem(enumParam2085):
                                    enumParam = enumParam2085;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2086):
                                    enumParam = enumParam2086;
                                case PreciousLoot(enumParam2087):
                                    enumParam = enumParam2087;
                                case Meta(enumParam2088):
                                    enumParam = enumParam2088;
                                case Perk(enumParam2089):
                                    enumParam = enumParam2089;
                                case Skin(enumParam2090):
                                    enumParam = enumParam2090;
                                case Head(enumParam2091):
                                    enumParam = enumParam2091;
                                case Aspect(enumParam2092):
                                    enumParam = enumParam2092;
                                case BossRushStatueUnlock(enumParam2093):
                                    enumParam = enumParam2093;
                            }
                            var byId5: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                            this._itemData = byId5.get(enumParam);
                        }
                        var inf = this._itemData;
                        var holdDuration: Float = 5.0;
                        var item4 = (wInf : Data.Weapon).item;
                        props7 = item4.props;
                        var dotDuration: Null<Float> = props7.duration;
                        var cPower3: Dynamic = c.power;
                        var cPower5: Float;
                        var rng:libs.Rand = null;
                        if (cPower3 == null) {
                            cPower5 = 0.0;
                        } else {
                            var typeof12: Type.ValueType = Type.typeof(cPower3);
                            switch (typeof12) {
                                case TInt, TFloat:
                                    cPower5 = cast(cPower3, Float);
                                case TBool:
                                    cPower5 = (cast(cPower3, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var values: Array<Float> = cPower3;
                                    cPower5 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                case TClass(String):
                                    cPower5 = cast(Std.parseInt("0x" + (cPower3 == null ? null : Std.string(cPower3)).substr(1, 999)), Int);
                                default:
                                    cPower5 = 0.0;
                            }
                        }
                        d += cPower5 * holdDuration / cast(c.props.tick, Float) * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        infProps = inf.props;
                        var propsDps: Dynamic = infProps.dps;
                        var propsDps2: Float;
                        var rng:libs.Rand = null;
                        if (propsDps == null) {
                            propsDps2 = 0.0;
                        } else {
                            var typeof13: Type.ValueType = Type.typeof(propsDps);
                            switch (typeof13) {
                                case TInt, TFloat:
                                    propsDps2 = cast(propsDps, Float);
                                case TBool:
                                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var values: Array<Float> = propsDps;
                                    propsDps2 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                case TClass(String):
                                    propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                default:
                                    propsDps2 = 0.0;
                            }
                        }
                        d += propsDps2 * holdDuration * holdDuration / cast(c.props.limit, Float) / cast(inf.props.duration, Float);
                        var cCharge4: Float = c.charge;
                        var value7: Float = cCharge4 + holdDuration;
                        var cLockCtrlAfter10: Float = c.lockCtrlAfter;
                        t += value7 + cLockCtrlAfter10;
                    case "FrostCrossBow":
                        if (cast(withCrit, Bool)) {
                            d += power * critMul * cast(c.props.count, Int);
                            var cCoolDown6: Float = c.coolDown;
                            var cLockCtrlAfter11: Float = c.lockCtrlAfter;
                            var cProps6: Rows.StrikeRowProps;
                            cProps6 = c.props;
                            var propsFullCharge: Float = cast(cProps6.fullCharge, Float);
                            var cCoolDown13: Float = (cLockCtrlAfter11 < cCoolDown6 ? cCoolDown6 : cLockCtrlAfter11);
                            t += propsFullCharge + cCoolDown13;
                        } else {
                            d += power;
                            var cCoolDown7: Float = c.coolDown;
                            var cLockCtrlAfter12: Float = c.lockCtrlAfter;
                            var cCharge5: Float = c.charge;
                            var cCoolDown14: Float = (cLockCtrlAfter12 < cCoolDown7 ? cCoolDown7 : cLockCtrlAfter12);
                            t += cCharge5 + cCoolDown14;
                        }
                    case "GodAxe":
                        if (this._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = this.kind;
                            var enumParam:String;
                            switch (kind4) {
                                case Weapon(enumParam2094):
                                    enumParam = enumParam2094;
                                case Active(enumParam2095):
                                    enumParam = enumParam2095;
                                case Talisman(enumParam2096):
                                    enumParam = enumParam2096;
                                case BagItem(enumParam2097):
                                    enumParam = enumParam2097;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2098):
                                    enumParam = enumParam2098;
                                case PreciousLoot(enumParam2099):
                                    enumParam = enumParam2099;
                                case Meta(enumParam2100):
                                    enumParam = enumParam2100;
                                case Perk(enumParam2101):
                                    enumParam = enumParam2101;
                                case Skin(enumParam2102):
                                    enumParam = enumParam2102;
                                case Head(enumParam2103):
                                    enumParam = enumParam2103;
                                case Aspect(enumParam2104):
                                    enumParam = enumParam2104;
                                case BossRushStatueUnlock(enumParam2105):
                                    enumParam = enumParam2105;
                            }
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                            this._itemData = byId6.get(enumParam);
                        }
                        var inf = this._itemData;
                        infProps3 = inf.props;
                        var propsPower: Dynamic = infProps3.power;
                        var propsPower4: Float;
                        var rng:libs.Rand = null;
                        if (propsPower == null) {
                            propsPower4 = 0.0;
                        } else {
                            var typeof14: Type.ValueType = Type.typeof(propsPower);
                            switch (typeof14) {
                                case TInt, TFloat:
                                    propsPower4 = cast(propsPower, Float);
                                case TBool:
                                    propsPower4 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var values: Array<Float> = propsPower;
                                    propsPower4 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                case TClass(String):
                                    propsPower4 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                                default:
                                    propsPower4 = 0.0;
                            }
                        }
                        d += power + propsPower4;
                        var value8: Float = c.charge + c.coolDown;
                        var cLockCtrlAfter13: Float = c.lockCtrlAfter;
                        var value9: Float = value8 + cLockCtrlAfter13;
                        infProps4 = inf.props;
                        t += value9 + cast(infProps4.castTime, Float);
                    case "HandHook":
                        d += power;
                        if (cast(withCrit, Bool) && c.canCrit) {
                            if (this._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = this.kind;
                                var enumParam:String;
                                switch (kind5) {
                                    case Weapon(enumParam2106):
                                        enumParam = enumParam2106;
                                    case Active(enumParam2107):
                                        enumParam = enumParam2107;
                                    case Talisman(enumParam2108):
                                        enumParam = enumParam2108;
                                    case BagItem(enumParam2109):
                                        enumParam = enumParam2109;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2110):
                                        enumParam = enumParam2110;
                                    case PreciousLoot(enumParam2111):
                                        enumParam = enumParam2111;
                                    case Meta(enumParam2112):
                                        enumParam = enumParam2112;
                                    case Perk(enumParam2113):
                                        enumParam = enumParam2113;
                                    case Skin(enumParam2114):
                                        enumParam = enumParam2114;
                                    case Head(enumParam2115):
                                        enumParam = enumParam2115;
                                    case Aspect(enumParam2116):
                                        enumParam = enumParam2116;
                                    case BossRushStatueUnlock(enumParam2117):
                                        enumParam = enumParam2117;
                                }
                                var byId7: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                this._itemData = byId7.get(enumParam);
                            }
                            var itemData2: Rows.ItemRow2;
                            itemData2 = this._itemData;
                            var propsPower22: Dynamic = itemData2.props.power2;
                            var propsPower5: Float;
                            var rng:libs.Rand = null;
                            if (propsPower22 == null) {
                                propsPower5 = 0.0;
                            } else {
                                var typeof15: Type.ValueType = Type.typeof(propsPower22);
                                switch (typeof15) {
                                    case TInt, TFloat:
                                        propsPower5 = cast(propsPower22, Float);
                                    case TBool:
                                        propsPower5 = (cast(propsPower22, Bool) == true ? 1.0 : 0.0);
                                    case TClass(Array):
                                        var values: Array<Float> = propsPower22;
                                        propsPower5 = values.length == 1 ? values[0] : (values[0] + values[1]) * 0.5;
                                    case TClass(String):
                                        propsPower5 = cast(Std.parseInt("0x" + (propsPower22 == null ? null : Std.string(propsPower22)).substr(1, 999)), Int);
                                    default:
                                        propsPower5 = 0.0;
                                }
                            }
                            d += propsPower5 * critMul;
                        }
                        t += c.charge + c.lockCtrlAfter;
                    case "HeavyBow":
                        d += power;
                        if (cast(withCrit, Bool)) {
                            d += power * critMul;
                        }
                        t += c.charge + c.lockCtrlAfter;
                    case "LaserGlaive":
                        {
                            {
                                var i: Int = 0;
                                if (this._itemData == null) {
                                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind6: tool.InventItemKind = this.kind;
                                    var enumParam:String;
                                    switch (kind6) {
                                        case Weapon(enumParam2118):
                                            enumParam = enumParam2118;
                                        case Active(enumParam2119):
                                            enumParam = enumParam2119;
                                        case Talisman(enumParam2120):
                                            enumParam = enumParam2120;
                                        case BagItem(enumParam2121):
                                            enumParam = enumParam2121;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2122):
                                            enumParam = enumParam2122;
                                        case PreciousLoot(enumParam2123):
                                            enumParam = enumParam2123;
                                        case Meta(enumParam2124):
                                            enumParam = enumParam2124;
                                        case Perk(enumParam2125):
                                            enumParam = enumParam2125;
                                        case Skin(enumParam2126):
                                            enumParam = enumParam2126;
                                        case Head(enumParam2127):
                                            enumParam = enumParam2127;
                                        case Aspect(enumParam2128):
                                            enumParam = enumParam2128;
                                        case BossRushStatueUnlock(enumParam2129):
                                            enumParam = enumParam2129;
                                    }
                                    var byId8: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                                    this._itemData = byId8.get(enumParam);
                                }
                                var itemData3 = this._itemData;
                                props8 = itemData3.props;
                                var bonus2: Null<Float> = props8.bonus;
                                var bonus3: Int = Std.int(cast(bonus2, Float));
                                while (i < bonus3) {
                                    i++;
                                    d += power;
                                }
                            }
                            if (cast(withCrit, Bool)) {
                                var strikeIndex = 0;
                                var cProps7: Rows.StrikeRowProps;
                                cProps7 = c.props;
                                var propsCount: Null<Int> = cProps7.count;
                                if (this._itemData == null) {
                                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind7: tool.InventItemKind = this.kind;
                                    var enumParam:String;
                                    switch (kind7) {
                                        case Weapon(enumParam2130):
                                            enumParam = enumParam2130;
                                        case Active(enumParam2131):
                                            enumParam = enumParam2131;
                                        case Talisman(enumParam2132):
                                            enumParam = enumParam2132;
                                        case BagItem(enumParam2133):
                                            enumParam = enumParam2133;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2134):
                                            enumParam = enumParam2134;
                                        case PreciousLoot(enumParam2135):
                                            enumParam = enumParam2135;
                                        case Meta(enumParam2136):
                                            enumParam = enumParam2136;
                                        case Perk(enumParam2137):
                                            enumParam = enumParam2137;
                                        case Skin(enumParam2138):
                                            enumParam = enumParam2138;
                                        case Head(enumParam2139):
                                            enumParam = enumParam2139;
                                        case Aspect(enumParam2140):
                                            enumParam = enumParam2140;
                                        case BossRushStatueUnlock(enumParam2141):
                                            enumParam = enumParam2141;
                                    }
                                    var byId9: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                                    this._itemData = byId9.get(enumParam);
                                }
                                var bonusValue = cast(this._itemData.props.bonus, Float);
                                var total = cast(propsCount, Int) - Std.int(bonusValue);
                                while (strikeIndex < total) {
                                    var i = strikeIndex++;
                                    var cProps8: Rows.StrikeRowProps;
                                    cProps8 = c.props;
                                    d += power * Math.pow(cast(cProps8.pct, Float), i) * critMul;
                                }
                            }
                        }
                        var cCoolDown9: Float = c.coolDown;
                        var cLockCtrlAfter16: Float = c.lockCtrlAfter;
                        var cCharge6: Float = c.charge;
                        var cCoolDown15: Float;
                        if (cLockCtrlAfter16 < cCoolDown9) {
                            cCoolDown15 = cCoolDown9;
                        } else {
                            cCoolDown15 = cLockCtrlAfter16;
                        }
                        t += cCharge6 + cCoolDown15;
                    case "Lightning":
                        if (cast(withCrit, Bool)) {
                            var cProps9: Rows.StrikeRowProps;
                            cProps9 = c.props;
                            var value10: Float = power * cast(cProps9.limit, Float);
                            var cProps10: Rows.StrikeRowProps;
                            cProps10 = c.props;
                            var propsThreshold: Float = cast(cProps10.threshold, Float);
                            d += value10 * (propsThreshold + (1.0 - cast(c.props.threshold, Float)) * critMul);
                            var value11: Float = c.charge + c.lockCtrlAfter;
                            var cProps12: Rows.StrikeRowProps;
                            cProps12 = c.props;
                            var propsTick: Float = cast(cProps12.tick, Float);
                            var cProps13: Rows.StrikeRowProps;
                            cProps13 = c.props;
                            t += value11 + propsTick * (cast(cProps13.limit, Float) - 2.0);
                        } else {
                            var cProps14: Rows.StrikeRowProps;
                            cProps14 = c.props;
                            var value12: Float = power * cast(cProps14.limit, Float);
                            var cProps15: Rows.StrikeRowProps;
                            cProps15 = c.props;
                            d += value12 * cast(cProps15.threshold, Float);
                            var value13: Float = c.charge + c.lockCtrlAfter;
                            var cProps16: Rows.StrikeRowProps;
                            cProps16 = c.props;
                            var propsTick2: Float = cast(cProps16.tick, Float);
                            var cProps17: Rows.StrikeRowProps;
                            cProps17 = c.props;
                            var value14: Float = propsTick2 * cast(cProps17.limit, Float);
                            var cProps18: Rows.StrikeRowProps;
                            cProps18 = c.props;
                            t += value13 + value14 * (cast(cProps18.threshold, Float) - 0.1);
                        }
                    case "MagicBow":
                        if (this._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind8: tool.InventItemKind = this.kind;
                            var enumParam:String;
                            switch (kind8) {
                                case Weapon(enumParam2142):
                                    enumParam = enumParam2142;
                                case Active(enumParam2143):
                                    enumParam = enumParam2143;
                                case Talisman(enumParam2144):
                                    enumParam = enumParam2144;
                                case BagItem(enumParam2145):
                                    enumParam = enumParam2145;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2146):
                                    enumParam = enumParam2146;
                                case PreciousLoot(enumParam2147):
                                    enumParam = enumParam2147;
                                case Meta(enumParam2148):
                                    enumParam = enumParam2148;
                                case Perk(enumParam2149):
                                    enumParam = enumParam2149;
                                case Skin(enumParam2150):
                                    enumParam = enumParam2150;
                                case Head(enumParam2151):
                                    enumParam = enumParam2151;
                                case Aspect(enumParam2152):
                                    enumParam = enumParam2152;
                                case BossRushStatueUnlock(enumParam2153):
                                    enumParam = enumParam2153;
                            }
                            var byId10: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                            this._itemData = byId10.get(enumParam);
                        }
                        var inf = this._itemData;
                        infProps5 = inf.props;
                        var value15: Float = power * cast(infProps5.count, Int);
                        var hasAffix5: Bool = this.hasAffix("DoubleBullets");
                        d += value15 * (hasAffix5 ? 2 : 1) * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        t += c.charge + c.lockCtrlAfter;
                    case "MultiCrossBowOffHand":
                        d += (cast(withCrit, Bool) && c.canCrit ? power * critMul * cast(c.props.count, Int) : power * cast(c.props.count, Int));
                        t += c.charge + c.lockCtrlAfter;
                    case "PreciseBow":
                        d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        if (cast(withCrit, Bool)) {
                            var cLockCtrlAfter21: Float = c.lockCtrlAfter;
                            var cCoolDown10: Float = c.coolDown;
                            var cProps21: Rows.StrikeRowProps;
                            cProps21 = c.props;
                            var value16: Float = cast(cProps21.fullCharge, Float) * cast(c.props.scale, Float);
                            var cLockCtrlAfter2: Float = (cCoolDown10 < cLockCtrlAfter21 ? cLockCtrlAfter21 : cCoolDown10);
                            t += value16 + cLockCtrlAfter2;
                        } else {
                            var cLockCtrlAfter22: Float = c.lockCtrlAfter;
                            var cCoolDown11: Float = c.coolDown;
                            var cCharge7: Float = c.charge;
                            var cLockCtrlAfter4: Float = (cCoolDown11 < cLockCtrlAfter22 ? cLockCtrlAfter22 : cCoolDown11);
                            t += cCharge7 + cLockCtrlAfter4;
                        }
                    case "SkulBone":
                        if (cast(withCrit, Bool)) {
                            d += power * (c.canCrit ? critMul * cast(c.props.count, Int) : 1.0);
                            t += c.charge + c.lockCtrlAfter;
                        } else {
                            if (!c.canCrit) {
                                d += power;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        }
                    case "SonicCrossbow":
                        if (this._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind9: tool.InventItemKind = this.kind;
                            var enumParam:String;
                            switch (kind9) {
                                case Weapon(enumParam2154):
                                    enumParam = enumParam2154;
                                case Active(enumParam2155):
                                    enumParam = enumParam2155;
                                case Talisman(enumParam2156):
                                    enumParam = enumParam2156;
                                case BagItem(enumParam2157):
                                    enumParam = enumParam2157;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2158):
                                    enumParam = enumParam2158;
                                case PreciousLoot(enumParam2159):
                                    enumParam = enumParam2159;
                                case Meta(enumParam2160):
                                    enumParam = enumParam2160;
                                case Perk(enumParam2161):
                                    enumParam = enumParam2161;
                                case Skin(enumParam2162):
                                    enumParam = enumParam2162;
                                case Head(enumParam2163):
                                    enumParam = enumParam2163;
                                case Aspect(enumParam2164):
                                    enumParam = enumParam2164;
                                case BossRushStatueUnlock(enumParam2165):
                                    enumParam = enumParam2165;
                            }
                            var byId11: haxe.ds.StringMap<Dynamic> = dataItem8.byId;
                            this._itemData = byId11.get(enumParam);
                        }
                        var itemData4 = this._itemData;
                        ammo = itemData4.commonProps.ammo;
                        d += power * cast(ammo, Int) * (cast(withCrit, Bool) ? critMul : 1.0);
                        t += c.charge + cast(c.props.tick, Float) * (cast(ammo, Int) - 1);
                    case "TentacleWhip":
                        if (c != wInf.strikeChain[(cast(withCrit, Bool) ? 1 : 2)]) {
                            d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                            t += c.charge + c.lockCtrlAfter;
                        }
                    default:
                        d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        if (wInf.strikeChain.length == 1) {
                            var cCoolDown2: Float = c.coolDown;
                            var cLockCtrlAfter3: Float = c.lockCtrlAfter;
                            var cCharge2: Float = c.charge;
                            var cCoolDown16: Float = (cLockCtrlAfter3 < cCoolDown2 ? cCoolDown2 : cLockCtrlAfter3);
                            t += cCharge2 + cCoolDown16;
                        } else {
                            t += c.charge + c.lockCtrlAfter;
                        }
                }
            }
            i++;
        }
        d *= 1.0 + this.getDamageBonus();
        d *= dmgBonus;
        d /= t;
        return Std.int((d > 0.0 ? d + 0.5 : (d < 0.0 ? d - 0.5 : 0.0)));
    }

    public function getBaseShieldDamage(withCrit: Null<Bool> = false): Float {
        var wInf: Rows.WeaponRow = this.getWeaponData();
        var c: { @:optional var animId: String; @:optional var animSpd: Null<Float>; var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; var fxId: String; var fxProps: Rows.WeaponRowStrikeChainFxProps; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; var power: Dynamic; var props: Rows.WeaponRowStrikeChainProps; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: Rows.WeaponRowStrikeChainSfxProps; @:optional var sfxRelease: String; } = wInf.strikeChain[0];
        var cPower: Dynamic = c.power;
        var pow: Float;
        if (cPower == null) {
            pow = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(cPower);
            switch (typeof) {
                case TInt, TFloat:
                    pow = cast(cPower, Float);
                case TBool:
                    pow = (cast(cPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            pow = 0.0;
                        } else {
                            var cPower2: String = (cPower == null ? null : Std.string(cPower));
                            pow = cast(Std.parseInt("0x" + cPower2.substr(1, 999)), Int);
                        }
                    } else {
                        var cPower3: Array<Float>;
                        cPower3 = cPower;
                        if (cPower3.length == 1) {
                            pow = cPower3[0];
                        } else {
                            pow = (cPower3[0] + cPower3[1]) * 0.5;
                        }
                    }
                default:
                    pow = 0.0;
            }
        }
        if (c.canCrit && cast(withCrit, Bool)) {
            pow *= 2.0 * cast(c.critMul != null ? c.critMul : cast 1, Float) * (this.hasAffix("HeavyCrit") ? 1.0 + cast((cast Data.affix.byId.get("HeavyCrit") : Rows.AffixRow).props.prct, Float) : 1.0) * (this.hasAffix("SuperCrit") ? 1.0 + cast((cast Data.affix.byId.get("SuperCrit") : Rows.AffixRow).props.prct, Float) : 1.0);
        }
        return pow * (1.0 + this.getDamageBonus());
    }

    public function activeHasDamage(): Bool {
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) {
        return this.getItemData().props.power != null;
        }
        return false;
    }

    public function getBaseActiveDamage(): Float {
        var inf: Rows.ItemRow2 = this.getItemData();
        if (inf.props.power == null) {
            return 0.0;
        }
        if (inf.id == "DiverseDeckJuggernaut") {
            var hero: en.Hero;
            if (pr.Game.ME != null) {
                hero = pr.Game.ME.hero;
            } else {
                hero = null;
            }
            if (hero != null) {
                var hero2: en.Hero;
                if (pr.Game.ME != null) {
                    hero2 = pr.Game.ME.hero;
                } else {
                    hero2 = null;
                }
                var tier: Int;
                tier = hero2.getRelevantTierFor(this);
                var propsPower: Dynamic;
                propsPower = inf.props.power;
                var propsPower3: Float;
                if (propsPower == null) {
                    propsPower3 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            propsPower3 = cast(propsPower, Float);
                        case TBool:
                            propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    propsPower3 = 0.0;
                                } else {
                                    var propsPower4: String;
                                    if (propsPower == null) {
                                        propsPower4 = null;
                                    } else {
                                        propsPower4 = Std.string(propsPower);
                                    }
                                    propsPower3 = cast(Std.parseInt("0x" + propsPower4.substr(1, 999)), Int);
                                }
                            } else {
                                var propsPower5: Array<Float>;
                                propsPower5 = propsPower;
                                var rangeRng: libs.Rand = null;
                                if (propsPower5.length == 1) {
                                    if (Cdb.NO_RANDOM) {
                                        propsPower3 = propsPower5[0];
                                    } else {
                                        var propsPower6: Float;
                                        propsPower6 = propsPower5[0];
                                        var value: Float;
                                        if (rangeRng == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float;
                                            seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value2: Float;
                                        value2 = propsPower6 * value;
                                        var value3: Float;
                                        if (Type.typeof(propsPower5[0]) == Type.ValueType.TInt) {
                                            value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                        } else {
                                            value3 = value2;
                                        }
                                        propsPower3 = value3;
                                    }
                                } else {
                                    if (rangeRng == null) {
                                        var propsPower7: Float;
                                        propsPower7 = propsPower5[0];
                                        var rangeUpper: Float = propsPower5[1];
                                        propsPower3 = propsPower7 + Math.random() * (rangeUpper - propsPower7);
                                    } else {
                                        var propsPower8: Float;
                                        propsPower8 = propsPower5[0];
                                        var seed2: Float;
                                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed2;
                                        propsPower3 = propsPower8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower5[1] - propsPower8);
                                    }
                                }
                            }
                        default:
                            propsPower3 = 0.0;
                    }
                }
                var scale: Float;
                scale = 1.0 + propsPower3 * (tier - 1);
                var commonPropsScaledValueCap: Null<Float>;
                commonPropsScaledValueCap = inf.commonProps.scaledValueCap;
                var commonPropsScaledValueCap2: Float;
                if (commonPropsScaledValueCap == null) {
                    commonPropsScaledValueCap2 = 0.0;
                } else {
                    var typeof3: Type.ValueType;
                    typeof3 = Type.typeof(commonPropsScaledValueCap);
                    switch (typeof3) {
                        case TInt, TFloat:
                            commonPropsScaledValueCap2 = cast(commonPropsScaledValueCap, Float);
                        case TBool:
                            commonPropsScaledValueCap2 = (cast(commonPropsScaledValueCap, Bool) == true ? 1.0 : 0.0);
                        case TClass(var186):
                            if (var186 != hl.types.ArrayBase) {
                                if (var186 != String) {
                                    commonPropsScaledValueCap2 = 0.0;
                                } else {
                                    var commonPropsScaledValueCap3: String;
                                    if (commonPropsScaledValueCap == null) {
                                        commonPropsScaledValueCap3 = null;
                                    } else {
                                        commonPropsScaledValueCap3 = Std.string(commonPropsScaledValueCap);
                                    }
                                    commonPropsScaledValueCap2 = cast(Std.parseInt("0x" + commonPropsScaledValueCap3.substr(1, 999)), Int);
                                }
                            } else {
                                var commonPropsScaledValueCap4: Array<Float>;
                                commonPropsScaledValueCap4 = cast cast commonPropsScaledValueCap;
                                var rangeRng2: libs.Rand = null;
                                if (commonPropsScaledValueCap4.length == 1) {
                                    if (Cdb.NO_RANDOM) {
                                        commonPropsScaledValueCap2 = commonPropsScaledValueCap4[0];
                                    } else {
                                        var commonPropsScaledValueCap5: Float;
                                        commonPropsScaledValueCap5 = commonPropsScaledValueCap4[0];
                                        var value4: Float;
                                        if (rangeRng2 == null) {
                                            value4 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed3: Float;
                                            seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                            rangeRng2.seed = seed3;
                                            value4 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value5: Float;
                                        value5 = commonPropsScaledValueCap5 * value4;
                                        var value6: Float;
                                        if (Type.typeof(commonPropsScaledValueCap4[0]) == Type.ValueType.TInt) {
                                            value6 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                                        } else {
                                            value6 = value5;
                                        }
                                        commonPropsScaledValueCap2 = value6;
                                    }
                                } else {
                                    if (rangeRng2 == null) {
                                        var commonPropsScaledValueCap6: Float;
                                        commonPropsScaledValueCap6 = commonPropsScaledValueCap4[0];
                                        var rangeUpper2: Float = commonPropsScaledValueCap4[1];
                                        commonPropsScaledValueCap2 = commonPropsScaledValueCap6 + Math.random() * (rangeUpper2 - commonPropsScaledValueCap6);
                                    } else {
                                        var commonPropsScaledValueCap7: Float;
                                        commonPropsScaledValueCap7 = commonPropsScaledValueCap4[0];
                                        var seed4: Float;
                                        seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed4;
                                        commonPropsScaledValueCap2 = commonPropsScaledValueCap7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (commonPropsScaledValueCap4[1] - commonPropsScaledValueCap7);
                                    }
                                }
                            }
                        default:
                            commonPropsScaledValueCap2 = 0.0;
                    }
                }
                var scale2: Float;
                if (scale < 0.0) {
                    scale2 = 0.0;
                } else {
                    if (commonPropsScaledValueCap2 < scale) {
                        scale2 = commonPropsScaledValueCap2;
                    } else {
                        scale2 = scale;
                    }
                }
                scale = scale2;
                var hero3: en.Hero;
                if (pr.Game.ME != null) {
                    hero3 = pr.Game.ME.hero;
                } else {
                    hero3 = null;
                }
                var bonusLife: Int;
                bonusLife = hero3.bonusLife;
                var hero4: en.Hero;
                if (pr.Game.ME != null) {
                    hero4 = pr.Game.ME.hero;
                } else {
                    hero4 = null;
                }
                var life: Null<Int>;
                if (hero4.inventory.hasItem(inf.id)) {
                    life = 0;
                } else {
                    life = inf.props.life;
                }
                var value7: Float;
                value7 = bonusLife + cast(life, Int);
                var r: Int;
                r = Std.int(value7 * scale);
                var damageBonus: Float;
                damageBonus = this.getDamageBonus();
                return Std.int(r * (1.0 + damageBonus));
            }
        }
        var propsPower2: Dynamic = inf.props.power;
        var propsPower9: Float;
        if (propsPower2 == null) {
            propsPower9 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof4) {
                case TInt, TFloat:
                    propsPower9 = cast(propsPower2, Float);
                case TBool:
                    propsPower9 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var335):
                    if (var335 != hl.types.ArrayBase) {
                        if (var335 != String) {
                            propsPower9 = 0.0;
                        } else {
                            var propsPower10: String;
                            if (propsPower2 == null) {
                                propsPower10 = null;
                            } else {
                                propsPower10 = Std.string(propsPower2);
                            }
                            propsPower9 = cast(Std.parseInt("0x" + propsPower10.substr(1, 999)), Int);
                        }
                    } else {
                        var propsPower11: Array<Float>;
                        propsPower11 = propsPower2;
                        if (propsPower11.length == 1) {
                            propsPower9 = propsPower11[0];
                        } else {
                            propsPower9 = (propsPower11[0] + propsPower11[1]) * 0.5;
                        }
                    }
                default:
                    propsPower9 = 0.0;
            }
        }
        return propsPower9 * (1.0 + this.getDamageBonus());
    }

    public function activeHasDPS(): Bool {
        var itemData: Rows.ItemRow2 = this.getItemData();
        if (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) {
        return this.getItemData().props.dps != null;
        }
        return false;
    }

    public function getBaseActiveDPS(): Float {
        if (this.getItemData().props.dps == null) {
            return 0.0;
        }
        var propsDps: Dynamic = this.getItemData().props.dps;
        var propsDps2: Float;
        if (propsDps == null) {
            propsDps2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsDps);
            switch (typeof) {
                case TInt, TFloat:
                    propsDps2 = cast(propsDps, Float);
                case TBool:
                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            propsDps2 = 0.0;
                        } else {
                            var propsDps3: String = (propsDps == null ? null : Std.string(propsDps));
                            propsDps2 = cast(Std.parseInt("0x" + propsDps3.substr(1, 999)), Int);
                        }
                    } else {
                        var propsDps4: Array<Float>;
                        propsDps4 = propsDps;
                        if (propsDps4.length == 1) {
                            propsDps2 = propsDps4[0];
                        } else {
                            propsDps2 = (propsDps4[0] + propsDps4[1]) * 0.5;
                        }
                    }
                default:
                    propsDps2 = 0.0;
            }
        }
        return propsDps2 * (1.0 + this.getDamageBonus());
    }

    public function getPetBaseActiveDPS(): Float {
        var inf: Rows.ItemRow2 = this.getItemData();
        var infId: String = inf.id;
        var total: Float;
        var atkTime: Float;
        var catSkill: Array<Rows.MobSkillRow>;
        switch (infId) {
            case "CatAttack", "SpawnCat":
                var cat: Rows.MobRow = Data.mob.byId.get("S_Cat");
                total = 0.0;
                atkTime = 0.0;
                catSkill = cast cat.skill;
            default:
                return 0.0;
        }
        for (skill in catSkill) {
            if (skill.id != "teleportJump") {
                var skillPower: Dynamic;
                skillPower = skill.power;
                var skillPower2: Float;
                if (skillPower == null) {
                    skillPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(skillPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            skillPower2 = cast(skillPower, Float);
                        case TBool:
                            skillPower2 = (cast(skillPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var26):
                            if (var26 != hl.types.ArrayBase) {
                                if (var26 != String) {
                                    skillPower2 = 0.0;
                                } else {
                                    var skillPower3: String = (skillPower == null ? null : Std.string(skillPower));
                                    skillPower2 = cast(Std.parseInt("0x" + skillPower3.substr(1, 999)), Int);
                                }
                            } else {
                                var skillPower4: Array<Float>;
                                skillPower4 = skillPower;
                                var skillPower5: Float = (skillPower4.length == 1 ? skillPower4[0] : (skillPower4[0] + skillPower4[1]) * 0.5);
                                skillPower2 = skillPower5;
                            }
                        default:
                            skillPower2 = 0.0;
                    }
                }
                total += skillPower2 * 2.0;
                var skillCoolDown: Float;
                skillCoolDown = skill.coolDown;
                var skillLockAiAfter: Float;
                skillLockAiAfter = skill.lockAiAfter;
                var skillCharge: Float;
                skillCharge = skill.charge;
                var skillCoolDown2: Float = (skillLockAiAfter < skillCoolDown ? skillCoolDown : skillLockAiAfter);
                atkTime += skillCharge + skillCoolDown2;
            }
        }
        if (total > 0.0 && atkTime > 0.0) {
            return total / atkTime * (1.0 + this.getDamageBonus());
        }
        return 0.0;
    }

    public function canHaveSynergy(): Bool {
        var itemData: Rows.ItemRow2 = this.getItemData();
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var itemData2: Rows.ItemRow2 = this.getItemData();
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == 7;
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (!flag2) {
            flag3 = this.getItemData().group == 12;
        } else {
            flag3 = true;
        }
        if (!flag3) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.group == 15;
    }

    public function countSynergy(synergy: String, trigger: Bool): Int {
        var c: Int = 0;
        var inf: Rows.ItemRow2 = this.getItemData();
        if (inf == null) {
            return c;
        }
        var sTag: { var tag: String; var trigger: Bool; };
        for (sTag2 in (cast inf.synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
            sTag = sTag2;
            if (sTag.tag == synergy && sTag.trigger == trigger) {
                c++;
            }
        }
        for (k in this.affixes) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataAffix = Data.affix;
            var get2: Rows.AffixRow;
            get2 = dataAffix.byId.get(k);
            for (sTag in (cast get2.synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
                if (sTag.tag == synergy && sTag.trigger == trigger) {
                    c++;
                }
            }
        }
        return c;
    }
}
