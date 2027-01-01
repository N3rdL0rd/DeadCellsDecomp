// This file has been completely decompiled.
package tool;

import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import tool.Weapon;

class InventItem implements hxbit.Serializable {
    public static var DEFAULT_TIER_IF_NULL: Int = 1;

    public static function fromItem(k: String, iLevel: Null<Int>): tool.InventItem {
        var ik: tool.InventItemKind = null;
        var inf = Data.item.byId.get(k);
        if (inf == null) {
            throw "Invalid ItemKind: " + k;
        }
        if (!(inf.group != Data.Item_group.DeployedTrap && inf.group != Data.Item_group.Grenade && inf.group != Data.Item_group.SideKick && inf.group != Data.Item_group.Power)) {
            ik = tool.InventItemKind.Active(k);
        } else {
            if (inf.group == Data.Item_group.BagItem) {
                ik = tool.InventItemKind.BagItem(k);
            } else {
                if (inf.group == Data.Item_group.Consumable) {
                    ik = tool.InventItemKind.Consumable(k);
                } else {
                    if (inf.group == Data.Item_group.PreciousLoot) {
                        ik = tool.InventItemKind.PreciousLoot(k);
                    } else {
                        if (!(inf.group != Data.Item_group.Melee && inf.group != Data.Item_group.Ranged && inf.group != Data.Item_group.Shield)) {
                            ik = tool.InventItemKind.Weapon(k);
                        } else {
                            if (inf.group == Data.Item_group.Talisman) {
                                ik = tool.InventItemKind.Talisman(k);
                            } else {
                                if (inf.group == Data.Item_group.Perk) {
                                    ik = tool.InventItemKind.Perk(k);
                                } else {
                                    if (inf.group == Data.Item_group.Meta) {
                                        ik = tool.InventItemKind.Meta(k);
                                    } else {
                                        if (inf.group == Data.Item_group.Skin) {
                                            ik = tool.InventItemKind.Skin(k);
                                        } else {
                                            if (inf.group == Data.Item_group.Head) {
                                                ik = tool.InventItemKind.Head(k);
                                            } else {
                                                if (inf.group == Data.Item_group.Aspect) {
                                                    ik = tool.InventItemKind.Aspect(k);
                                                } else {
                                                    if (inf.group == Data.Item_group.BossRushStatueUnlock) {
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
            throw 'Cannot convert $k(${inf.group.toInt()}) into InventItem';
        }
        var i: tool.InventItem = new tool.InventItem(ik);
        if (iLevel != null) {
            i.setItemLevel(cast(iLevel, Int));
        }
        i.getItemData();
        var hasTier: Bool;
        if (i._itemData.tier1Id == null) {
            hasTier = i.getItemData().tier2Id != null;
        } else {
            hasTier = true;
        }
        var flag2: Bool;
        if (!hasTier) {
            var itemData: Data.Item = i.getItemData();
            if (itemData.group != Data.Item_group.DeployedTrap && itemData.group != Data.Item_group.Grenade && itemData.group != Data.Item_group.SideKick && itemData.group != Data.Item_group.Power) {
                i.getItemData();
                var itemData2: Data.Item;
                itemData2 = i._itemData;
                flag2 = itemData2.group == Data.Item_group.Melee || itemData2.group == Data.Item_group.Ranged || itemData2.group == Data.Item_group.Shield;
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
            var itemData3: Data.Item = i.getItemData();
            if (itemData3.group != Data.Item_group.DeployedTrap && itemData3.group != Data.Item_group.Grenade && itemData3.group != Data.Item_group.SideKick && itemData3.group != Data.Item_group.Power) {
                i.getItemData();
                var itemData4: Data.Item;
                itemData4 = i._itemData;
                flag3 = itemData4.group == Data.Item_group.Melee || itemData4.group == Data.Item_group.Ranged || itemData4.group == Data.Item_group.Shield;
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
        var hasAmmo: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kindId: String;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            flag = kindId != null;
                    }
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kindId: String;
                var kind3: tool.InventItemKind = this.kind;
                switch (kind3) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                this._itemData = dataItem.byId.get(kindId);
            }
            hasAmmo = this._itemData.commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (hasAmmo) {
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
    public var _itemData: Data.Item;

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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var maxAmmo2: Int = (hasAmmo && !this.hasTag("ManualAmmoRefill") ? this.getMaxAmmo() : 0);
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = this.getKindId() != null;
        }
        var hasAmmo2: Bool;
        if (flag3) {
            hasAmmo2 = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo2 = false;
        }
        var maxAmmo3: Int;
        if (hasAmmo2) {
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

    public static function canBeUpgraded(i: Data.Item): Bool {
        return i.group == Data.Item_group.DeployedTrap || i.group == Data.Item_group.Grenade || i.group == Data.Item_group.Power || i.group == Data.Item_group.Melee || i.group == Data.Item_group.Ranged || i.group == Data.Item_group.Shield;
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
            var aInf: Dynamic = dataAffix.byId.get(k);
            if (aInf == null) {
                this.affixes.remove(k);
            }
        }
        for (k in this.inactiveAffixes.copy()) {
            var dataAffix2 = Data.affix;
            var aInf2: Dynamic = dataAffix2.byId.get(k);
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
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
            }
            flag = enumParam != null;
        } else {
            flag = false;
        }
        var enumParam2: String;
        var hasAmmo: Bool;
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
            hasAmmo = i._itemData.commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var ammo3: Int;
        if (hasAmmo) {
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
                            case Weapon(id):
                                enumParam2 = id;
                            case Active(id):
                                enumParam2 = id;
                            case Talisman(id):
                                enumParam2 = id;
                            case BagItem(id):
                                enumParam2 = id;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(id):
                                enumParam2 = id;
                            case PreciousLoot(id):
                                enumParam2 = id;
                            case Meta(id):
                                enumParam2 = id;
                            case Perk(id):
                                enumParam2 = id;
                            case Skin(id):
                                enumParam2 = id;
                            case Head(id):
                                enumParam2 = id;
                            case Aspect(id):
                                enumParam2 = id;
                            case BossRushStatueUnlock(id):
                                enumParam2 = id;
                        }
                        this._itemData = dataItem2.byId.get(enumParam2);
                    }
                    var list: Array<Data.Item_legendAffixes>;
                    list = ([] : Array<Data.Item_legendAffixes>);
                    for (legendAffixe in this._itemData.legendAffixes.castArray()) {
                        enumParam2 = a;
                        if (legendAffixe.affixId.toString() == a) {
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
                            case Weapon(id):
                                enumParam2 = id;
                            case Active(id):
                                enumParam2 = id;
                            case Talisman(id):
                                enumParam2 = id;
                            case BagItem(id):
                                enumParam2 = id;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(id):
                                enumParam2 = id;
                            case PreciousLoot(id):
                                enumParam2 = id;
                            case Meta(id):
                                enumParam2 = id;
                            case Perk(id):
                                enumParam2 = id;
                            case Skin(id):
                                enumParam2 = id;
                            case Head(id):
                                enumParam2 = id;
                            case Aspect(id):
                                enumParam2 = id;
                            case BossRushStatueUnlock(id):
                                enumParam2 = id;
                        }
                        i._itemData = dataItem3.byId.get(enumParam2);
                    }
                    var list2: Array<Data.Item_legendAffixes>;
                    list2 = ([] : Array<Data.Item_legendAffixes>);
                    for (legendAffixe2 in i._itemData.legendAffixes.castArray()) {
                        enumParam2 = a;
                        if (legendAffixe2.affixId.toString() == a) {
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
            var otherItem: tool.InventItem = tool.InventItem.fromItem(this.getItemData().commonProps.itemId.toString(), null);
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
            if (Data.affix.byId.get(k).group != Data.Affix_group.Basic && Data.affix.byId.get(k).group != Data.Affix_group.Advanced) {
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
        if (this.getItemData().group != Data.Item_group.Talisman) {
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
            return (this.getItemData().group == Data.Item_group.Talisman ? 1 : 0);
        }
        var value: Float = (this.getAdjustedItemLevel() + 1) / 3.0;
        if (value >= 0.0) {
            return Std.int(value);
        }
        var value2: Int = Std.int(value);
        return (value == value2 ? value2 : value2 - 1);
    }

    public function getStatBonusCount(): Int {
        if (this.getItemData().group == Data.Item_group.Talisman) {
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
        var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("ForgeRerollCost"));
        var values: Array<Float> = (truelleData == null ? null : truelleData.value0);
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
        var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("ForgeRefineCost"));
        var defaultPriceWithAffixes2: Float = defaultPriceWithAffixes;
        var values: Array<Float> = (truelleData == null ? null : truelleData.value0);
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
        return statBonusCount * (this.getItemData().group == Data.Item_group.Talisman ? 0.05 : 0.01);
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
        var itemData: Data.Item = this._itemData;
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2: Data.Item = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        if (!flag) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.group == Data.Item_group.Talisman;
    }

    public function hasDamageReduction(): Bool {
        if (!this.hasAffix("DefensiveItem")) {
            if (!this.hasDamageBonus()) {
                this.getItemData();
            } else {
                return false;
            }
            var itemData: Data.Item = this._itemData;
            var flag: Bool;
            if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
                this.getItemData();
                var itemData2: Data.Item;
                itemData2 = this._itemData;
                flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
            } else {
                flag = true;
            }
            if (!flag) {
                this.getItemData();
            } else {
                return true;
            }
            return this._itemData.group == Data.Item_group.Talisman;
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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var maxAmmo3: Int;
        if (hasAmmo) {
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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (!hasAmmo) {
            return 0;
        }
        var commonPropsAmmo: Int = cast(this.getItemData().commonProps.ammo, Int);
        var power: Null<Int>;
        if (this.hasTag("LimitedAmmo") && !this.hasTag("NoAmmoPerk") && !this.hasTag("VeryFewAmmo")) {
            var hero: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
            if (hero != null) {
                var hero2: en.Hero = (pr.Game.ME != null ? pr.Game.ME.hero : null);
                if (hero2.inventory.hasItem("P_Ammo")) {
                    power = Data.item.byId.get("P_Ammo").props.power;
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
        var power2: Null<Int> = (this.hasAffix("ExtraAmmo") ? Data.affix.byId.get("ExtraAmmo").props.power : 0);
        var n4: Int = n3 + cast(power2, Int);
        var power3: Null<Int> = (this.hasAffix("ExtraAmmoFew") ? Data.affix.byId.get("ExtraAmmoFew").props.power : 0);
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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (!hasAmmo || this.hasTag("ManualAmmoRefill")) {
            return;
        }
        var n: Int = this.getMaxAmmo();
        var ammos: Array<en.loot.Ammo> = level.getEntities(en.loot.Ammo);
        for (e in ammos) {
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
        var hasAmmo2: Bool;
        if (flag3) {
            hasAmmo2 = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo2 = false;
        }
        var ammo: Int;
        if (hasAmmo2) {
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
        var itemData: Data.Item = this.getItemData();
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2: Data.Item = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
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
            return Const.prettifyPrice(this.getDefaultPriceWithAffixes() * cast(Data.item.byId.get("Recycling2").props.prct, Float));
        }
        var recycleCount: Int = (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numRecycling >= 0) ? pr.Game.ME.data.cgData.numRecycling :
Main.ME.user.itemMeta.getRecycleCount();
        if (recycleCount > 0 && this.hasAffix("StartItem")) {
            return 1;
        }
        var defaultPriceWithAffixes: Float = this.getDefaultPriceWithAffixes();
        var prct: Null<Float> = recycleCount == 2 ?
Data.item.byId.get("Recycling2").props.prct : (recycleCount == 1 ?
Data.item.byId.get("Recycling1").props.prct : cast 0);
        var prct2: Float = cast(prct, Float);
        defaultPriceWithAffixes *= prct2;
        return Const.prettifyPrice(defaultPriceWithAffixes);
    }

    public function canReceiveAffixes(): Bool {
        var itemData: Data.Item = this.getItemData();
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2: Data.Item = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
        } else {
            flag2 = true;
        }
        if (flag2) {
            return !this.hasTag("NoAffix");
        }
        return false;
    }

    public function canReceiveAffix(k: String): Bool {
        var affix: Data.Affix;
        var commonProps: Data.Affix_commonProps;
        var affix2: Data.Affix;
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        var itemData4: Data.Item;
        var itemData5: Data.Item;
        var itemData6: Data.Item;
        if (k == null || !this.canReceiveAffixes()) return false;
        var aInf = Data.affix.byId.get(k);
        if (!aInf.allowStacking && this.hasAffix(k)) {
            return false;
        }
        var countDamageAffixes: Int = 0;
        var fa: Data.Affix_forbiddenAffixes = null;
        for (fa2 in aInf.forbiddenAffixes.castArray()) {
            fa = fa2;
            if (this.hasAffix(fa.affixId.toString())) {
                return false;
            }
        }
        var k1_2: String;
        for (k in this.affixes) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
            var byId: haxe.ds.StringMap<Dynamic> = dataAffix.byId;
            affix = dataAffix.byId.get(k);
            commonProps = affix.commonProps;
            if (cast(affix.commonProps.isDmgAffix, Bool)) {
                countDamageAffixes++;
            }
            var affixById: haxe.ds.StringMap<Dynamic> = Data.affix.byId;
            k1_2 = k;
            affix2 = affixById.get(k);
            for (fa in affix2.forbiddenAffixes.castArray()) {
                k1_2 = fa.affixId.toString();
                if (k1_2 == aInf.id.toString()) {
                    return false;
                }
            }
        }
        if (aInf.bonusItem != null) {
            for (i in aInf.bonusItem.castArray()) {
                if (i.itemId.toString() == this.getKindId()) {
                    return true;
                }
            }
        }
        if (aInf.itemRestriction != null) {
            var aInfItemRestriction: Int = cast(aInf.itemRestriction, Int);
            switch (aInfItemRestriction) {
                case 0:
                    itemData = this.getItemData();
                    if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
                        return false;
                    }
                case 1:
                    itemData2 = this.getItemData();
                    if (itemData2.group != Data.Item_group.DeployedTrap && itemData2.group != Data.Item_group.Grenade && itemData2.group != Data.Item_group.SideKick && itemData2.group != Data.Item_group.Power) {
                        return false;
                    }
                case 2:
                    itemData3 = this.getItemData();
                    var flag: Bool;
                    if (itemData3.group != Data.Item_group.Melee && itemData3.group != Data.Item_group.Ranged && itemData3.group != Data.Item_group.Shield) {
                        itemData4 = this.getItemData();
                        flag = !(itemData4.group == Data.Item_group.DeployedTrap || itemData4.group == Data.Item_group.Grenade || itemData4.group == Data.Item_group.SideKick || itemData4.group == Data.Item_group.Power);
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        return false;
                    }
                case 3:
                    if (this.getItemData().group != Data.Item_group.Talisman) {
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
            if (itemData5.group != Data.Item_group.Melee && itemData5.group != Data.Item_group.Ranged && itemData5.group != Data.Item_group.Shield) {
                itemData6 = this.getItemData();
                flag2 = !(itemData6.group == Data.Item_group.DeployedTrap || itemData6.group == Data.Item_group.Grenade || itemData6.group == Data.Item_group.SideKick || itemData6.group == Data.Item_group.Power);
            } else {
                flag2 = false;
            }
            if (flag2) {
                return false;
            }
        }
        for (i in aInf.forbiddenItem.castArray()) {
            if (i.itemId.toString() == this.getKindId()) {
                return false;
            }
        }
        var t: Data.Item_tags = null;
        for (t2 in aInf.forbiddenTags.castArray()) {
            t = t2;
            if (this.hasTag(t.tagId.toString())) {
                return false;
            }
        }
        for (t in aInf.requiredTags.castArray()) {
            if (!this.hasTag(t.tagId.toString())) {
                return false;
            }
        }
        if (cast(aInf.commonProps.isDmgAffix, Bool) && countDamageAffixes >= Std.int(cast 2)) {
            return false;
        }
        return true;
    }

    public function hasTag(k: String): Bool {
        var inf: Data.Item = this.getItemData();
        if (inf == null) {
            return false;
        }
        var tags: Array<Data.Item_tags> = inf.tags;
        var tagIndex: Int = 0;
        while (tagIndex < tags.length) {
            if (tags[tagIndex++].tagId.toString() == k) {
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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = this.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var flag3: Bool;
        if (hasAmmo && !this.hasTag("ManualAmmoRefill")) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                flag3 = this.getKindId() != null;
            }
            var hasAmmo: Bool;
            if (flag3) {
                hasAmmo = this.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            var maxAmmo3: Int;
            if (hasAmmo) {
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
        if (this.get_pairedItem() != null && cast(Data.affix.byId.get(k).commonProps.syncBetweenPairedItems, Bool)) {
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
        var kindId: String;
        if (!this.isHealing()) {
            kindId = this.getKindId();
        } else {
            return true;
        }
        return kindId == "FlaskRefill";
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
                var kindId: String;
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
                        kindId = this.getKindId();
                    } else {
                        return false;
                    }
                    return largeHealingKind != kindId;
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
            var itemData: Data.Item = this.getItemData();
            str2 = (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield ? "Ski" : "Wea") + this.posID + "-";
        } else {
            str2 = "";
        }
        var str3: String = str + str2;
        var kind6: tool.InventItemKind = this.kind;
        var enumParam2: String;
        switch (kind6) {
            case Weapon(id):
                enumParam2 = id;
            case Active(id):
                enumParam2 = id;
            case Talisman(id):
                enumParam2 = id;
            case BagItem(id):
                enumParam2 = id;
            case __D_Passive:
                enumParam2 = "";
            case Consumable(id):
                enumParam2 = id;
            case PreciousLoot(id):
                enumParam2 = id;
            case Meta(id):
                enumParam2 = id;
            case Perk(id):
                enumParam2 = id;
            case Skin(id):
                enumParam2 = id;
            case Head(id):
                enumParam2 = id;
            case Aspect(id):
                enumParam2 = id;
            case BossRushStatueUnlock(id):
                enumParam2 = id;
        }
        var str4: String = str3 + enumParam2;
        var enumParam3: String;
        var itemData2: Data.Item = this.getItemData();
        var flag: Bool;
        if (itemData2.group != Data.Item_group.Melee && itemData2.group != Data.Item_group.Ranged && itemData2.group != Data.Item_group.Shield) {
            var itemData3: Data.Item = this.getItemData();
            flag = itemData3.group == Data.Item_group.DeployedTrap || itemData3.group == Data.Item_group.Grenade || itemData3.group == Data.Item_group.SideKick || itemData3.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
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
        var itemData: Data.Item = this.getItemData();
        if (itemData.group != Data.Item_group.DeployedTrap && itemData.group != Data.Item_group.Grenade && itemData.group != Data.Item_group.SideKick && itemData.group != Data.Item_group.Power) {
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
        var itemData: Data.Item = this.getItemData();
        if (itemData.group != Data.Item_group.DeployedTrap && itemData.group != Data.Item_group.Grenade && itemData.group != Data.Item_group.SideKick && itemData.group != Data.Item_group.Power) {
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
                    var kindId:String;
                    switch (kind3) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem.byId.get(kindId);
                }
                langT12 = langT.get(this._itemData.gameplayDesc, null);
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem2 = Data.item;
                    var kind4: tool.InventItemKind;
                    var kind4 = this.kind;
                    var kindId:String;
                    switch (kind4) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem2.byId.get(kindId);
                }
                langT12 = langT2.get(this._itemData.gameplayDesc, null);
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem3 = Data.item;
                    var kind5: tool.InventItemKind;
                    var kind5 = this.kind;
                    var kindId:String;
                    switch (kind5) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem3.byId.get(kindId);
                }
                langT12 = langT3.get(this._itemData.gameplayDesc, null);
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem4 = Data.item;
                    var kind6: tool.InventItemKind;
                    var kind6 = this.kind;
                    var kindId:String;
                    switch (kind6) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem4.byId.get(kindId);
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
                    var kindId:String;
                    switch (kind7) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem5.byId.get(kindId);
                }
                langT12 = langT5.get(this._itemData.gameplayDesc, null);
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem6 = Data.item;
                    var kind8: tool.InventItemKind;
                    var kind8 = this.kind;
                    var kindId:String;
                    switch (kind8) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem6.byId.get(kindId);
                }
                langT12 = langT6.get(this._itemData.gameplayDesc, null);
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem7 = Data.item;
                    var kind9: tool.InventItemKind;
                    var kind9 = this.kind;
                    var kindId:String;
                    switch (kind9) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem7.byId.get(kindId);
                }
                langT12 = langT7.get(this._itemData.gameplayDesc, null);
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem8 = Data.item;
                    var kind10: tool.InventItemKind;
                    var kind10 = this.kind;
                    var kindId:String;
                    switch (kind10) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem8.byId.get(kindId);
                }
                langT12 = langT8.get(this._itemData.gameplayDesc, null);
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem9 = Data.item;
                    var kind11: tool.InventItemKind;
                    var kind11 = this.kind;
                    var kindId:String;
                    switch (kind11) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem9.byId.get(kindId);
                }
                langT12 = langT9.get(this._itemData.gameplayDesc, null);
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem10 = Data.item;
                    var kind12: tool.InventItemKind;
                    var kind12 = this.kind;
                    var kindId:String;
                    switch (kind12) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem10.byId.get(kindId);
                }
                langT12 = langT10.get(this._itemData.gameplayDesc, null);
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem11 = Data.item;
                    var kind13: tool.InventItemKind;
                    var kind13 = this.kind;
                    var kindId:String;
                    switch (kind13) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem11.byId.get(kindId);
                }
                langT12 = langT11.get(this._itemData.gameplayDesc, null);
            case BossRushStatueUnlock(_):
                langT12 = null;
        }
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            var kindId:String;
            switch (kind14) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            this._itemData = dataItem12.byId.get(kindId);
        }
        var props: Data.Item_props = this._itemData.props;
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            var kindId:String;
            switch (kind15) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            this._itemData = dataItem13.byId.get(kindId);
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
                    var kindId:String;
                    switch (kind3) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem.byId.get(kindId);
                }
                langT13 = langT.get(this._itemData.ambiantDesc, null);
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem2 = Data.item;
                    var kind4: tool.InventItemKind;
                    var kind4 = this.kind;
                    var kindId:String;
                    switch (kind4) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem2.byId.get(kindId);
                }
                langT13 = langT2.get(this._itemData.ambiantDesc, null);
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem3 = Data.item;
                    var kind5: tool.InventItemKind;
                    var kind5 = this.kind;
                    var kindId:String;
                    switch (kind5) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem3.byId.get(kindId);
                }
                langT13 = langT3.get(this._itemData.ambiantDesc, null);
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem4 = Data.item;
                    var kind6: tool.InventItemKind;
                    var kind6 = this.kind;
                    var kindId:String;
                    switch (kind6) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem4.byId.get(kindId);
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
                    var kindId:String;
                    switch (kind7) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem5.byId.get(kindId);
                }
                langT13 = langT5.get(this._itemData.ambiantDesc, null);
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem6 = Data.item;
                    var kind8: tool.InventItemKind;
                    var kind8 = this.kind;
                    var kindId:String;
                    switch (kind8) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem6.byId.get(kindId);
                }
                langT13 = langT6.get(this._itemData.ambiantDesc, null);
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem7 = Data.item;
                    var kind9: tool.InventItemKind;
                    var kind9 = this.kind;
                    var kindId:String;
                    switch (kind9) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem7.byId.get(kindId);
                }
                langT13 = langT7.get(this._itemData.ambiantDesc, null);
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem8 = Data.item;
                    var kind10: tool.InventItemKind;
                    var kind10 = this.kind;
                    var kindId:String;
                    switch (kind10) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem8.byId.get(kindId);
                }
                langT13 = langT8.get(this._itemData.ambiantDesc, null);
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem9 = Data.item;
                    var kind11: tool.InventItemKind;
                    var kind11 = this.kind;
                    var kindId:String;
                    switch (kind11) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem9.byId.get(kindId);
                }
                langT13 = langT9.get(this._itemData.ambiantDesc, null);
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem10 = Data.item;
                    var kind12: tool.InventItemKind;
                    var kind12 = this.kind;
                    var kindId:String;
                    switch (kind12) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem10.byId.get(kindId);
                }
                langT13 = langT10.get(this._itemData.ambiantDesc, null);
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem11 = Data.item;
                    var kind13: tool.InventItemKind;
                    var kind13 = this.kind;
                    var kindId:String;
                    switch (kind13) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem11.byId.get(kindId);
                }
                langT13 = langT11.get(this._itemData.ambiantDesc, null);
            case BossRushStatueUnlock(_):
                var langT12: GetText = Lang.t;
                if (this._itemData == null) {
                    var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var dataItem12 = Data.item;
                    var kind14: tool.InventItemKind;
                    var kind14 = this.kind;
                    var kindId:String;
                    switch (kind14) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    this._itemData = dataItem12.byId.get(kindId);
                }
                langT13 = langT12.get(this._itemData.ambiantDesc, null);
        }
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            var kindId:String;
            switch (kind15) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            this._itemData = dataItem13.byId.get(kindId);
        }
        var props: Data.Item_props = this._itemData.props;
        if (this._itemData == null) {
            var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind16: tool.InventItemKind = this.kind;
            var kindId:String;
            switch (kind16) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            this._itemData = dataItem14.byId.get(kindId);
        }
        return this._replaceVars(langT13, [props, this._itemData.commonProps], null, null);
    }

    public function getAffixDesc(k: String): String {
        var inf = Data.affix.byId.get(k);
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
        var out2: String;
        var inf: Data.Item = this.getItemData();
        var t: Int = (((hero == null ? tool.InventItem.DEFAULT_TIER_IF_NULL : hero.getRelevantTierFor(this))) : Int) + cast(extraTier, Int);
        for (e in parts) {
            if (((i % 2) : Int) == 0) {
                out2 = out + e;
                out = out2;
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
            } else if (e.charAt(0)=="*"){ var kindId:String;
                kindId = this.getKindId();
                if (kindId == null) {
                    var str2: String = "Missing specific scaling method for field " + k;
                    var str3: String = str2 + " in ";
                    throw str3 + this.getKindId();
                }
                switch (kindId) {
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
                        var v4_2: Float = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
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
                        var v4:Float;                                     if (v4_2 < commonPropsScaledValueCap4) {
                            v4 = commonPropsScaledValueCap4;
                        } else {
                            if (partProp6 < v4_2) {
                                v4 = partProp6;
                            } else {
                                v4 = v4_2;
                            }
                        }
                        v=v4;
                    case "Lightning", "LightningWhip", "MagnetGrenade", "ThunderShield", "Wings":
                        if (k == "ShockAffectDuration") {
                            var resolve: Data.Truelle = Data.truelle.resolve(k, null);
                            var resolve3: Data.Truelle;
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
                        var v4_3: Float = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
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
                        var v4:Float;                                     if (v4_3 < partProp7) {
                            v4 = partProp7;
                        } else {
                            if (commonPropsScaledValueCap6 < v4_3) {
                                v4 = commonPropsScaledValueCap6;
                            } else {
                                v4 = v4_3;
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
                        if(hasFood) v *= (1.0 + cast((cast Data.item.byId.get("P_Food"):Data.Item).props.prct2,Float));
                    }
                    var kindId:String;
                    var kind = this.kind;
                    switch (kind) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    if(kindId=="SpeedRunner" && cast(inf.props.prct2,Float)<v) v=cast(inf.props.prct2,Float); v*=100.0; } if(inf.commonProps.ceilToolTipValues==true){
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
            flag = this._itemData.tier1Id != null;
        } else {
            flag = false;
        }
        if (flag) {
            return this.getHtmlName(this.getItemData().tier1Id.toString());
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
                    return ItemTools.getBlueprintLocalizedName((this.getItemData()));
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
            mul += (cast affixById.get(k) : Data.Affix).costImpact;
        }
        var value: Float = p * mul;
        p = value;
        var itemData = this.getItemData();
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2 = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
        } else {
            flag2 = true;
        }
        if (flag2 && this.overridedMoneyValue == null) {
            var prevRawItemLevel: Float = this.getRawItemLevel() - 1;
            var value3: Float = value + (cast 100) * prevRawItemLevel;
            p = Std.int(value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0));
        }
        return Const.prettifyPrice(p);
    }

    public function getBrPriceWithAffixes(): Int {
        var p: Float = Std.int(cast 1750);
        var mul: Float = 1.0;
        for (k in this.affixes) {
            if (Data.affix.byId.get(k).id == Data.AffixKind.ShopRerolled) {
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
        var itemData: Data.Item = this.getItemData();
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2: Data.Item = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
        } else {
            flag2 = true;
        }
        if (flag2) {
            var prevRawItemLevel: Float = this.getRawItemLevel() - 1;
            var value2: Float = p + (cast 100) * prevRawItemLevel;
            p = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
        }
        return Const.prettifyPrice(p);
    }

    public function hasTierScaling(): Bool {
        if (this.getItemData().tier1Id == null) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.tier2Id != null;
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
        var tier12: String = this._itemData.tier1Id.toString();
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
            var tier22: String = this._itemData.tier2Id.toString();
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
        var tier13: String = this._itemData.tier1Id.toString();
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
            var tier23: String = this._itemData.tier2Id.toString();
            str3 = k;
            flag2 = tier23 == k;
        } else {
            flag2 = true;
        }
        var noTier: Bool;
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
            var hasTier: Bool;
            if (this._itemData.tier1Id != null) {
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
                hasTier = this._itemData.tier2Id != null;
            } else {
                hasTier = false;
            }
            noTier = !hasTier;
        } else {
            noTier = false;
        }
        if (noTier) {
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
        var tier14: String = this._itemData.tier1Id.toString();
        var str4: String = k;
        var other: String;
        if (tier14 == k) {
            if (this._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = this.kind;
                switch (kind9) {
                    case Weapon(id):
                        str4 = id;
                    case Active(id):
                        str4 = id;
                    case Talisman(id):
                        str4 = id;
                    case BagItem(id):
                        str4 = id;
                    case __D_Passive:
                        str4 = null;
                    case Consumable(id):
                        str4 = id;
                    case PreciousLoot(id):
                        str4 = id;
                    case Meta(id):
                        str4 = id;
                    case Perk(id):
                        str4 = id;
                    case Skin(id):
                        str4 = id;
                    case Head(id):
                        str4 = id;
                    case Aspect(id):
                        str4 = id;
                    case BossRushStatueUnlock(id):
                        str4 = id;
                }
                this._itemData = dataItem8.byId.get(str4);
            }
            other = this._itemData.tier2Id.toString();
        } else {
            if (this._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem9 = Data.item;
                var kind10: tool.InventItemKind;
                kind10 = this.kind;
                switch (kind10) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                this._itemData = dataItem9.byId.get(enumParam);
            }
            other = this._itemData.tier1Id.toString();
        }
        return owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId(other);
    }

    public function isTierCategory(k: String): Bool {
        var tier: String = this.getItemData().tier1Id.toString();
        var str: String = k;
        if (tier != k) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.tier2Id.toString() == k;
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
        var group: Int = this._itemData.group.toInt();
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
            flag = i._itemData.group != Data.Item_group.Talisman;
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
        return this.getItemData().group.toInt() == g;
    }

    public function getGroup(): Null<Int> {
        if (this.getItemData() == null) {
            return null;
        }
        return this.getItemData().group.toInt();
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
    @:extern public inline function getItemData(): Data.Item {
        if (this._itemData == null) {
            var items: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var id: String = this.getKindId();
            this._itemData = items.byId.get(id);
        }
        return this._itemData;
    }

    public function getWeaponData(): Data.Weapon {
        var get3: Dynamic = null;
        var get2: Dynamic;
        var itemData: Data.Item = this.getItemData();
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            return null;
        }
        try {
            return Cdb.getWeapon(this.getKindId());
        } catch (get2:Dynamic) {
            var altItemKind: String = this.getItemData().commonProps.itemId.toString();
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
        var itemData: Data.Item = this.getItemData();
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield || !this.hasTag("Shield")) {
            return 0.0;
        }
        var props: Data.Item_props = this.getItemData().props;
        var v: Null<Float>;
        if (props.prct == null) {
            v = 0.75;
        } else {
            v = this.getItemData().props.prct;
        }
        if (this.hasAffix("ShieldAbsorb")) {
            var value: Float = cast(v, Float);
            v = value + cast(Data.affix.byId.get("ShieldAbsorb").props.prct, Float);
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
        var itemData: Data.Item = this._itemData;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            return 0;
        }
        var d: Float = 0.0;
        var t: Float = 0.0;
        var wInf: Data.Weapon = this.getWeaponData();
        var i: Int = 0;
        var dmgBonus: Float = 1.0;
        if (this.hasAffix("HeavyDamage")) {
            var propsPrct: Dynamic = Data.affix.byId.get("HeavyDamage").props.prct;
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
            var propsPrct2: Dynamic = Data.affix.byId.get("HeavyDamageRare").props.prct;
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
            var propsPrct3: Dynamic = Data.affix.byId.get("MoreDamage").props.prct;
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
            var propsPrct4: Dynamic = Data.affix.byId.get("DoubleDamage").props.prct;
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
            var propsPrct5: Dynamic = Data.affix.byId.get("DoubleDamageFree").props.prct;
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
            var propsPrct6: Dynamic = Data.affix.byId.get("QuadDamage").props.prct;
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
            var propsPrct7: Dynamic = Data.affix.byId.get("QuadDamageFree").props.prct;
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
                var affix: Data.Affix;
                affix = get2;
                var props3: Data.Affix_props;
                props3 = affix.props;
                critBonus += cast(props3.prct, Float);
            }
            var hasAffix3: Bool = this.hasAffix("HeavyCrit");
            if (hasAffix3) {
                var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var get3: Dynamic = dataAffix2.byId.get("HeavyCrit");
                var affix: Data.Affix;
                affix = get3;
                var props4: Data.Affix_props;
                props4 = affix.props;
                critBonus += cast(props4.prct, Float);
            }
            var hasAffix4: Bool = this.hasAffix("MegaCrit");
            if (hasAffix4) {
                var dataAffix3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var get4: Dynamic = dataAffix3.byId.get("MegaCrit");
                var affix: Data.Affix;
                affix = get4;
                var props5: Data.Affix_props;
                props5 = affix.props;
                critBonus += cast(props5.prct, Float);
            }
            var critMul3: Float = critMul + critMul * critBonus / dmgBonus;
            critMul = critMul3;
            var wInfItem: String = wInf.itemId.toString();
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
                var props2: Data.Item_props;
                var props6: Data.Item_props;
                var props7: Data.Item_props;
                var cProps3: Data.Weapon_strikeChain_props;
                var infProps: Data.Item_props;
                var cProps4: Data.Weapon_strikeChain_props;
                var infProps2: Data.Item_props;
                var infProps3: Data.Item_props;
                var infProps4: Data.Item_props;
                var props8: Data.Item_props;
                var infProps5: Data.Item_props;
                var cProps24: Data.Weapon_strikeChain_props;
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
                        var item3 = wInf.item;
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
                        var item5 = wInf.item;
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
                            propsPower3 = critMul3 * power;
                        } else {
                            var cProps2: Data.Weapon_strikeChain_props;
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
                            var kindId:String;
                            switch (kind3) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId5: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                            this._itemData = byId5.get(kindId);
                        }
                        var inf = this._itemData;
                        var holdDuration: Float = 5.0;
                        var item4 = wInf.item;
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
                            var cProps6: Data.Weapon_strikeChain_props;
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
                            var kindId:String;
                            switch (kind4) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                            this._itemData = byId6.get(kindId);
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
                                var kindId:String;
                                switch (kind5) {
                                    case Weapon(id):
                                        kindId = id;
                                    case Active(id):
                                        kindId = id;
                                    case Talisman(id):
                                        kindId = id;
                                    case BagItem(id):
                                        kindId = id;
                                    case __D_Passive:
                                        kindId = null;
                                    case Consumable(id):
                                        kindId = id;
                                    case PreciousLoot(id):
                                        kindId = id;
                                    case Meta(id):
                                        kindId = id;
                                    case Perk(id):
                                        kindId = id;
                                    case Skin(id):
                                        kindId = id;
                                    case Head(id):
                                        kindId = id;
                                    case Aspect(id):
                                        kindId = id;
                                    case BossRushStatueUnlock(id):
                                        kindId = id;
                                }
                                var byId7: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                this._itemData = byId7.get(kindId);
                            }
                            var itemData2: Data.Item;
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
                                    var kindId:String;
                                    switch (kind6) {
                                        case Weapon(id):
                                            kindId = id;
                                        case Active(id):
                                            kindId = id;
                                        case Talisman(id):
                                            kindId = id;
                                        case BagItem(id):
                                            kindId = id;
                                        case __D_Passive:
                                            kindId = null;
                                        case Consumable(id):
                                            kindId = id;
                                        case PreciousLoot(id):
                                            kindId = id;
                                        case Meta(id):
                                            kindId = id;
                                        case Perk(id):
                                            kindId = id;
                                        case Skin(id):
                                            kindId = id;
                                        case Head(id):
                                            kindId = id;
                                        case Aspect(id):
                                            kindId = id;
                                        case BossRushStatueUnlock(id):
                                            kindId = id;
                                    }
                                    var byId8: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                                    this._itemData = byId8.get(kindId);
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
                                var cProps7: Data.Weapon_strikeChain_props;
                                cProps7 = c.props;
                                var propsCount: Null<Int> = cProps7.count;
                                if (this._itemData == null) {
                                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind7: tool.InventItemKind = this.kind;
                                    var kindId:String;
                                    switch (kind7) {
                                        case Weapon(id):
                                            kindId = id;
                                        case Active(id):
                                            kindId = id;
                                        case Talisman(id):
                                            kindId = id;
                                        case BagItem(id):
                                            kindId = id;
                                        case __D_Passive:
                                            kindId = null;
                                        case Consumable(id):
                                            kindId = id;
                                        case PreciousLoot(id):
                                            kindId = id;
                                        case Meta(id):
                                            kindId = id;
                                        case Perk(id):
                                            kindId = id;
                                        case Skin(id):
                                            kindId = id;
                                        case Head(id):
                                            kindId = id;
                                        case Aspect(id):
                                            kindId = id;
                                        case BossRushStatueUnlock(id):
                                            kindId = id;
                                    }
                                    var byId9: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                                    this._itemData = byId9.get(kindId);
                                }
                                var bonusValue = cast(this._itemData.props.bonus, Float);
                                var total = cast(propsCount, Int) - Std.int(bonusValue);
                                while (strikeIndex < total) {
                                    var i = strikeIndex++;
                                    var cProps8: Data.Weapon_strikeChain_props;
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
                            var cProps9: Data.Weapon_strikeChain_props;
                            cProps9 = c.props;
                            var value10: Float = power * cast(cProps9.limit, Float);
                            var cProps10: Data.Weapon_strikeChain_props;
                            cProps10 = c.props;
                            var propsThreshold: Float = cast(cProps10.threshold, Float);
                            d += value10 * (propsThreshold + (1.0 - cast(c.props.threshold, Float)) * critMul);
                            var value11: Float = c.charge + c.lockCtrlAfter;
                            var cProps12: Data.Weapon_strikeChain_props;
                            cProps12 = c.props;
                            var propsTick: Float = cast(cProps12.tick, Float);
                            var cProps13: Data.Weapon_strikeChain_props;
                            cProps13 = c.props;
                            t += value11 + propsTick * (cast(cProps13.limit, Float) - 2.0);
                        } else {
                            var cProps14: Data.Weapon_strikeChain_props;
                            cProps14 = c.props;
                            var value12: Float = power * cast(cProps14.limit, Float);
                            var cProps15: Data.Weapon_strikeChain_props;
                            cProps15 = c.props;
                            d += value12 * cast(cProps15.threshold, Float);
                            var value13: Float = c.charge + c.lockCtrlAfter;
                            var cProps16: Data.Weapon_strikeChain_props;
                            cProps16 = c.props;
                            var propsTick2: Float = cast(cProps16.tick, Float);
                            var cProps17: Data.Weapon_strikeChain_props;
                            cProps17 = c.props;
                            var value14: Float = propsTick2 * cast(cProps17.limit, Float);
                            var cProps18: Data.Weapon_strikeChain_props;
                            cProps18 = c.props;
                            t += value13 + value14 * (cast(cProps18.threshold, Float) - 0.1);
                        }
                    case "MagicBow":
                        if (this._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind8: tool.InventItemKind = this.kind;
                            var kindId:String;
                            switch (kind8) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId10: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                            this._itemData = byId10.get(kindId);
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
                            var cProps21: Data.Weapon_strikeChain_props;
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
                            var kindId:String;
                            switch (kind9) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId11: haxe.ds.StringMap<Dynamic> = dataItem8.byId;
                            this._itemData = byId11.get(kindId);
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
        var wInf: Data.Weapon = this.getWeaponData();
        var c: Data.Weapon_strikeChain = wInf.strikeChain[0];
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
            pow *= 2.0 * cast(c.critMul != null ? c.critMul : cast 1, Float) * (this.hasAffix("HeavyCrit") ? 1.0 + cast(Data.affix.byId.get("HeavyCrit").props.prct, Float) : 1.0) * (this.hasAffix("SuperCrit") ? 1.0 + cast(Data.affix.byId.get("SuperCrit").props.prct, Float) : 1.0);
        }
        return pow * (1.0 + this.getDamageBonus());
    }

    public function activeHasDamage(): Bool {
        var itemData: Data.Item = this.getItemData();
        if (itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power) {
        return this.getItemData().props.power != null;
        }
        return false;
    }

    public function getBaseActiveDamage(): Float {
        var inf: Data.Item = this.getItemData();
        if (inf.props.power == null) {
            return 0.0;
        }
        if (inf.id == Data.ItemKind.DiverseDeckJuggernaut) {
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
                if (hero4.inventory.hasItem(inf.id.toString())) {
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
        var itemData: Data.Item = this.getItemData();
        if (itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power) {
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
        var inf: Data.Item = this.getItemData();
        var infId: String = inf.id.toString();
        var total: Float;
        var atkTime: Float;
        var catSkill: Array<Data.Mob_skill>;
        switch (infId) {
            case "CatAttack", "SpawnCat":
                var cat = Data.mob.byId.get("S_Cat");
                total = 0.0;
                atkTime = 0.0;
                catSkill = cat.skill;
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
        var itemData: Data.Item = this.getItemData();
        var flag: Bool;
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
            var itemData2: Data.Item = this.getItemData();
            flag = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.getItemData().group == Data.Item_group.Talisman;
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (!flag2) {
            flag3 = this.getItemData().group == Data.Item_group.Perk;
        } else {
            flag3 = true;
        }
        if (!flag3) {
            this.getItemData();
        } else {
            return true;
        }
        return this._itemData.group == Data.Item_group.Aspect;
    }

    public function countSynergy(synergy: String, trigger: Bool): Int {
        var c: Int = 0;
        var inf: Data.Item = this.getItemData();
        if (inf == null) {
            return c;
        }
        var sTag: Data.Item_synergy;
        for (sTag2 in inf.synergy.castArray()) {
            sTag = sTag2;
            if (sTag.tagId.toString() == synergy && sTag.trigger == trigger) {
                c++;
            }
        }
        for (k in this.affixes) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataAffix = Data.affix;
            var affix: Data.Affix;
            affix = dataAffix.byId.get(k);
            for (sTag in affix.synergy.castArray()) {
                if (sTag.tagId.toString() == synergy && sTag.trigger == trigger) {
                    c++;
                }
            }
        }
        return c;
    }
}
