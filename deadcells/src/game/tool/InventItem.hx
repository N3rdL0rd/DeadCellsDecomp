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
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam249):
                    enumParam = enumParam249;
                case Active(enumParam250):
                    enumParam = enumParam250;
                case Talisman(enumParam251):
                    enumParam = enumParam251;
                case BagItem(enumParam252):
                    enumParam = enumParam252;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam253):
                    enumParam = enumParam253;
                case PreciousLoot(enumParam254):
                    enumParam = enumParam254;
                case Meta(enumParam255):
                    enumParam = enumParam255;
                case Perk(enumParam256):
                    enumParam = enumParam256;
                case Skin(enumParam257):
                    enumParam = enumParam257;
                case Head(enumParam258):
                    enumParam = enumParam258;
                case Aspect(enumParam259):
                    enumParam = enumParam259;
                case BossRushStatueUnlock(enumParam260):
                    enumParam = enumParam260;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var flag: Bool;
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var iKind2: tool.InventItemKind;
                iKind2 = i.kind;
                var enumParam: String;
                switch (iKind2) {
                    case Weapon(enumParam261):
                        enumParam = enumParam261;
                    case Active(enumParam262):
                        enumParam = enumParam262;
                    case Talisman(enumParam263):
                        enumParam = enumParam263;
                    case BagItem(enumParam264):
                        enumParam = enumParam264;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam265):
                        enumParam = enumParam265;
                    case PreciousLoot(enumParam266):
                        enumParam = enumParam266;
                    case Meta(enumParam267):
                        enumParam = enumParam267;
                    case Perk(enumParam268):
                        enumParam = enumParam268;
                    case Skin(enumParam269):
                        enumParam = enumParam269;
                    case Head(enumParam270):
                        enumParam = enumParam270;
                    case Aspect(enumParam271):
                        enumParam = enumParam271;
                    case BossRushStatueUnlock(enumParam272):
                        enumParam = enumParam272;
                }
                i._itemData = dataItem2.byId.get(enumParam);
            }
            flag = i._itemData.tier2 != null;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (i._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var iKind3: tool.InventItemKind;
                iKind3 = i.kind;
                var enumParam: String;
                switch (iKind3) {
                    case Weapon(enumParam273):
                        enumParam = enumParam273;
                    case Active(enumParam274):
                        enumParam = enumParam274;
                    case Talisman(enumParam275):
                        enumParam = enumParam275;
                    case BagItem(enumParam276):
                        enumParam = enumParam276;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam277):
                        enumParam = enumParam277;
                    case PreciousLoot(enumParam278):
                        enumParam = enumParam278;
                    case Meta(enumParam279):
                        enumParam = enumParam279;
                    case Perk(enumParam280):
                        enumParam = enumParam280;
                    case Skin(enumParam281):
                        enumParam = enumParam281;
                    case Head(enumParam282):
                        enumParam = enumParam282;
                    case Aspect(enumParam283):
                        enumParam = enumParam283;
                    case BossRushStatueUnlock(enumParam284):
                        enumParam = enumParam284;
                }
                i._itemData = dataItem3.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = i._itemData;
            if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var iKind4: tool.InventItemKind;
                    iKind4 = i.kind;
                    var enumParam: String;
                    switch (iKind4) {
                        case Weapon(enumParam285):
                            enumParam = enumParam285;
                        case Active(enumParam286):
                            enumParam = enumParam286;
                        case Talisman(enumParam287):
                            enumParam = enumParam287;
                        case BagItem(enumParam288):
                            enumParam = enumParam288;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam289):
                            enumParam = enumParam289;
                        case PreciousLoot(enumParam290):
                            enumParam = enumParam290;
                        case Meta(enumParam291):
                            enumParam = enumParam291;
                        case Perk(enumParam292):
                            enumParam = enumParam292;
                        case Skin(enumParam293):
                            enumParam = enumParam293;
                        case Head(enumParam294):
                            enumParam = enumParam294;
                        case Aspect(enumParam295):
                            enumParam = enumParam295;
                        case BossRushStatueUnlock(enumParam296):
                            enumParam = enumParam296;
                    }
                    i._itemData = dataItem4.byId.get(enumParam);
                }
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
            if (i._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var iKind5: tool.InventItemKind;
                iKind5 = i.kind;
                var enumParam: String;
                switch (iKind5) {
                    case Weapon(enumParam297):
                        enumParam = enumParam297;
                    case Active(enumParam298):
                        enumParam = enumParam298;
                    case Talisman(enumParam299):
                        enumParam = enumParam299;
                    case BagItem(enumParam300):
                        enumParam = enumParam300;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam301):
                        enumParam = enumParam301;
                    case PreciousLoot(enumParam302):
                        enumParam = enumParam302;
                    case Meta(enumParam303):
                        enumParam = enumParam303;
                    case Perk(enumParam304):
                        enumParam = enumParam304;
                    case Skin(enumParam305):
                        enumParam = enumParam305;
                    case Head(enumParam306):
                        enumParam = enumParam306;
                    case Aspect(enumParam307):
                        enumParam = enumParam307;
                    case BossRushStatueUnlock(enumParam308):
                        enumParam = enumParam308;
                }
                i._itemData = dataItem5.byId.get(enumParam);
            }
            var itemData3: Rows.ItemRow2 = i._itemData;
            if (itemData3.group != 0 && itemData3.group != 1 && itemData3.group != 2 && itemData3.group != 3) {
                if (i._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var iKind6: tool.InventItemKind;
                    iKind6 = i.kind;
                    var enumParam: String;
                    switch (iKind6) {
                        case Weapon(enumParam309):
                            enumParam = enumParam309;
                        case Active(enumParam310):
                            enumParam = enumParam310;
                        case Talisman(enumParam311):
                            enumParam = enumParam311;
                        case BagItem(enumParam312):
                            enumParam = enumParam312;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam313):
                            enumParam = enumParam313;
                        case PreciousLoot(enumParam314):
                            enumParam = enumParam314;
                        case Meta(enumParam315):
                            enumParam = enumParam315;
                        case Perk(enumParam316):
                            enumParam = enumParam316;
                        case Skin(enumParam317):
                            enumParam = enumParam317;
                        case Head(enumParam318):
                            enumParam = enumParam318;
                        case Aspect(enumParam319):
                            enumParam = enumParam319;
                        case BossRushStatueUnlock(enumParam320):
                            enumParam = enumParam320;
                    }
                    i._itemData = dataItem6.byId.get(enumParam);
                }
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
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam148):
                    enumParam = enumParam148;
                case Active(enumParam149):
                    enumParam = enumParam149;
                case Talisman(enumParam150):
                    enumParam = enumParam150;
                case BagItem(enumParam151):
                    enumParam = enumParam151;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam152):
                    enumParam = enumParam152;
                case PreciousLoot(enumParam153):
                    enumParam = enumParam153;
                case Meta(enumParam154):
                    enumParam = enumParam154;
                case Perk(enumParam155):
                    enumParam = enumParam155;
                case Skin(enumParam156):
                    enumParam = enumParam156;
                case Head(enumParam157):
                    enumParam = enumParam157;
                case Aspect(enumParam158):
                    enumParam = enumParam158;
                case BossRushStatueUnlock(enumParam159):
                    enumParam = enumParam159;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam160):
                        enumParam = enumParam160;
                    case Active(enumParam161):
                        enumParam = enumParam161;
                    case Talisman(enumParam162):
                        enumParam = enumParam162;
                    case BagItem(enumParam163):
                        enumParam = enumParam163;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam164):
                        enumParam = enumParam164;
                    case PreciousLoot(enumParam165):
                        enumParam = enumParam165;
                    case Meta(enumParam166):
                        enumParam = enumParam166;
                    case Perk(enumParam167):
                        enumParam = enumParam167;
                    case Skin(enumParam168):
                        enumParam = enumParam168;
                    case Head(enumParam169):
                        enumParam = enumParam169;
                    case Aspect(enumParam170):
                        enumParam = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        enumParam = enumParam171;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = this._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo2: Int = (flag2 && !this.hasTag("ManualAmmoRefill") ? this.getMaxAmmo() : 0);
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam172):
                    enumParam = enumParam172;
                case Active(enumParam173):
                    enumParam = enumParam173;
                case Talisman(enumParam174):
                    enumParam = enumParam174;
                case BagItem(enumParam175):
                    enumParam = enumParam175;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam176):
                    enumParam = enumParam176;
                case PreciousLoot(enumParam177):
                    enumParam = enumParam177;
                case Meta(enumParam178):
                    enumParam = enumParam178;
                case Perk(enumParam179):
                    enumParam = enumParam179;
                case Skin(enumParam180):
                    enumParam = enumParam180;
                case Head(enumParam181):
                    enumParam = enumParam181;
                case Aspect(enumParam182):
                    enumParam = enumParam182;
                case BossRushStatueUnlock(enumParam183):
                    enumParam = enumParam183;
            }
            flag3 = enumParam != null;
        }
        var flag4: Bool;
        if (flag3) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam184):
                        enumParam = enumParam184;
                    case Active(enumParam185):
                        enumParam = enumParam185;
                    case Talisman(enumParam186):
                        enumParam = enumParam186;
                    case BagItem(enumParam187):
                        enumParam = enumParam187;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam188):
                        enumParam = enumParam188;
                    case PreciousLoot(enumParam189):
                        enumParam = enumParam189;
                    case Meta(enumParam190):
                        enumParam = enumParam190;
                    case Perk(enumParam191):
                        enumParam = enumParam191;
                    case Skin(enumParam192):
                        enumParam = enumParam192;
                    case Head(enumParam193):
                        enumParam = enumParam193;
                    case Aspect(enumParam194):
                        enumParam = enumParam194;
                    case BossRushStatueUnlock(enumParam195):
                        enumParam = enumParam195;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            flag4 = this._itemData.commonProps.ammo != null;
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
                case Weapon(enumParam180):
                    dataKind = enumParam180;
                case Active(enumParam181):
                    dataKind = enumParam181;
                case Talisman(enumParam182):
                    dataKind = enumParam182;
                case BagItem(enumParam183):
                    dataKind = enumParam183;
                case __D_Passive:
                    dataKind = null;
                case Consumable(enumParam184):
                    dataKind = enumParam184;
                case PreciousLoot(enumParam185):
                    dataKind = enumParam185;
                case Meta(enumParam186):
                    dataKind = enumParam186;
                case Perk(enumParam187):
                    dataKind = enumParam187;
                case Skin(enumParam188):
                    dataKind = enumParam188;
                case Head(enumParam189):
                    dataKind = enumParam189;
                case Aspect(enumParam190):
                    dataKind = enumParam190;
                case BossRushStatueUnlock(enumParam191):
                    dataKind = enumParam191;
            }
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam192):
                    dataKind = enumParam192;
                case Active(enumParam193):
                    dataKind = enumParam193;
                case Talisman(enumParam194):
                    dataKind = enumParam194;
                case BagItem(enumParam195):
                    dataKind = enumParam195;
                case __D_Passive:
                    dataKind = null;
                case Consumable(enumParam196):
                    dataKind = enumParam196;
                case PreciousLoot(enumParam197):
                    dataKind = enumParam197;
                case Meta(enumParam198):
                    dataKind = enumParam198;
                case Perk(enumParam199):
                    dataKind = enumParam199;
                case Skin(enumParam200):
                    dataKind = enumParam200;
                case Head(enumParam201):
                    dataKind = enumParam201;
                case Aspect(enumParam202):
                    dataKind = enumParam202;
                case BossRushStatueUnlock(enumParam203):
                    dataKind = enumParam203;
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
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = this.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam33):
                        enumParam = enumParam33;
                    case Active(enumParam34):
                        enumParam = enumParam34;
                    case Talisman(enumParam35):
                        enumParam = enumParam35;
                    case BagItem(enumParam36):
                        enumParam = enumParam36;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam37):
                        enumParam = enumParam37;
                    case PreciousLoot(enumParam38):
                        enumParam = enumParam38;
                    case Meta(enumParam39):
                        enumParam = enumParam39;
                    case Perk(enumParam40):
                        enumParam = enumParam40;
                    case Skin(enumParam41):
                        enumParam = enumParam41;
                    case Head(enumParam42):
                        enumParam = enumParam42;
                    case Aspect(enumParam43):
                        enumParam = enumParam43;
                    case BossRushStatueUnlock(enumParam44):
                        enumParam = enumParam44;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            var otherItem: tool.InventItem = tool.InventItem.fromItem(this._itemData.commonProps.item, null);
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam40):
                    enumParam = enumParam40;
                case Active(enumParam41):
                    enumParam = enumParam41;
                case Talisman(enumParam42):
                    enumParam = enumParam42;
                case BagItem(enumParam43):
                    enumParam = enumParam43;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam44):
                    enumParam = enumParam44;
                case PreciousLoot(enumParam45):
                    enumParam = enumParam45;
                case Meta(enumParam46):
                    enumParam = enumParam46;
                case Perk(enumParam47):
                    enumParam = enumParam47;
                case Skin(enumParam48):
                    enumParam = enumParam48;
                case Head(enumParam49):
                    enumParam = enumParam49;
                case Aspect(enumParam50):
                    enumParam = enumParam50;
                case BossRushStatueUnlock(enumParam51):
                    enumParam = enumParam51;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        if (this._itemData.group != 7) {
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
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = this.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam42):
                        enumParam = enumParam42;
                    case Active(enumParam43):
                        enumParam = enumParam43;
                    case Talisman(enumParam44):
                        enumParam = enumParam44;
                    case BagItem(enumParam45):
                        enumParam = enumParam45;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam46):
                        enumParam = enumParam46;
                    case PreciousLoot(enumParam47):
                        enumParam = enumParam47;
                    case Meta(enumParam48):
                        enumParam = enumParam48;
                    case Perk(enumParam49):
                        enumParam = enumParam49;
                    case Skin(enumParam50):
                        enumParam = enumParam50;
                    case Head(enumParam51):
                        enumParam = enumParam51;
                    case Aspect(enumParam52):
                        enumParam = enumParam52;
                    case BossRushStatueUnlock(enumParam53):
                        enumParam = enumParam53;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            return (this._itemData.group == 7 ? 1 : 0);
        }
        var value: Float = (this.getAdjustedItemLevel() + 1) / 3.0;
        if (value >= 0.0) {
            return Std.int(value);
        }
        var value2: Int = Std.int(value);
        return (value == value2 ? value2 : value2 - 1);
    }

    public function getStatBonusCount(): Int {
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam69):
                    enumParam = enumParam69;
                case Active(enumParam70):
                    enumParam = enumParam70;
                case Talisman(enumParam71):
                    enumParam = enumParam71;
                case BagItem(enumParam72):
                    enumParam = enumParam72;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam73):
                    enumParam = enumParam73;
                case PreciousLoot(enumParam74):
                    enumParam = enumParam74;
                case Meta(enumParam75):
                    enumParam = enumParam75;
                case Perk(enumParam76):
                    enumParam = enumParam76;
                case Skin(enumParam77):
                    enumParam = enumParam77;
                case Head(enumParam78):
                    enumParam = enumParam78;
                case Aspect(enumParam79):
                    enumParam = enumParam79;
                case BossRushStatueUnlock(enumParam80):
                    enumParam = enumParam80;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        if (this._itemData.group == 7) {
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam32):
                    enumParam = enumParam32;
                case Active(enumParam33):
                    enumParam = enumParam33;
                case Talisman(enumParam34):
                    enumParam = enumParam34;
                case BagItem(enumParam35):
                    enumParam = enumParam35;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam36):
                    enumParam = enumParam36;
                case PreciousLoot(enumParam37):
                    enumParam = enumParam37;
                case Meta(enumParam38):
                    enumParam = enumParam38;
                case Perk(enumParam39):
                    enumParam = enumParam39;
                case Skin(enumParam40):
                    enumParam = enumParam40;
                case Head(enumParam41):
                    enumParam = enumParam41;
                case Aspect(enumParam42):
                    enumParam = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    enumParam = enumParam43;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        return statBonusCount * (this._itemData.group == 7 ? 0.05 : 0.01);
    }

    public function hasLevels(): Bool {
        if (!this.hasDamageBonus() && !this.hasDamageReduction()) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = this.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam28):
                        enumParam = enumParam28;
                    case Active(enumParam29):
                        enumParam = enumParam29;
                    case Talisman(enumParam30):
                        enumParam = enumParam30;
                    case BagItem(enumParam31):
                        enumParam = enumParam31;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam32):
                        enumParam = enumParam32;
                    case PreciousLoot(enumParam33):
                        enumParam = enumParam33;
                    case Meta(enumParam34):
                        enumParam = enumParam34;
                    case Perk(enumParam35):
                        enumParam = enumParam35;
                    case Skin(enumParam36):
                        enumParam = enumParam36;
                    case Head(enumParam37):
                        enumParam = enumParam37;
                    case Aspect(enumParam38):
                        enumParam = enumParam38;
                    case BossRushStatueUnlock(enumParam39):
                        enumParam = enumParam39;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            return tool.InventItem.canBeUpgraded(this._itemData);
        }
        return true;
    }

    public function hasDamageBonus(): Bool {
        var enumParam: String;
        if (!this.hasAffix("DefensiveItem") && !this.hasTag("NoDamage") && !this.hasTag("NegligibleDamage")) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = this.kind;
                switch (kind2) {
                    case Weapon(enumParam94):
                        enumParam = enumParam94;
                    case Active(enumParam95):
                        enumParam = enumParam95;
                    case Talisman(enumParam96):
                        enumParam = enumParam96;
                    case BagItem(enumParam97):
                        enumParam = enumParam97;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam98):
                        enumParam = enumParam98;
                    case PreciousLoot(enumParam99):
                        enumParam = enumParam99;
                    case Meta(enumParam100):
                        enumParam = enumParam100;
                    case Perk(enumParam101):
                        enumParam = enumParam101;
                    case Skin(enumParam102):
                        enumParam = enumParam102;
                    case Head(enumParam103):
                        enumParam = enumParam103;
                    case Aspect(enumParam104):
                        enumParam = enumParam104;
                    case BossRushStatueUnlock(enumParam105):
                        enumParam = enumParam105;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
        } else {
            return false;
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam106):
                        enumParam = enumParam106;
                    case Active(enumParam107):
                        enumParam = enumParam107;
                    case Talisman(enumParam108):
                        enumParam = enumParam108;
                    case BagItem(enumParam109):
                        enumParam = enumParam109;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam110):
                        enumParam = enumParam110;
                    case PreciousLoot(enumParam111):
                        enumParam = enumParam111;
                    case Meta(enumParam112):
                        enumParam = enumParam112;
                    case Perk(enumParam113):
                        enumParam = enumParam113;
                    case Skin(enumParam114):
                        enumParam = enumParam114;
                    case Head(enumParam115):
                        enumParam = enumParam115;
                    case Aspect(enumParam116):
                        enumParam = enumParam116;
                    case BossRushStatueUnlock(enumParam117):
                        enumParam = enumParam117;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        if (!flag) {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam118):
                        enumParam = enumParam118;
                    case Active(enumParam119):
                        enumParam = enumParam119;
                    case Talisman(enumParam120):
                        enumParam = enumParam120;
                    case BagItem(enumParam121):
                        enumParam = enumParam121;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam122):
                        enumParam = enumParam122;
                    case PreciousLoot(enumParam123):
                        enumParam = enumParam123;
                    case Meta(enumParam124):
                        enumParam = enumParam124;
                    case Perk(enumParam125):
                        enumParam = enumParam125;
                    case Skin(enumParam126):
                        enumParam = enumParam126;
                    case Head(enumParam127):
                        enumParam = enumParam127;
                    case Aspect(enumParam128):
                        enumParam = enumParam128;
                    case BossRushStatueUnlock(enumParam129):
                        enumParam = enumParam129;
                }
                this._itemData = dataItem3.byId.get(enumParam);
            }
        } else {
            return true;
        }
        return this._itemData.group == 7;
    }

    public function hasDamageReduction(): Bool {
        if (!this.hasAffix("DefensiveItem")) {
            var enumParam: String;
            if (!this.hasDamageBonus()) {
                if (this._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = this.kind;
                    switch (kind2) {
                        case Weapon(enumParam92):
                            enumParam = enumParam92;
                        case Active(enumParam93):
                            enumParam = enumParam93;
                        case Talisman(enumParam94):
                            enumParam = enumParam94;
                        case BagItem(enumParam95):
                            enumParam = enumParam95;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam96):
                            enumParam = enumParam96;
                        case PreciousLoot(enumParam97):
                            enumParam = enumParam97;
                        case Meta(enumParam98):
                            enumParam = enumParam98;
                        case Perk(enumParam99):
                            enumParam = enumParam99;
                        case Skin(enumParam100):
                            enumParam = enumParam100;
                        case Head(enumParam101):
                            enumParam = enumParam101;
                        case Aspect(enumParam102):
                            enumParam = enumParam102;
                        case BossRushStatueUnlock(enumParam103):
                            enumParam = enumParam103;
                    }
                    this._itemData = dataItem.byId.get(enumParam);
                }
            } else {
                return false;
            }
            var itemData: Rows.ItemRow2 = this._itemData;
            var flag: Bool;
            if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = this.kind;
                    switch (kind3) {
                        case Weapon(enumParam104):
                            enumParam = enumParam104;
                        case Active(enumParam105):
                            enumParam = enumParam105;
                        case Talisman(enumParam106):
                            enumParam = enumParam106;
                        case BagItem(enumParam107):
                            enumParam = enumParam107;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam108):
                            enumParam = enumParam108;
                        case PreciousLoot(enumParam109):
                            enumParam = enumParam109;
                        case Meta(enumParam110):
                            enumParam = enumParam110;
                        case Perk(enumParam111):
                            enumParam = enumParam111;
                        case Skin(enumParam112):
                            enumParam = enumParam112;
                        case Head(enumParam113):
                            enumParam = enumParam113;
                        case Aspect(enumParam114):
                            enumParam = enumParam114;
                        case BossRushStatueUnlock(enumParam115):
                            enumParam = enumParam115;
                    }
                    this._itemData = dataItem2.byId.get(enumParam);
                }
                var itemData2: Rows.ItemRow2;
                itemData2 = this._itemData;
                flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
            } else {
                flag = true;
            }
            if (!flag) {
                if (this._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = this.kind;
                    switch (kind4) {
                        case Weapon(enumParam116):
                            enumParam = enumParam116;
                        case Active(enumParam117):
                            enumParam = enumParam117;
                        case Talisman(enumParam118):
                            enumParam = enumParam118;
                        case BagItem(enumParam119):
                            enumParam = enumParam119;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam120):
                            enumParam = enumParam120;
                        case PreciousLoot(enumParam121):
                            enumParam = enumParam121;
                        case Meta(enumParam122):
                            enumParam = enumParam122;
                        case Perk(enumParam123):
                            enumParam = enumParam123;
                        case Skin(enumParam124):
                            enumParam = enumParam124;
                        case Head(enumParam125):
                            enumParam = enumParam125;
                        case Aspect(enumParam126):
                            enumParam = enumParam126;
                        case BossRushStatueUnlock(enumParam127):
                            enumParam = enumParam127;
                    }
                    this._itemData = dataItem3.byId.get(enumParam);
                }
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
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam65):
                    enumParam = enumParam65;
                case Active(enumParam66):
                    enumParam = enumParam66;
                case Talisman(enumParam67):
                    enumParam = enumParam67;
                case BagItem(enumParam68):
                    enumParam = enumParam68;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam69):
                    enumParam = enumParam69;
                case PreciousLoot(enumParam70):
                    enumParam = enumParam70;
                case Meta(enumParam71):
                    enumParam = enumParam71;
                case Perk(enumParam72):
                    enumParam = enumParam72;
                case Skin(enumParam73):
                    enumParam = enumParam73;
                case Head(enumParam74):
                    enumParam = enumParam74;
                case Aspect(enumParam75):
                    enumParam = enumParam75;
                case BossRushStatueUnlock(enumParam76):
                    enumParam = enumParam76;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam77):
                        enumParam = enumParam77;
                    case Active(enumParam78):
                        enumParam = enumParam78;
                    case Talisman(enumParam79):
                        enumParam = enumParam79;
                    case BagItem(enumParam80):
                        enumParam = enumParam80;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam81):
                        enumParam = enumParam81;
                    case PreciousLoot(enumParam82):
                        enumParam = enumParam82;
                    case Meta(enumParam83):
                        enumParam = enumParam83;
                    case Perk(enumParam84):
                        enumParam = enumParam84;
                    case Skin(enumParam85):
                        enumParam = enumParam85;
                    case Head(enumParam86):
                        enumParam = enumParam86;
                    case Aspect(enumParam87):
                        enumParam = enumParam87;
                    case BossRushStatueUnlock(enumParam88):
                        enumParam = enumParam88;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = this._itemData.commonProps.ammo != null;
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
        var enumParam: String;
        if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)) {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam169):
                    enumParam = enumParam169;
                case Active(enumParam170):
                    enumParam = enumParam170;
                case Talisman(enumParam171):
                    enumParam = enumParam171;
                case BagItem(enumParam172):
                    enumParam = enumParam172;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam173):
                    enumParam = enumParam173;
                case PreciousLoot(enumParam174):
                    enumParam = enumParam174;
                case Meta(enumParam175):
                    enumParam = enumParam175;
                case Perk(enumParam176):
                    enumParam = enumParam176;
                case Skin(enumParam177):
                    enumParam = enumParam177;
                case Head(enumParam178):
                    enumParam = enumParam178;
                case Aspect(enumParam179):
                    enumParam = enumParam179;
                case BossRushStatueUnlock(enumParam180):
                    enumParam = enumParam180;
            }
            flag = enumParam != null;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam181):
                        enumParam = enumParam181;
                    case Active(enumParam182):
                        enumParam = enumParam182;
                    case Talisman(enumParam183):
                        enumParam = enumParam183;
                    case BagItem(enumParam184):
                        enumParam = enumParam184;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam185):
                        enumParam = enumParam185;
                    case PreciousLoot(enumParam186):
                        enumParam = enumParam186;
                    case Meta(enumParam187):
                        enumParam = enumParam187;
                    case Perk(enumParam188):
                        enumParam = enumParam188;
                    case Skin(enumParam189):
                        enumParam = enumParam189;
                    case Head(enumParam190):
                        enumParam = enumParam190;
                    case Aspect(enumParam191):
                        enumParam = enumParam191;
                    case BossRushStatueUnlock(enumParam192):
                        enumParam = enumParam192;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = this._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return 0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam193):
                    enumParam = enumParam193;
                case Active(enumParam194):
                    enumParam = enumParam194;
                case Talisman(enumParam195):
                    enumParam = enumParam195;
                case BagItem(enumParam196):
                    enumParam = enumParam196;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam197):
                    enumParam = enumParam197;
                case PreciousLoot(enumParam198):
                    enumParam = enumParam198;
                case Meta(enumParam199):
                    enumParam = enumParam199;
                case Perk(enumParam200):
                    enumParam = enumParam200;
                case Skin(enumParam201):
                    enumParam = enumParam201;
                case Head(enumParam202):
                    enumParam = enumParam202;
                case Aspect(enumParam203):
                    enumParam = enumParam203;
                case BossRushStatueUnlock(enumParam204):
                    enumParam = enumParam204;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        var commonPropsAmmo: Int = cast(this._itemData.commonProps.ammo, Int);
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

    public function restoreAmmoOnReload(level_: pr.Level): Void {
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam130):
                    enumParam = enumParam130;
                case Active(enumParam131):
                    enumParam = enumParam131;
                case Talisman(enumParam132):
                    enumParam = enumParam132;
                case BagItem(enumParam133):
                    enumParam = enumParam133;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam134):
                    enumParam = enumParam134;
                case PreciousLoot(enumParam135):
                    enumParam = enumParam135;
                case Meta(enumParam136):
                    enumParam = enumParam136;
                case Perk(enumParam137):
                    enumParam = enumParam137;
                case Skin(enumParam138):
                    enumParam = enumParam138;
                case Head(enumParam139):
                    enumParam = enumParam139;
                case Aspect(enumParam140):
                    enumParam = enumParam140;
                case BossRushStatueUnlock(enumParam141):
                    enumParam = enumParam141;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam142):
                        enumParam = enumParam142;
                    case Active(enumParam143):
                        enumParam = enumParam143;
                    case Talisman(enumParam144):
                        enumParam = enumParam144;
                    case BagItem(enumParam145):
                        enumParam = enumParam145;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam146):
                        enumParam = enumParam146;
                    case PreciousLoot(enumParam147):
                        enumParam = enumParam147;
                    case Meta(enumParam148):
                        enumParam = enumParam148;
                    case Perk(enumParam149):
                        enumParam = enumParam149;
                    case Skin(enumParam150):
                        enumParam = enumParam150;
                    case Head(enumParam151):
                        enumParam = enumParam151;
                    case Aspect(enumParam152):
                        enumParam = enumParam152;
                    case BossRushStatueUnlock(enumParam153):
                        enumParam = enumParam153;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = this._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2 || this.hasTag("ManualAmmoRefill")) {
            return;
        }
        var n: Int = this.getMaxAmmo();
        var inlineL41: Array<en.loot.Ammo> = pr.Level.inlineL41(level_.entitiesByClass, 60619);
        for (e in inlineL41) {
            if (e.item == this) {
                n--;
            }
        }
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam154):
                    enumParam = enumParam154;
                case Active(enumParam155):
                    enumParam = enumParam155;
                case Talisman(enumParam156):
                    enumParam = enumParam156;
                case BagItem(enumParam157):
                    enumParam = enumParam157;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam158):
                    enumParam = enumParam158;
                case PreciousLoot(enumParam159):
                    enumParam = enumParam159;
                case Meta(enumParam160):
                    enumParam = enumParam160;
                case Perk(enumParam161):
                    enumParam = enumParam161;
                case Skin(enumParam162):
                    enumParam = enumParam162;
                case Head(enumParam163):
                    enumParam = enumParam163;
                case Aspect(enumParam164):
                    enumParam = enumParam164;
                case BossRushStatueUnlock(enumParam165):
                    enumParam = enumParam165;
            }
            flag3 = enumParam != null;
        }
        var flag4: Bool;
        if (flag3) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam166):
                        enumParam = enumParam166;
                    case Active(enumParam167):
                        enumParam = enumParam167;
                    case Talisman(enumParam168):
                        enumParam = enumParam168;
                    case BagItem(enumParam169):
                        enumParam = enumParam169;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam170):
                        enumParam = enumParam170;
                    case PreciousLoot(enumParam171):
                        enumParam = enumParam171;
                    case Meta(enumParam172):
                        enumParam = enumParam172;
                    case Perk(enumParam173):
                        enumParam = enumParam173;
                    case Skin(enumParam174):
                        enumParam = enumParam174;
                    case Head(enumParam175):
                        enumParam = enumParam175;
                    case Aspect(enumParam176):
                        enumParam = enumParam176;
                    case BossRushStatueUnlock(enumParam177):
                        enumParam = enumParam177;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            flag4 = this._itemData.commonProps.ammo != null;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam103):
                    enumParam = enumParam103;
                case Active(enumParam104):
                    enumParam = enumParam104;
                case Talisman(enumParam105):
                    enumParam = enumParam105;
                case BagItem(enumParam106):
                    enumParam = enumParam106;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam107):
                    enumParam = enumParam107;
                case PreciousLoot(enumParam108):
                    enumParam = enumParam108;
                case Meta(enumParam109):
                    enumParam = enumParam109;
                case Perk(enumParam110):
                    enumParam = enumParam110;
                case Skin(enumParam111):
                    enumParam = enumParam111;
                case Head(enumParam112):
                    enumParam = enumParam112;
                case Aspect(enumParam113):
                    enumParam = enumParam113;
                case BossRushStatueUnlock(enumParam114):
                    enumParam = enumParam114;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam115):
                        enumParam = enumParam115;
                    case Active(enumParam116):
                        enumParam = enumParam116;
                    case Talisman(enumParam117):
                        enumParam = enumParam117;
                    case BagItem(enumParam118):
                        enumParam = enumParam118;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam119):
                        enumParam = enumParam119;
                    case PreciousLoot(enumParam120):
                        enumParam = enumParam120;
                    case Meta(enumParam121):
                        enumParam = enumParam121;
                    case Perk(enumParam122):
                        enumParam = enumParam122;
                    case Skin(enumParam123):
                        enumParam = enumParam123;
                    case Head(enumParam124):
                        enumParam = enumParam124;
                    case Aspect(enumParam125):
                        enumParam = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        enumParam = enumParam126;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam127):
                        enumParam = enumParam127;
                    case Active(enumParam128):
                        enumParam = enumParam128;
                    case Talisman(enumParam129):
                        enumParam = enumParam129;
                    case BagItem(enumParam130):
                        enumParam = enumParam130;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam131):
                        enumParam = enumParam131;
                    case PreciousLoot(enumParam132):
                        enumParam = enumParam132;
                    case Meta(enumParam133):
                        enumParam = enumParam133;
                    case Perk(enumParam134):
                        enumParam = enumParam134;
                    case Skin(enumParam135):
                        enumParam = enumParam135;
                    case Head(enumParam136):
                        enumParam = enumParam136;
                    case Aspect(enumParam137):
                        enumParam = enumParam137;
                    case BossRushStatueUnlock(enumParam138):
                        enumParam = enumParam138;
                }
                this._itemData = dataItem3.byId.get(enumParam);
            }
            flag2 = this._itemData.group == 7;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam90):
                    enumParam = enumParam90;
                case Active(enumParam91):
                    enumParam = enumParam91;
                case Talisman(enumParam92):
                    enumParam = enumParam92;
                case BagItem(enumParam93):
                    enumParam = enumParam93;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam94):
                    enumParam = enumParam94;
                case PreciousLoot(enumParam95):
                    enumParam = enumParam95;
                case Meta(enumParam96):
                    enumParam = enumParam96;
                case Perk(enumParam97):
                    enumParam = enumParam97;
                case Skin(enumParam98):
                    enumParam = enumParam98;
                case Head(enumParam99):
                    enumParam = enumParam99;
                case Aspect(enumParam100):
                    enumParam = enumParam100;
                case BossRushStatueUnlock(enumParam101):
                    enumParam = enumParam101;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam102):
                        enumParam = enumParam102;
                    case Active(enumParam103):
                        enumParam = enumParam103;
                    case Talisman(enumParam104):
                        enumParam = enumParam104;
                    case BagItem(enumParam105):
                        enumParam = enumParam105;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam106):
                        enumParam = enumParam106;
                    case PreciousLoot(enumParam107):
                        enumParam = enumParam107;
                    case Meta(enumParam108):
                        enumParam = enumParam108;
                    case Perk(enumParam109):
                        enumParam = enumParam109;
                    case Skin(enumParam110):
                        enumParam = enumParam110;
                    case Head(enumParam111):
                        enumParam = enumParam111;
                    case Aspect(enumParam112):
                        enumParam = enumParam112;
                    case BossRushStatueUnlock(enumParam113):
                        enumParam = enumParam113;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam114):
                        enumParam = enumParam114;
                    case Active(enumParam115):
                        enumParam = enumParam115;
                    case Talisman(enumParam116):
                        enumParam = enumParam116;
                    case BagItem(enumParam117):
                        enumParam = enumParam117;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam118):
                        enumParam = enumParam118;
                    case PreciousLoot(enumParam119):
                        enumParam = enumParam119;
                    case Meta(enumParam120):
                        enumParam = enumParam120;
                    case Perk(enumParam121):
                        enumParam = enumParam121;
                    case Skin(enumParam122):
                        enumParam = enumParam122;
                    case Head(enumParam123):
                        enumParam = enumParam123;
                    case Aspect(enumParam124):
                        enumParam = enumParam124;
                    case BossRushStatueUnlock(enumParam125):
                        enumParam = enumParam125;
                }
                this._itemData = dataItem3.byId.get(enumParam);
            }
            flag2 = this._itemData.group == 7;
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
        for (fa_it in aInf.forbiddenAffixes) {
            fa = fa_it;
            if (this.hasAffix(fa.affix)) {
                return false;
            }
        }
        var k1_2: String;
        for (k1 in this.affixes) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
            var byId: haxe.ds.StringMap<Dynamic> = dataAffix.byId;
            get2 = dataAffix.byId.get(k1);
            commonProps = get2.commonProps;
            if (cast(get2.commonProps.isDmgAffix, Bool)) {
                countDamageAffixes++;
            }
            var affixById: haxe.ds.StringMap<Dynamic> = Data.affix.byId;
            k1_2 = k1;
            get3 = affixById.get(k1);
            for (fa in get3.forbiddenAffixes) {
                k1_2 = fa.affix;
                if (k1_2 == aInf.id) {
                    return false;
                }
            }
        }
        if (aInf.bonusItem != null) {
            for (i in aInf.bonusItem) {
                var kind2: tool.InventItemKind = this.kind;
                switch (kind2) {
                    case Weapon(enumParam348):
                        k1_2 = enumParam348;
                    case Active(enumParam349):
                        k1_2 = enumParam349;
                    case Talisman(enumParam350):
                        k1_2 = enumParam350;
                    case BagItem(enumParam351):
                        k1_2 = enumParam351;
                    case __D_Passive:
                        k1_2 = null;
                    case Consumable(enumParam352):
                        k1_2 = enumParam352;
                    case PreciousLoot(enumParam353):
                        k1_2 = enumParam353;
                    case Meta(enumParam354):
                        k1_2 = enumParam354;
                    case Perk(enumParam355):
                        k1_2 = enumParam355;
                    case Skin(enumParam356):
                        k1_2 = enumParam356;
                    case Head(enumParam357):
                        k1_2 = enumParam357;
                    case Aspect(enumParam358):
                        k1_2 = enumParam358;
                    case BossRushStatueUnlock(enumParam359):
                        k1_2 = enumParam359;
                }
                if (i.item == k1_2) {
                    return true;
                }
            }
        }
        if (aInf.itemRestriction != null) {
            var aInfItemRestriction: Int = cast(aInf.itemRestriction, Int);
            switch (aInfItemRestriction) {
                case 0:
                    if (this._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind3: tool.InventItemKind = this.kind;
                        switch (kind3) {
                            case Weapon(enumParam360):
                                k1_2 = enumParam360;
                            case Active(enumParam361):
                                k1_2 = enumParam361;
                            case Talisman(enumParam362):
                                k1_2 = enumParam362;
                            case BagItem(enumParam363):
                                k1_2 = enumParam363;
                            case __D_Passive:
                                k1_2 = null;
                            case Consumable(enumParam364):
                                k1_2 = enumParam364;
                            case PreciousLoot(enumParam365):
                                k1_2 = enumParam365;
                            case Meta(enumParam366):
                                k1_2 = enumParam366;
                            case Perk(enumParam367):
                                k1_2 = enumParam367;
                            case Skin(enumParam368):
                                k1_2 = enumParam368;
                            case Head(enumParam369):
                                k1_2 = enumParam369;
                            case Aspect(enumParam370):
                                k1_2 = enumParam370;
                            case BossRushStatueUnlock(enumParam371):
                                k1_2 = enumParam371;
                        }
                        this._itemData = dataItem.byId.get(k1_2);
                    }
                    itemData = this._itemData;
                    if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                        return false;
                    }
                case 1:
                    if (this._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = this.kind;
                        switch (kind4) {
                            case Weapon(enumParam372):
                                k1_2 = enumParam372;
                            case Active(enumParam373):
                                k1_2 = enumParam373;
                            case Talisman(enumParam374):
                                k1_2 = enumParam374;
                            case BagItem(enumParam375):
                                k1_2 = enumParam375;
                            case __D_Passive:
                                k1_2 = null;
                            case Consumable(enumParam376):
                                k1_2 = enumParam376;
                            case PreciousLoot(enumParam377):
                                k1_2 = enumParam377;
                            case Meta(enumParam378):
                                k1_2 = enumParam378;
                            case Perk(enumParam379):
                                k1_2 = enumParam379;
                            case Skin(enumParam380):
                                k1_2 = enumParam380;
                            case Head(enumParam381):
                                k1_2 = enumParam381;
                            case Aspect(enumParam382):
                                k1_2 = enumParam382;
                            case BossRushStatueUnlock(enumParam383):
                                k1_2 = enumParam383;
                        }
                        this._itemData = dataItem2.byId.get(k1_2);
                    }
                    itemData2 = this._itemData;
                    if (itemData2.group != 0 && itemData2.group != 1 && itemData2.group != 2 && itemData2.group != 3) {
                        return false;
                    }
                case 2:
                    if (this._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = this.kind;
                        switch (kind5) {
                            case Weapon(enumParam384):
                                k1_2 = enumParam384;
                            case Active(enumParam385):
                                k1_2 = enumParam385;
                            case Talisman(enumParam386):
                                k1_2 = enumParam386;
                            case BagItem(enumParam387):
                                k1_2 = enumParam387;
                            case __D_Passive:
                                k1_2 = null;
                            case Consumable(enumParam388):
                                k1_2 = enumParam388;
                            case PreciousLoot(enumParam389):
                                k1_2 = enumParam389;
                            case Meta(enumParam390):
                                k1_2 = enumParam390;
                            case Perk(enumParam391):
                                k1_2 = enumParam391;
                            case Skin(enumParam392):
                                k1_2 = enumParam392;
                            case Head(enumParam393):
                                k1_2 = enumParam393;
                            case Aspect(enumParam394):
                                k1_2 = enumParam394;
                            case BossRushStatueUnlock(enumParam395):
                                k1_2 = enumParam395;
                        }
                        this._itemData = dataItem3.byId.get(k1_2);
                    }
                    itemData3 = this._itemData;
                    var flag: Bool;
                    if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
                        if (this._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = this.kind;
                            switch (kind6) {
                                case Weapon(enumParam396):
                                    k1_2 = enumParam396;
                                case Active(enumParam397):
                                    k1_2 = enumParam397;
                                case Talisman(enumParam398):
                                    k1_2 = enumParam398;
                                case BagItem(enumParam399):
                                    k1_2 = enumParam399;
                                case __D_Passive:
                                    k1_2 = null;
                                case Consumable(enumParam400):
                                    k1_2 = enumParam400;
                                case PreciousLoot(enumParam401):
                                    k1_2 = enumParam401;
                                case Meta(enumParam402):
                                    k1_2 = enumParam402;
                                case Perk(enumParam403):
                                    k1_2 = enumParam403;
                                case Skin(enumParam404):
                                    k1_2 = enumParam404;
                                case Head(enumParam405):
                                    k1_2 = enumParam405;
                                case Aspect(enumParam406):
                                    k1_2 = enumParam406;
                                case BossRushStatueUnlock(enumParam407):
                                    k1_2 = enumParam407;
                            }
                            this._itemData = dataItem4.byId.get(k1_2);
                        }
                        itemData4 = this._itemData;
                        flag = !(itemData4.group == 0 || itemData4.group == 1 || itemData4.group == 2 || itemData4.group == 3);
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        return false;
                    }
                case 3:
                    if (this._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind7: tool.InventItemKind = this.kind;
                        switch (kind7) {
                            case Weapon(enumParam408):
                                k1_2 = enumParam408;
                            case Active(enumParam409):
                                k1_2 = enumParam409;
                            case Talisman(enumParam410):
                                k1_2 = enumParam410;
                            case BagItem(enumParam411):
                                k1_2 = enumParam411;
                            case __D_Passive:
                                k1_2 = null;
                            case Consumable(enumParam412):
                                k1_2 = enumParam412;
                            case PreciousLoot(enumParam413):
                                k1_2 = enumParam413;
                            case Meta(enumParam414):
                                k1_2 = enumParam414;
                            case Perk(enumParam415):
                                k1_2 = enumParam415;
                            case Skin(enumParam416):
                                k1_2 = enumParam416;
                            case Head(enumParam417):
                                k1_2 = enumParam417;
                            case Aspect(enumParam418):
                                k1_2 = enumParam418;
                            case BossRushStatueUnlock(enumParam419):
                                k1_2 = enumParam419;
                        }
                        this._itemData = dataItem5.byId.get(k1_2);
                    }
                    if (this._itemData.group != 7) {
                        return false;
                    }
            }
        }
        var enumParam: String = "Legendary";
        if (k == "Legendary") {
            if (!this.canBeSold(false)) {
                return false;
            }
            if (this._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind8: tool.InventItemKind = this.kind;
                switch (kind8) {
                    case Weapon(enumParam420):
                        enumParam = enumParam420;
                    case Active(enumParam421):
                        enumParam = enumParam421;
                    case Talisman(enumParam422):
                        enumParam = enumParam422;
                    case BagItem(enumParam423):
                        enumParam = enumParam423;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam424):
                        enumParam = enumParam424;
                    case PreciousLoot(enumParam425):
                        enumParam = enumParam425;
                    case Meta(enumParam426):
                        enumParam = enumParam426;
                    case Perk(enumParam427):
                        enumParam = enumParam427;
                    case Skin(enumParam428):
                        enumParam = enumParam428;
                    case Head(enumParam429):
                        enumParam = enumParam429;
                    case Aspect(enumParam430):
                        enumParam = enumParam430;
                    case BossRushStatueUnlock(enumParam431):
                        enumParam = enumParam431;
                }
                this._itemData = dataItem6.byId.get(enumParam);
            }
            itemData5 = this._itemData;
            var flag2: Bool;
            if (itemData5.group != 4 && itemData5.group != 5 && itemData5.group != 6) {
                if (this._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind9: tool.InventItemKind = this.kind;
                    switch (kind9) {
                        case Weapon(enumParam432):
                            enumParam = enumParam432;
                        case Active(enumParam433):
                            enumParam = enumParam433;
                        case Talisman(enumParam434):
                            enumParam = enumParam434;
                        case BagItem(enumParam435):
                            enumParam = enumParam435;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam436):
                            enumParam = enumParam436;
                        case PreciousLoot(enumParam437):
                            enumParam = enumParam437;
                        case Meta(enumParam438):
                            enumParam = enumParam438;
                        case Perk(enumParam439):
                            enumParam = enumParam439;
                        case Skin(enumParam440):
                            enumParam = enumParam440;
                        case Head(enumParam441):
                            enumParam = enumParam441;
                        case Aspect(enumParam442):
                            enumParam = enumParam442;
                        case BossRushStatueUnlock(enumParam443):
                            enumParam = enumParam443;
                    }
                    this._itemData = dataItem7.byId.get(enumParam);
                }
                itemData6 = this._itemData;
                flag2 = !(itemData6.group == 0 || itemData6.group == 1 || itemData6.group == 2 || itemData6.group == 3);
            } else {
                flag2 = false;
            }
            if (flag2) {
                return false;
            }
        }
        for (i in aInf.forbiddenItem) {
            var kind10: tool.InventItemKind = this.kind;
            switch (kind10) {
                case Weapon(enumParam444):
                    enumParam = enumParam444;
                case Active(enumParam445):
                    enumParam = enumParam445;
                case Talisman(enumParam446):
                    enumParam = enumParam446;
                case BagItem(enumParam447):
                    enumParam = enumParam447;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam448):
                    enumParam = enumParam448;
                case PreciousLoot(enumParam449):
                    enumParam = enumParam449;
                case Meta(enumParam450):
                    enumParam = enumParam450;
                case Perk(enumParam451):
                    enumParam = enumParam451;
                case Skin(enumParam452):
                    enumParam = enumParam452;
                case Head(enumParam453):
                    enumParam = enumParam453;
                case Aspect(enumParam454):
                    enumParam = enumParam454;
                case BossRushStatueUnlock(enumParam455):
                    enumParam = enumParam455;
            }
            if (i.item == enumParam) {
                return false;
            }
        }
        var t: { var tag: String; } = null;
        for (t_it in (cast aInf.forbiddenTags : Array<{ var tag: String; }>)) {
            t = t_it;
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam37):
                    enumParam = enumParam37;
                case Active(enumParam38):
                    enumParam = enumParam38;
                case Talisman(enumParam39):
                    enumParam = enumParam39;
                case BagItem(enumParam40):
                    enumParam = enumParam40;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam41):
                    enumParam = enumParam41;
                case PreciousLoot(enumParam42):
                    enumParam = enumParam42;
                case Meta(enumParam43):
                    enumParam = enumParam43;
                case Perk(enumParam44):
                    enumParam = enumParam44;
                case Skin(enumParam45):
                    enumParam = enumParam45;
                case Head(enumParam46):
                    enumParam = enumParam46;
                case Aspect(enumParam47):
                    enumParam = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    enumParam = enumParam48;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = this._itemData;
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
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam182):
                    enumParam = enumParam182;
                case Active(enumParam183):
                    enumParam = enumParam183;
                case Talisman(enumParam184):
                    enumParam = enumParam184;
                case BagItem(enumParam185):
                    enumParam = enumParam185;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam186):
                    enumParam = enumParam186;
                case PreciousLoot(enumParam187):
                    enumParam = enumParam187;
                case Meta(enumParam188):
                    enumParam = enumParam188;
                case Perk(enumParam189):
                    enumParam = enumParam189;
                case Skin(enumParam190):
                    enumParam = enumParam190;
                case Head(enumParam191):
                    enumParam = enumParam191;
                case Aspect(enumParam192):
                    enumParam = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    enumParam = enumParam193;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam194):
                        enumParam = enumParam194;
                    case Active(enumParam195):
                        enumParam = enumParam195;
                    case Talisman(enumParam196):
                        enumParam = enumParam196;
                    case BagItem(enumParam197):
                        enumParam = enumParam197;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam198):
                        enumParam = enumParam198;
                    case PreciousLoot(enumParam199):
                        enumParam = enumParam199;
                    case Meta(enumParam200):
                        enumParam = enumParam200;
                    case Perk(enumParam201):
                        enumParam = enumParam201;
                    case Skin(enumParam202):
                        enumParam = enumParam202;
                    case Head(enumParam203):
                        enumParam = enumParam203;
                    case Aspect(enumParam204):
                        enumParam = enumParam204;
                    case BossRushStatueUnlock(enumParam205):
                        enumParam = enumParam205;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = this._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2 && !this.hasTag("ManualAmmoRefill")) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam206):
                        enumParam = enumParam206;
                    case Active(enumParam207):
                        enumParam = enumParam207;
                    case Talisman(enumParam208):
                        enumParam = enumParam208;
                    case BagItem(enumParam209):
                        enumParam = enumParam209;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam210):
                        enumParam = enumParam210;
                    case PreciousLoot(enumParam211):
                        enumParam = enumParam211;
                    case Meta(enumParam212):
                        enumParam = enumParam212;
                    case Perk(enumParam213):
                        enumParam = enumParam213;
                    case Skin(enumParam214):
                        enumParam = enumParam214;
                    case Head(enumParam215):
                        enumParam = enumParam215;
                    case Aspect(enumParam216):
                        enumParam = enumParam216;
                    case BossRushStatueUnlock(enumParam217):
                        enumParam = enumParam217;
                }
                flag3 = enumParam != null;
            }
            var flag4: Bool;
            if (flag3) {
                if (this._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = this.kind;
                    switch (kind5) {
                        case Weapon(enumParam218):
                            enumParam = enumParam218;
                        case Active(enumParam219):
                            enumParam = enumParam219;
                        case Talisman(enumParam220):
                            enumParam = enumParam220;
                        case BagItem(enumParam221):
                            enumParam = enumParam221;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam222):
                            enumParam = enumParam222;
                        case PreciousLoot(enumParam223):
                            enumParam = enumParam223;
                        case Meta(enumParam224):
                            enumParam = enumParam224;
                        case Perk(enumParam225):
                            enumParam = enumParam225;
                        case Skin(enumParam226):
                            enumParam = enumParam226;
                        case Head(enumParam227):
                            enumParam = enumParam227;
                        case Aspect(enumParam228):
                            enumParam = enumParam228;
                        case BossRushStatueUnlock(enumParam229):
                            enumParam = enumParam229;
                    }
                    this._itemData = dataItem2.byId.get(enumParam);
                }
                flag4 = this._itemData.commonProps.ammo != null;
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
            var kind: tool.InventItemKind = this.kind;
            switch (kind) {
                case Weapon(enumParam21):
                    enumParam = enumParam21;
                case Active(enumParam22):
                    enumParam = enumParam22;
                case Talisman(enumParam23):
                    enumParam = enumParam23;
                case BagItem(enumParam24):
                    enumParam = enumParam24;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam25):
                    enumParam = enumParam25;
                case PreciousLoot(enumParam26):
                    enumParam = enumParam26;
                case Meta(enumParam27):
                    enumParam = enumParam27;
                case Perk(enumParam28):
                    enumParam = enumParam28;
                case Skin(enumParam29):
                    enumParam = enumParam29;
                case Head(enumParam30):
                    enumParam = enumParam30;
                case Aspect(enumParam31):
                    enumParam = enumParam31;
                case BossRushStatueUnlock(enumParam32):
                    enumParam = enumParam32;
            }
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
                    var kind2: tool.InventItemKind;
                    kind2 = this.kind;
                    switch (kind2) {
                        case Weapon(enumParam52):
                            enumParam = enumParam52;
                        case Active(enumParam53):
                            enumParam = enumParam53;
                        case Talisman(enumParam54):
                            enumParam = enumParam54;
                        case BagItem(enumParam55):
                            enumParam = enumParam55;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam56):
                            enumParam = enumParam56;
                        case PreciousLoot(enumParam57):
                            enumParam = enumParam57;
                        case Meta(enumParam58):
                            enumParam = enumParam58;
                        case Perk(enumParam59):
                            enumParam = enumParam59;
                        case Skin(enumParam60):
                            enumParam = enumParam60;
                        case Head(enumParam61):
                            enumParam = enumParam61;
                        case Aspect(enumParam62):
                            enumParam = enumParam62;
                        case BossRushStatueUnlock(enumParam63):
                            enumParam = enumParam63;
                    }
                    flag = smallHealingKind != enumParam;
                } else {
                    flag = false;
                }
                if (!flag) {
                    var largeHealingKind: String;
                    if (this.isLargeHealing()) {
                        largeHealingKind = level.LootGen.getLargeHealingKind();
                        var kind3: tool.InventItemKind;
                        kind3 = this.kind;
                        switch (kind3) {
                            case Weapon(enumParam64):
                                enumParam = enumParam64;
                            case Active(enumParam65):
                                enumParam = enumParam65;
                            case Talisman(enumParam66):
                                enumParam = enumParam66;
                            case BagItem(enumParam67):
                                enumParam = enumParam67;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam68):
                                enumParam = enumParam68;
                            case PreciousLoot(enumParam69):
                                enumParam = enumParam69;
                            case Meta(enumParam70):
                                enumParam = enumParam70;
                            case Perk(enumParam71):
                                enumParam = enumParam71;
                            case Skin(enumParam72):
                                enumParam = enumParam72;
                            case Head(enumParam73):
                                enumParam = enumParam73;
                            case Aspect(enumParam74):
                                enumParam = enumParam74;
                            case BossRushStatueUnlock(enumParam75):
                                enumParam = enumParam75;
                        }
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
            if (this._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = this.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam218):
                        enumParam = enumParam218;
                    case Active(enumParam219):
                        enumParam = enumParam219;
                    case Talisman(enumParam220):
                        enumParam = enumParam220;
                    case BagItem(enumParam221):
                        enumParam = enumParam221;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam222):
                        enumParam = enumParam222;
                    case PreciousLoot(enumParam223):
                        enumParam = enumParam223;
                    case Meta(enumParam224):
                        enumParam = enumParam224;
                    case Perk(enumParam225):
                        enumParam = enumParam225;
                    case Skin(enumParam226):
                        enumParam = enumParam226;
                    case Head(enumParam227):
                        enumParam = enumParam227;
                    case Aspect(enumParam228):
                        enumParam = enumParam228;
                    case BossRushStatueUnlock(enumParam229):
                        enumParam = enumParam229;
                }
                this._itemData = dataItem.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = this._itemData;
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
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam230):
                    enumParam3 = enumParam230;
                case Active(enumParam231):
                    enumParam3 = enumParam231;
                case Talisman(enumParam232):
                    enumParam3 = enumParam232;
                case BagItem(enumParam233):
                    enumParam3 = enumParam233;
                case __D_Passive:
                    enumParam3 = null;
                case Consumable(enumParam234):
                    enumParam3 = enumParam234;
                case PreciousLoot(enumParam235):
                    enumParam3 = enumParam235;
                case Meta(enumParam236):
                    enumParam3 = enumParam236;
                case Perk(enumParam237):
                    enumParam3 = enumParam237;
                case Skin(enumParam238):
                    enumParam3 = enumParam238;
                case Head(enumParam239):
                    enumParam3 = enumParam239;
                case Aspect(enumParam240):
                    enumParam3 = enumParam240;
                case BossRushStatueUnlock(enumParam241):
                    enumParam3 = enumParam241;
            }
            this._itemData = dataItem2.byId.get(enumParam3);
        }
        var itemData2: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = this.kind;
                switch (kind7) {
                    case Weapon(enumParam242):
                        enumParam3 = enumParam242;
                    case Active(enumParam243):
                        enumParam3 = enumParam243;
                    case Talisman(enumParam244):
                        enumParam3 = enumParam244;
                    case BagItem(enumParam245):
                        enumParam3 = enumParam245;
                    case __D_Passive:
                        enumParam3 = null;
                    case Consumable(enumParam246):
                        enumParam3 = enumParam246;
                    case PreciousLoot(enumParam247):
                        enumParam3 = enumParam247;
                    case Meta(enumParam248):
                        enumParam3 = enumParam248;
                    case Perk(enumParam249):
                        enumParam3 = enumParam249;
                    case Skin(enumParam250):
                        enumParam3 = enumParam250;
                    case Head(enumParam251):
                        enumParam3 = enumParam251;
                    case Aspect(enumParam252):
                        enumParam3 = enumParam252;
                    case BossRushStatueUnlock(enumParam253):
                        enumParam3 = enumParam253;
                }
                this._itemData = dataItem3.byId.get(enumParam3);
            }
            var itemData3: Rows.ItemRow2 = this._itemData;
            flag = itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = this.kind;
                switch (kind8) {
                    case Weapon(enumParam254):
                        enumParam3 = enumParam254;
                    case Active(enumParam255):
                        enumParam3 = enumParam255;
                    case Talisman(enumParam256):
                        enumParam3 = enumParam256;
                    case BagItem(enumParam257):
                        enumParam3 = enumParam257;
                    case __D_Passive:
                        enumParam3 = null;
                    case Consumable(enumParam258):
                        enumParam3 = enumParam258;
                    case PreciousLoot(enumParam259):
                        enumParam3 = enumParam259;
                    case Meta(enumParam260):
                        enumParam3 = enumParam260;
                    case Perk(enumParam261):
                        enumParam3 = enumParam261;
                    case Skin(enumParam262):
                        enumParam3 = enumParam262;
                    case Head(enumParam263):
                        enumParam3 = enumParam263;
                    case Aspect(enumParam264):
                        enumParam3 = enumParam264;
                    case BossRushStatueUnlock(enumParam265):
                        enumParam3 = enumParam265;
                }
                this._itemData = dataItem4.byId.get(enumParam3);
            }
            flag2 = this._itemData.group == 7;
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
                        if (this._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = this.kind;
                            var enumParam4: String;
                            switch (kind5) {
                                case Weapon(enumParam266):
                                    enumParam4 = enumParam266;
                                case Active(enumParam267):
                                    enumParam4 = enumParam267;
                                case Talisman(enumParam268):
                                    enumParam4 = enumParam268;
                                case BagItem(enumParam269):
                                    enumParam4 = enumParam269;
                                case __D_Passive:
                                    enumParam4 = null;
                                case Consumable(enumParam270):
                                    enumParam4 = enumParam270;
                                case PreciousLoot(enumParam271):
                                    enumParam4 = enumParam271;
                                case Meta(enumParam272):
                                    enumParam4 = enumParam272;
                                case Perk(enumParam273):
                                    enumParam4 = enumParam273;
                                case Skin(enumParam274):
                                    enumParam4 = enumParam274;
                                case Head(enumParam275):
                                    enumParam4 = enumParam275;
                                case Aspect(enumParam276):
                                    enumParam4 = enumParam276;
                                case BossRushStatueUnlock(enumParam277):
                                    enumParam4 = enumParam277;
                            }
                            this._itemData = dataItem5.byId.get(enumParam4);
                        }
                        prettifyPrice = Const.prettifyPrice(cast(this._itemData.props.power, Float));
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam117):
                    enumParam = enumParam117;
                case Active(enumParam118):
                    enumParam = enumParam118;
                case Talisman(enumParam119):
                    enumParam = enumParam119;
                case BagItem(enumParam120):
                    enumParam = enumParam120;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam121):
                    enumParam = enumParam121;
                case PreciousLoot(enumParam122):
                    enumParam = enumParam122;
                case Meta(enumParam123):
                    enumParam = enumParam123;
                case Perk(enumParam124):
                    enumParam = enumParam124;
                case Skin(enumParam125):
                    enumParam = enumParam125;
                case Head(enumParam126):
                    enumParam = enumParam126;
                case Aspect(enumParam127):
                    enumParam = enumParam127;
                case BossRushStatueUnlock(enumParam128):
                    enumParam = enumParam128;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam129):
                    enumParam = enumParam129;
                case Active(enumParam130):
                    enumParam = enumParam130;
                case Talisman(enumParam131):
                    enumParam = enumParam131;
                case BagItem(enumParam132):
                    enumParam = enumParam132;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam133):
                    enumParam = enumParam133;
                case PreciousLoot(enumParam134):
                    enumParam = enumParam134;
                case Meta(enumParam135):
                    enumParam = enumParam135;
                case Perk(enumParam136):
                    enumParam = enumParam136;
                case Skin(enumParam137):
                    enumParam = enumParam137;
                case Head(enumParam138):
                    enumParam = enumParam138;
                case Aspect(enumParam139):
                    enumParam = enumParam139;
                case BossRushStatueUnlock(enumParam140):
                    enumParam = enumParam140;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        var castCD2: Float = this._itemData.castCD;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    enumParam = enumParam59;
                case Active(enumParam60):
                    enumParam = enumParam60;
                case Talisman(enumParam61):
                    enumParam = enumParam61;
                case BagItem(enumParam62):
                    enumParam = enumParam62;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam63):
                    enumParam = enumParam63;
                case PreciousLoot(enumParam64):
                    enumParam = enumParam64;
                case Meta(enumParam65):
                    enumParam = enumParam65;
                case Perk(enumParam66):
                    enumParam = enumParam66;
                case Skin(enumParam67):
                    enumParam = enumParam67;
                case Head(enumParam68):
                    enumParam = enumParam68;
                case Aspect(enumParam69):
                    enumParam = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    enumParam = enumParam70;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3) {
            return 0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    enumParam = enumParam71;
                case Active(enumParam72):
                    enumParam = enumParam72;
                case Talisman(enumParam73):
                    enumParam = enumParam73;
                case BagItem(enumParam74):
                    enumParam = enumParam74;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam75):
                    enumParam = enumParam75;
                case PreciousLoot(enumParam76):
                    enumParam = enumParam76;
                case Meta(enumParam77):
                    enumParam = enumParam77;
                case Perk(enumParam78):
                    enumParam = enumParam78;
                case Skin(enumParam79):
                    enumParam = enumParam79;
                case Head(enumParam80):
                    enumParam = enumParam80;
                case Aspect(enumParam81):
                    enumParam = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    enumParam = enumParam82;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        return Std.int(this._itemData.castCD / 3.0);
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam1041):
                    enumParam = enumParam1041;
                case Active(enumParam1042):
                    enumParam = enumParam1042;
                case Talisman(enumParam1043):
                    enumParam = enumParam1043;
                case BagItem(enumParam1044):
                    enumParam = enumParam1044;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1045):
                    enumParam = enumParam1045;
                case PreciousLoot(enumParam1046):
                    enumParam = enumParam1046;
                case Meta(enumParam1047):
                    enumParam = enumParam1047;
                case Perk(enumParam1048):
                    enumParam = enumParam1048;
                case Skin(enumParam1049):
                    enumParam = enumParam1049;
                case Head(enumParam1050):
                    enumParam = enumParam1050;
                case Aspect(enumParam1051):
                    enumParam = enumParam1051;
                case BossRushStatueUnlock(enumParam1052):
                    enumParam = enumParam1052;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = this._itemData;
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
            } else if(e.charAt(0)=="+"){ var base:Float; {var scaled:Float;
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
                        scaled = Const.scaleValueToTier(partProp2, t, cast(inf.commonProps.customScaling, Float));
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
                        scaled = Const.scaleHeroValueToTier(partProp4, t);
                    }
                    if (inf.commonProps.scaledValueCap != null && !cast(isAffix, Bool)) {
                        var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
                        scaled = scaled < commonPropsScaledValueCap ? scaled : commonPropsScaledValueCap;
                    }
                    base=scaled;} v=base*(1.0+this.getDamageBonus());
            } else if (e.charAt(0)=="*"){ var enumParam2:String;
                var kind4: tool.InventItemKind = this.kind;
                switch (kind4) {
                    case Weapon(enumParam1053):
                        enumParam2 = enumParam1053;
                    case Active(enumParam1054):
                        enumParam2 = enumParam1054;
                    case Talisman(enumParam1055):
                        enumParam2 = enumParam1055;
                    case BagItem(enumParam1056):
                        enumParam2 = enumParam1056;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam1057):
                        enumParam2 = enumParam1057;
                    case PreciousLoot(enumParam1058):
                        enumParam2 = enumParam1058;
                    case Meta(enumParam1059):
                        enumParam2 = enumParam1059;
                    case Perk(enumParam1060):
                        enumParam2 = enumParam1060;
                    case Skin(enumParam1061):
                        enumParam2 = enumParam1061;
                    case Head(enumParam1062):
                        enumParam2 = enumParam1062;
                    case Aspect(enumParam1063):
                        enumParam2 = enumParam1063;
                    case BossRushStatueUnlock(enumParam1064):
                        enumParam2 = enumParam1064;
                }
                var enumParam3: String;
                if (enumParam2 == null) {
                    var str2: String = "Missing specific scaling method for field " + k;
                    var str3: String = str2 + " in ";
                    var kind3: tool.InventItemKind = this.kind;
                    switch (kind3) {
                        case Weapon(enumParam1065):
                            enumParam3 = enumParam1065;
                        case Active(enumParam1066):
                            enumParam3 = enumParam1066;
                        case Talisman(enumParam1067):
                            enumParam3 = enumParam1067;
                        case BagItem(enumParam1068):
                            enumParam3 = enumParam1068;
                        case __D_Passive:
                            enumParam3 = null;
                        case Consumable(enumParam1069):
                            enumParam3 = enumParam1069;
                        case PreciousLoot(enumParam1070):
                            enumParam3 = enumParam1070;
                        case Meta(enumParam1071):
                            enumParam3 = enumParam1071;
                        case Perk(enumParam1072):
                            enumParam3 = enumParam1072;
                        case Skin(enumParam1073):
                            enumParam3 = enumParam1073;
                        case Head(enumParam1074):
                            enumParam3 = enumParam1074;
                        case Aspect(enumParam1075):
                            enumParam3 = enumParam1075;
                        case BossRushStatueUnlock(enumParam1076):
                            enumParam3 = enumParam1076;
                    }
                    throw str3 + enumParam3;
                }
                switch (enumParam2) {
                    case "DiverseDeckJuggernaut":
                        var amount=0.0;
                        if (k == "count") {
                            var field3: Dynamic = Reflect.field(inf.props, "prct3");
                            var field: Float;
                            {var defaultValue:libs.Rand=null; var tmpvar412:Float;
                                if(field3==null) field=0.0; else switch(Type.typeof(field3)){
                                    case TInt,TFloat: field = cast(field3,Float);
                                    case TBool: field = cast(field3,Bool)==true?1.0:0.0;
                                    case TClass(cl):
                                        switch(cl){case Array:
                                            var a:Array<Float> = field3;
                                            field =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                            case String:
                                                field = cast(Std.parseInt("0x"+(field3==null?null:Std.string(field3)).substr(1,999)),Int);
                                            default: field = 0.0;}
                                    default: field = 0.0;
                                }}
                            if(hero!=null){
                                var value2: Float = field * (((hero.maxLife)) : Float);
                                if (value2 > 0.0) {
                                    var n: Int = Std.int(value2 + 0.5);
                                    amount = ((((n:Float) < value2 ? n + 1 : n)) : Int);
                                } else {
                                    if (value2 < 0.0) {
                                        var n2: Int = Std.int(value2 - 0.5);
                                        amount = ((((n2:Float) < value2 ? n2 + 1 : n2)) : Int);
                                    } else {
                                        amount = 0.0;
                                    }
                                }
                            } else {
                                var value3: Float = 100.0 * field;
                                if (value3 > 0.0) {
                                    var n3: Int = Std.int(value3 + 0.5);
                                    amount = ((((n3:Float) < value3 ? n3 + 1 : n3)) : Int);
                                } else {
                                    if (value3 < 0.0) {
                                        var n4: Int = Std.int(value3 - 0.5);
                                        amount = ((((n4:Float) < value3 ? n4 + 1 : n4)) : Int);
                                    } else {
                                        amount = 0.0;
                                    }
                                }
                            }
                            v=amount;
                        } else {
                            if (k == "life") {
                                var field4: Dynamic = Reflect.field(inf.props, "prct2");
                                var field6: Float;
                                {var defaultValue:libs.Rand=null; var tmpvar488:Float;
                                    if(field4==null) field6=0.0; else switch(Type.typeof(field4)){
                                        case TInt,TFloat: field6 = cast(field4,Float);
                                        case TBool: field6 = cast(field4,Bool)==true?1.0:0.0;
                                        case TClass(cl):
                                            switch(cl){case Array:
                                                var a:Array<Float> = field4;
                                                field6 =  a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                                case String:
                                                    field6 = cast(Std.parseInt("0x"+(field4==null?null:Std.string(field4)).substr(1,999)),Int);
                                                default: field6 = 0.0;}
                                        default: field6 = 0.0;
                                    }}
                                if (hero != null) {
                                    var value4: Float = field6 * (((hero.maxLife)) : Float);
                                    if (value4 > 0.0) {
                                        var n5: Int = Std.int(value4 + 0.5);
                                        amount = ((((n5:Float) < value4 ? n5 + 1 : n5)) : Int);
                                    } else {
                                        if (value4 < 0.0) {
                                            var n6: Int = Std.int(value4 - 0.5);
                                            amount = ((((n6:Float) < value4 ? n6 + 1 : n6)) : Int);
                                        } else {
                                            amount = 0.0;
                                        }
                                    }
                                } else {
                                    var value5: Float = 100.0 * field6;
                                    if (value5 > 0.0) {
                                        var n7: Int = Std.int(value5 + 0.5);
                                        amount = ((((n7:Float) < value5 ? n7 + 1 : n7)) : Int);
                                    } else {
                                        if (value5 < 0.0) {
                                            var n8: Int = Std.int(value5 - 0.5);
                                            amount = ((((n8:Float) < value5 ? n8 + 1 : n8)) : Int);
                                        } else {
                                            amount = 0.0;
                                        }
                                    }
                                }
                                v=amount;
                            } else {
                                var commonPropsScaledValueCap7: Float = 1.0 + cast(inf.commonProps.customScaling,Float) * (((t - 1)) : Float);
                                var commonPropsScaledValueCap2: Float = cast(inf.commonProps.scaledValueCap, Float);
                                commonPropsScaledValueCap7 = (commonPropsScaledValueCap7<0.0 ? 0.0 : commonPropsScaledValueCap2<commonPropsScaledValueCap7 ? commonPropsScaledValueCap2 : commonPropsScaledValueCap7);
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
                                var value6: Float = field7 * commonPropsScaledValueCap7;
                                if (value6 >= 0.0) {
                                    amount = ((Std.int(value6)) : Int);
                                } else {
                                    var value7: Int = Std.int(value6);
                                    amount = (((value6 == (value7:Float) ? value7 : value7 - 1)) : Int);
                                }
                                v=amount;
                            }
                        }
                    case "P_AttackSpeed_Combo", "P_Backpack_Melee", "P_Backpack_Ranged", "P_Backpack_Shield", "P_DeployedDmg", "P_DmgKill", "P_DmgNearRanged", "P_DmgRevenge", "P_Food", "P_Hot", "P_NoMobAround", "ExtraHeal":
                        var defaultValue:libs.Rand=null;
                        var partProp5:Float; if(partProp==null) partProp5=0.0; else switch(Type.typeof(partProp)){
                            case TInt,TFloat: partProp5=cast(partProp,Float);
                            case TBool: partProp5=cast(partProp,Bool)==true?1.0:0.0;
                            case TClass(cl):
                                switch(cl){case Array:
                                    var a:Array<Float> = partProp;
                                    partProp5 = a.length==1 ? a[0] : (a[0]+a[1])*0.5;
                                    case String:
                                        partProp5=cast(Std.parseInt("0x"+(partProp==null?null:Std.string(partProp)).substr(1,999)),Int);
                                    default: partProp5=0.0;}
                            default: partProp5=0.0;
                        }
                        var partProp5 = partProp5 + cast(inf.commonProps.customScaling,Float)*(t-1);
                        if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                            var commonPropsScaledValueCap3: Float = cast(inf.commonProps.scaledValueCap, Float);
                            partProp5 = (partProp5<0.0 ? 0.0 : commonPropsScaledValueCap3<partProp5 ? commonPropsScaledValueCap3 : partProp5);
                        }
                        v=partProp5;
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
                        var bounded:Float;                                     if (value8 < commonPropsScaledValueCap4) {
                            bounded = commonPropsScaledValueCap4;
                        } else {
                            if (partProp6 < value8) {
                                bounded = partProp6;
                            } else {
                                bounded = value8;
                            }
                        }
                        v=bounded;
                    case "Lightning", "LightningWhip", "MagnetGrenade", "ThunderShield", "Wings":
                        if (k == "ShockAffectDuration") {
                            var resolve: Dynamic = Data.truelle.resolve(k, null);
                            var resolve3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                            resolve3 = resolve;
                            v = cast(resolve3.value0, Float);
                        } else {
                            var str4: String = "Missing specific scaling method for field " + k;
                            var str5: String = str4 + " in ";
                            var kind6: tool.InventItemKind = this.kind;
                            switch (kind6) {
                                case Weapon(enumParam1089):
                                    enumParam3 = enumParam1089;
                                case Active(enumParam1090):
                                    enumParam3 = enumParam1090;
                                case Talisman(enumParam1091):
                                    enumParam3 = enumParam1091;
                                case BagItem(enumParam1092):
                                    enumParam3 = enumParam1092;
                                case __D_Passive:
                                    enumParam3 = null;
                                case Consumable(enumParam1093):
                                    enumParam3 = enumParam1093;
                                case PreciousLoot(enumParam1094):
                                    enumParam3 = enumParam1094;
                                case Meta(enumParam1095):
                                    enumParam3 = enumParam1095;
                                case Perk(enumParam1096):
                                    enumParam3 = enumParam1096;
                                case Skin(enumParam1097):
                                    enumParam3 = enumParam1097;
                                case Head(enumParam1098):
                                    enumParam3 = enumParam1098;
                                case Aspect(enumParam1099):
                                    enumParam3 = enumParam1099;
                                case BossRushStatueUnlock(enumParam1100):
                                    enumParam3 = enumParam1100;
                            }
                            throw str5 + enumParam3;
                        }
                    case "P_CorruptedHealing":
                        var value9: Float;
                        if (k == "prct") {
                            var defaultValue:libs.Rand=null;
                            var temp = (if(partProp==null) 0.0 else switch(Type.typeof(partProp)){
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
                                temp = (temp<0.0 ? 0.0 : commonPropsScaledValueCap5<temp ? commonPropsScaledValueCap5 : temp);
                            }
                            v=temp;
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
                                var kind7: tool.InventItemKind = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam1101):
                                        enumParam3 = enumParam1101;
                                    case Active(enumParam1102):
                                        enumParam3 = enumParam1102;
                                    case Talisman(enumParam1103):
                                        enumParam3 = enumParam1103;
                                    case BagItem(enumParam1104):
                                        enumParam3 = enumParam1104;
                                    case __D_Passive:
                                        enumParam3 = null;
                                    case Consumable(enumParam1105):
                                        enumParam3 = enumParam1105;
                                    case PreciousLoot(enumParam1106):
                                        enumParam3 = enumParam1106;
                                    case Meta(enumParam1107):
                                        enumParam3 = enumParam1107;
                                    case Perk(enumParam1108):
                                        enumParam3 = enumParam1108;
                                    case Skin(enumParam1109):
                                        enumParam3 = enumParam1109;
                                    case Head(enumParam1110):
                                        enumParam3 = enumParam1110;
                                    case Aspect(enumParam1111):
                                        enumParam3 = enumParam1111;
                                    case BossRushStatueUnlock(enumParam1112):
                                        enumParam3 = enumParam1112;
                                }
                                throw str7 + enumParam3;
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
                        var bounded:Float;                                     if (value13 < partProp7) {
                            bounded = partProp7;
                        } else {
                            if (commonPropsScaledValueCap6 < value13) {
                                bounded = commonPropsScaledValueCap6;
                            } else {
                                bounded = value13;
                            }
                        }
                        v=bounded;
                    default:
                        var str8: String = "Missing specific scaling method for field " + k;
                        var str9: String = str8 + " in ";
                        var kind5: tool.InventItemKind = this.kind;
                        switch (kind5) {
                            case Weapon(enumParam1077):
                                enumParam3 = enumParam1077;
                            case Active(enumParam1078):
                                enumParam3 = enumParam1078;
                            case Talisman(enumParam1079):
                                enumParam3 = enumParam1079;
                            case BagItem(enumParam1080):
                                enumParam3 = enumParam1080;
                            case __D_Passive:
                                enumParam3 = null;
                            case Consumable(enumParam1081):
                                enumParam3 = enumParam1081;
                            case PreciousLoot(enumParam1082):
                                enumParam3 = enumParam1082;
                            case Meta(enumParam1083):
                                enumParam3 = enumParam1083;
                            case Perk(enumParam1084):
                                enumParam3 = enumParam1084;
                            case Skin(enumParam1085):
                                enumParam3 = enumParam1085;
                            case Head(enumParam1086):
                                enumParam3 = enumParam1086;
                            case Aspect(enumParam1087):
                                enumParam3 = enumParam1087;
                            case BossRushStatueUnlock(enumParam1088):
                                enumParam3 = enumParam1088;
                        }
                        throw str9 + enumParam3;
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
                    var value14: Float;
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
        var str: String;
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
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = this.kind;
                var rtItemKind: String;
                switch (kind5) {
                    case Weapon(enumParam762):
                        rtItemKind = enumParam762;
                    case Active(enumParam763):
                        rtItemKind = enumParam763;
                    case Talisman(enumParam764):
                        rtItemKind = enumParam764;
                    case BagItem(enumParam765):
                        rtItemKind = enumParam765;
                    case __D_Passive:
                        rtItemKind = null;
                    case Consumable(enumParam766):
                        rtItemKind = enumParam766;
                    case PreciousLoot(enumParam767):
                        rtItemKind = enumParam767;
                    case Meta(enumParam768):
                        rtItemKind = enumParam768;
                    case Perk(enumParam769):
                        rtItemKind = enumParam769;
                    case Skin(enumParam770):
                        rtItemKind = enumParam770;
                    case Head(enumParam771):
                        rtItemKind = enumParam771;
                    case Aspect(enumParam772):
                        rtItemKind = enumParam772;
                    case BossRushStatueUnlock(enumParam773):
                        rtItemKind = enumParam773;
                }
                this._itemData = dataItem2.byId.get(rtItemKind);
            }
            return this.getHtmlName(this._itemData.tier1);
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
                        if (this._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = this.kind;
                            switch (kind4) {
                                case Weapon(enumParam836):
                                    enumParam = enumParam836;
                                case Active(enumParam837):
                                    enumParam = enumParam837;
                                case Talisman(enumParam838):
                                    enumParam = enumParam838;
                                case BagItem(enumParam839):
                                    enumParam = enumParam839;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam840):
                                    enumParam = enumParam840;
                                case PreciousLoot(enumParam841):
                                    enumParam = enumParam841;
                                case Meta(enumParam842):
                                    enumParam = enumParam842;
                                case Perk(enumParam843):
                                    enumParam = enumParam843;
                                case Skin(enumParam844):
                                    enumParam = enumParam844;
                                case Head(enumParam845):
                                    enumParam = enumParam845;
                                case Aspect(enumParam846):
                                    enumParam = enumParam846;
                                case BossRushStatueUnlock(enumParam847):
                                    enumParam = enumParam847;
                            }
                            this._itemData = dataItem.byId.get(enumParam);
                        }
                        return langT.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind5: tool.InventItemKind;
                        kind5 = this.kind;
                        switch (kind5) {
                            case Weapon(enumParam848):
                                enumParam = enumParam848;
                            case Active(enumParam849):
                                enumParam = enumParam849;
                            case Talisman(enumParam850):
                                enumParam = enumParam850;
                            case BagItem(enumParam851):
                                enumParam = enumParam851;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam852):
                                enumParam = enumParam852;
                            case PreciousLoot(enumParam853):
                                enumParam = enumParam853;
                            case Meta(enumParam854):
                                enumParam = enumParam854;
                            case Perk(enumParam855):
                                enumParam = enumParam855;
                            case Skin(enumParam856):
                                enumParam = enumParam856;
                            case Head(enumParam857):
                                enumParam = enumParam857;
                            case Aspect(enumParam858):
                                enumParam = enumParam858;
                            case BossRushStatueUnlock(enumParam859):
                                enumParam = enumParam859;
                        }
                        this._itemData = dataItem2.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind7: tool.InventItemKind;
                            kind7 = this.kind;
                            switch (kind7) {
                                case Weapon(enumParam860):
                                    enumParam = enumParam860;
                                case Active(enumParam861):
                                    enumParam = enumParam861;
                                case Talisman(enumParam862):
                                    enumParam = enumParam862;
                                case BagItem(enumParam863):
                                    enumParam = enumParam863;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam864):
                                    enumParam = enumParam864;
                                case PreciousLoot(enumParam865):
                                    enumParam = enumParam865;
                                case Meta(enumParam866):
                                    enumParam = enumParam866;
                                case Perk(enumParam867):
                                    enumParam = enumParam867;
                                case Skin(enumParam868):
                                    enumParam = enumParam868;
                                case Head(enumParam869):
                                    enumParam = enumParam869;
                                case Aspect(enumParam870):
                                    enumParam = enumParam870;
                                case BossRushStatueUnlock(enumParam871):
                                    enumParam = enumParam871;
                            }
                            this._itemData = dataItem3.byId.get(enumParam);
                        }
                        return langT2.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind8: tool.InventItemKind;
                        kind8 = this.kind;
                        switch (kind8) {
                            case Weapon(enumParam872):
                                enumParam = enumParam872;
                            case Active(enumParam873):
                                enumParam = enumParam873;
                            case Talisman(enumParam874):
                                enumParam = enumParam874;
                            case BagItem(enumParam875):
                                enumParam = enumParam875;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam876):
                                enumParam = enumParam876;
                            case PreciousLoot(enumParam877):
                                enumParam = enumParam877;
                            case Meta(enumParam878):
                                enumParam = enumParam878;
                            case Perk(enumParam879):
                                enumParam = enumParam879;
                            case Skin(enumParam880):
                                enumParam = enumParam880;
                            case Head(enumParam881):
                                enumParam = enumParam881;
                            case Aspect(enumParam882):
                                enumParam = enumParam882;
                            case BossRushStatueUnlock(enumParam883):
                                enumParam = enumParam883;
                        }
                        this._itemData = dataItem4.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind10: tool.InventItemKind;
                            kind10 = this.kind;
                            switch (kind10) {
                                case Weapon(enumParam884):
                                    enumParam = enumParam884;
                                case Active(enumParam885):
                                    enumParam = enumParam885;
                                case Talisman(enumParam886):
                                    enumParam = enumParam886;
                                case BagItem(enumParam887):
                                    enumParam = enumParam887;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam888):
                                    enumParam = enumParam888;
                                case PreciousLoot(enumParam889):
                                    enumParam = enumParam889;
                                case Meta(enumParam890):
                                    enumParam = enumParam890;
                                case Perk(enumParam891):
                                    enumParam = enumParam891;
                                case Skin(enumParam892):
                                    enumParam = enumParam892;
                                case Head(enumParam893):
                                    enumParam = enumParam893;
                                case Aspect(enumParam894):
                                    enumParam = enumParam894;
                                case BossRushStatueUnlock(enumParam895):
                                    enumParam = enumParam895;
                            }
                            this._itemData = dataItem5.byId.get(enumParam);
                        }
                        return langT3.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem6 = Data.item;
                        var kind11: tool.InventItemKind;
                        kind11 = this.kind;
                        switch (kind11) {
                            case Weapon(enumParam896):
                                enumParam = enumParam896;
                            case Active(enumParam897):
                                enumParam = enumParam897;
                            case Talisman(enumParam898):
                                enumParam = enumParam898;
                            case BagItem(enumParam899):
                                enumParam = enumParam899;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam900):
                                enumParam = enumParam900;
                            case PreciousLoot(enumParam901):
                                enumParam = enumParam901;
                            case Meta(enumParam902):
                                enumParam = enumParam902;
                            case Perk(enumParam903):
                                enumParam = enumParam903;
                            case Skin(enumParam904):
                                enumParam = enumParam904;
                            case Head(enumParam905):
                                enumParam = enumParam905;
                            case Aspect(enumParam906):
                                enumParam = enumParam906;
                            case BossRushStatueUnlock(enumParam907):
                                enumParam = enumParam907;
                        }
                        this._itemData = dataItem6.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem7 = Data.item;
                            var kind13: tool.InventItemKind;
                            kind13 = this.kind;
                            switch (kind13) {
                                case Weapon(enumParam908):
                                    enumParam = enumParam908;
                                case Active(enumParam909):
                                    enumParam = enumParam909;
                                case Talisman(enumParam910):
                                    enumParam = enumParam910;
                                case BagItem(enumParam911):
                                    enumParam = enumParam911;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam912):
                                    enumParam = enumParam912;
                                case PreciousLoot(enumParam913):
                                    enumParam = enumParam913;
                                case Meta(enumParam914):
                                    enumParam = enumParam914;
                                case Perk(enumParam915):
                                    enumParam = enumParam915;
                                case Skin(enumParam916):
                                    enumParam = enumParam916;
                                case Head(enumParam917):
                                    enumParam = enumParam917;
                                case Aspect(enumParam918):
                                    enumParam = enumParam918;
                                case BossRushStatueUnlock(enumParam919):
                                    enumParam = enumParam919;
                            }
                            this._itemData = dataItem7.byId.get(enumParam);
                        }
                        return langT4.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem8 = Data.item;
                        var kind14: tool.InventItemKind;
                        kind14 = this.kind;
                        switch (kind14) {
                            case Weapon(enumParam920):
                                enumParam = enumParam920;
                            case Active(enumParam921):
                                enumParam = enumParam921;
                            case Talisman(enumParam922):
                                enumParam = enumParam922;
                            case BagItem(enumParam923):
                                enumParam = enumParam923;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam924):
                                enumParam = enumParam924;
                            case PreciousLoot(enumParam925):
                                enumParam = enumParam925;
                            case Meta(enumParam926):
                                enumParam = enumParam926;
                            case Perk(enumParam927):
                                enumParam = enumParam927;
                            case Skin(enumParam928):
                                enumParam = enumParam928;
                            case Head(enumParam929):
                                enumParam = enumParam929;
                            case Aspect(enumParam930):
                                enumParam = enumParam930;
                            case BossRushStatueUnlock(enumParam931):
                                enumParam = enumParam931;
                        }
                        this._itemData = dataItem8.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem9 = Data.item;
                            var kind16: tool.InventItemKind;
                            kind16 = this.kind;
                            switch (kind16) {
                                case Weapon(enumParam932):
                                    enumParam = enumParam932;
                                case Active(enumParam933):
                                    enumParam = enumParam933;
                                case Talisman(enumParam934):
                                    enumParam = enumParam934;
                                case BagItem(enumParam935):
                                    enumParam = enumParam935;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam936):
                                    enumParam = enumParam936;
                                case PreciousLoot(enumParam937):
                                    enumParam = enumParam937;
                                case Meta(enumParam938):
                                    enumParam = enumParam938;
                                case Perk(enumParam939):
                                    enumParam = enumParam939;
                                case Skin(enumParam940):
                                    enumParam = enumParam940;
                                case Head(enumParam941):
                                    enumParam = enumParam941;
                                case Aspect(enumParam942):
                                    enumParam = enumParam942;
                                case BossRushStatueUnlock(enumParam943):
                                    enumParam = enumParam943;
                            }
                            this._itemData = dataItem9.byId.get(enumParam);
                        }
                        return langT5.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem10 = Data.item;
                        var kind17: tool.InventItemKind;
                        kind17 = this.kind;
                        switch (kind17) {
                            case Weapon(enumParam944):
                                enumParam = enumParam944;
                            case Active(enumParam945):
                                enumParam = enumParam945;
                            case Talisman(enumParam946):
                                enumParam = enumParam946;
                            case BagItem(enumParam947):
                                enumParam = enumParam947;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam948):
                                enumParam = enumParam948;
                            case PreciousLoot(enumParam949):
                                enumParam = enumParam949;
                            case Meta(enumParam950):
                                enumParam = enumParam950;
                            case Perk(enumParam951):
                                enumParam = enumParam951;
                            case Skin(enumParam952):
                                enumParam = enumParam952;
                            case Head(enumParam953):
                                enumParam = enumParam953;
                            case Aspect(enumParam954):
                                enumParam = enumParam954;
                            case BossRushStatueUnlock(enumParam955):
                                enumParam = enumParam955;
                        }
                        this._itemData = dataItem10.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem11 = Data.item;
                            var kind19: tool.InventItemKind;
                            kind19 = this.kind;
                            switch (kind19) {
                                case Weapon(enumParam956):
                                    enumParam = enumParam956;
                                case Active(enumParam957):
                                    enumParam = enumParam957;
                                case Talisman(enumParam958):
                                    enumParam = enumParam958;
                                case BagItem(enumParam959):
                                    enumParam = enumParam959;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam960):
                                    enumParam = enumParam960;
                                case PreciousLoot(enumParam961):
                                    enumParam = enumParam961;
                                case Meta(enumParam962):
                                    enumParam = enumParam962;
                                case Perk(enumParam963):
                                    enumParam = enumParam963;
                                case Skin(enumParam964):
                                    enumParam = enumParam964;
                                case Head(enumParam965):
                                    enumParam = enumParam965;
                                case Aspect(enumParam966):
                                    enumParam = enumParam966;
                                case BossRushStatueUnlock(enumParam967):
                                    enumParam = enumParam967;
                            }
                            this._itemData = dataItem11.byId.get(enumParam);
                        }
                        return langT6.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem12 = Data.item;
                        var kind20: tool.InventItemKind;
                        kind20 = this.kind;
                        switch (kind20) {
                            case Weapon(enumParam968):
                                enumParam = enumParam968;
                            case Active(enumParam969):
                                enumParam = enumParam969;
                            case Talisman(enumParam970):
                                enumParam = enumParam970;
                            case BagItem(enumParam971):
                                enumParam = enumParam971;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam972):
                                enumParam = enumParam972;
                            case PreciousLoot(enumParam973):
                                enumParam = enumParam973;
                            case Meta(enumParam974):
                                enumParam = enumParam974;
                            case Perk(enumParam975):
                                enumParam = enumParam975;
                            case Skin(enumParam976):
                                enumParam = enumParam976;
                            case Head(enumParam977):
                                enumParam = enumParam977;
                            case Aspect(enumParam978):
                                enumParam = enumParam978;
                            case BossRushStatueUnlock(enumParam979):
                                enumParam = enumParam979;
                        }
                        this._itemData = dataItem12.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem13 = Data.item;
                            var kind22: tool.InventItemKind;
                            kind22 = this.kind;
                            switch (kind22) {
                                case Weapon(enumParam980):
                                    enumParam = enumParam980;
                                case Active(enumParam981):
                                    enumParam = enumParam981;
                                case Talisman(enumParam982):
                                    enumParam = enumParam982;
                                case BagItem(enumParam983):
                                    enumParam = enumParam983;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam984):
                                    enumParam = enumParam984;
                                case PreciousLoot(enumParam985):
                                    enumParam = enumParam985;
                                case Meta(enumParam986):
                                    enumParam = enumParam986;
                                case Perk(enumParam987):
                                    enumParam = enumParam987;
                                case Skin(enumParam988):
                                    enumParam = enumParam988;
                                case Head(enumParam989):
                                    enumParam = enumParam989;
                                case Aspect(enumParam990):
                                    enumParam = enumParam990;
                                case BossRushStatueUnlock(enumParam991):
                                    enumParam = enumParam991;
                            }
                            this._itemData = dataItem13.byId.get(enumParam);
                        }
                        return langT7.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem14 = Data.item;
                        var kind23: tool.InventItemKind;
                        kind23 = this.kind;
                        switch (kind23) {
                            case Weapon(enumParam992):
                                enumParam = enumParam992;
                            case Active(enumParam993):
                                enumParam = enumParam993;
                            case Talisman(enumParam994):
                                enumParam = enumParam994;
                            case BagItem(enumParam995):
                                enumParam = enumParam995;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam996):
                                enumParam = enumParam996;
                            case PreciousLoot(enumParam997):
                                enumParam = enumParam997;
                            case Meta(enumParam998):
                                enumParam = enumParam998;
                            case Perk(enumParam999):
                                enumParam = enumParam999;
                            case Skin(enumParam1000):
                                enumParam = enumParam1000;
                            case Head(enumParam1001):
                                enumParam = enumParam1001;
                            case Aspect(enumParam1002):
                                enumParam = enumParam1002;
                            case BossRushStatueUnlock(enumParam1003):
                                enumParam = enumParam1003;
                        }
                        this._itemData = dataItem14.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem15 = Data.item;
                            var kind25: tool.InventItemKind;
                            kind25 = this.kind;
                            switch (kind25) {
                                case Weapon(enumParam1004):
                                    enumParam = enumParam1004;
                                case Active(enumParam1005):
                                    enumParam = enumParam1005;
                                case Talisman(enumParam1006):
                                    enumParam = enumParam1006;
                                case BagItem(enumParam1007):
                                    enumParam = enumParam1007;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1008):
                                    enumParam = enumParam1008;
                                case PreciousLoot(enumParam1009):
                                    enumParam = enumParam1009;
                                case Meta(enumParam1010):
                                    enumParam = enumParam1010;
                                case Perk(enumParam1011):
                                    enumParam = enumParam1011;
                                case Skin(enumParam1012):
                                    enumParam = enumParam1012;
                                case Head(enumParam1013):
                                    enumParam = enumParam1013;
                                case Aspect(enumParam1014):
                                    enumParam = enumParam1014;
                                case BossRushStatueUnlock(enumParam1015):
                                    enumParam = enumParam1015;
                            }
                            this._itemData = dataItem15.byId.get(enumParam);
                        }
                        return langT8.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem16 = Data.item;
                        var kind26: tool.InventItemKind;
                        kind26 = this.kind;
                        switch (kind26) {
                            case Weapon(enumParam1016):
                                enumParam = enumParam1016;
                            case Active(enumParam1017):
                                enumParam = enumParam1017;
                            case Talisman(enumParam1018):
                                enumParam = enumParam1018;
                            case BagItem(enumParam1019):
                                enumParam = enumParam1019;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1020):
                                enumParam = enumParam1020;
                            case PreciousLoot(enumParam1021):
                                enumParam = enumParam1021;
                            case Meta(enumParam1022):
                                enumParam = enumParam1022;
                            case Perk(enumParam1023):
                                enumParam = enumParam1023;
                            case Skin(enumParam1024):
                                enumParam = enumParam1024;
                            case Head(enumParam1025):
                                enumParam = enumParam1025;
                            case Aspect(enumParam1026):
                                enumParam = enumParam1026;
                            case BossRushStatueUnlock(enumParam1027):
                                enumParam = enumParam1027;
                        }
                        this._itemData = dataItem16.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem17 = Data.item;
                            var kind28: tool.InventItemKind;
                            kind28 = this.kind;
                            switch (kind28) {
                                case Weapon(enumParam1028):
                                    enumParam = enumParam1028;
                                case Active(enumParam1029):
                                    enumParam = enumParam1029;
                                case Talisman(enumParam1030):
                                    enumParam = enumParam1030;
                                case BagItem(enumParam1031):
                                    enumParam = enumParam1031;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1032):
                                    enumParam = enumParam1032;
                                case PreciousLoot(enumParam1033):
                                    enumParam = enumParam1033;
                                case Meta(enumParam1034):
                                    enumParam = enumParam1034;
                                case Perk(enumParam1035):
                                    enumParam = enumParam1035;
                                case Skin(enumParam1036):
                                    enumParam = enumParam1036;
                                case Head(enumParam1037):
                                    enumParam = enumParam1037;
                                case Aspect(enumParam1038):
                                    enumParam = enumParam1038;
                                case BossRushStatueUnlock(enumParam1039):
                                    enumParam = enumParam1039;
                            }
                            this._itemData = dataItem17.byId.get(enumParam);
                        }
                        return langT9.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem18: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem18 = Data.item;
                        var kind29: tool.InventItemKind;
                        kind29 = this.kind;
                        switch (kind29) {
                            case Weapon(enumParam1040):
                                enumParam = enumParam1040;
                            case Active(enumParam1041):
                                enumParam = enumParam1041;
                            case Talisman(enumParam1042):
                                enumParam = enumParam1042;
                            case BagItem(enumParam1043):
                                enumParam = enumParam1043;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1044):
                                enumParam = enumParam1044;
                            case PreciousLoot(enumParam1045):
                                enumParam = enumParam1045;
                            case Meta(enumParam1046):
                                enumParam = enumParam1046;
                            case Perk(enumParam1047):
                                enumParam = enumParam1047;
                            case Skin(enumParam1048):
                                enumParam = enumParam1048;
                            case Head(enumParam1049):
                                enumParam = enumParam1049;
                            case Aspect(enumParam1050):
                                enumParam = enumParam1050;
                            case BossRushStatueUnlock(enumParam1051):
                                enumParam = enumParam1051;
                        }
                        this._itemData = dataItem18.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem19: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem19 = Data.item;
                            var kind31: tool.InventItemKind;
                            kind31 = this.kind;
                            switch (kind31) {
                                case Weapon(enumParam1052):
                                    enumParam = enumParam1052;
                                case Active(enumParam1053):
                                    enumParam = enumParam1053;
                                case Talisman(enumParam1054):
                                    enumParam = enumParam1054;
                                case BagItem(enumParam1055):
                                    enumParam = enumParam1055;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1056):
                                    enumParam = enumParam1056;
                                case PreciousLoot(enumParam1057):
                                    enumParam = enumParam1057;
                                case Meta(enumParam1058):
                                    enumParam = enumParam1058;
                                case Perk(enumParam1059):
                                    enumParam = enumParam1059;
                                case Skin(enumParam1060):
                                    enumParam = enumParam1060;
                                case Head(enumParam1061):
                                    enumParam = enumParam1061;
                                case Aspect(enumParam1062):
                                    enumParam = enumParam1062;
                                case BossRushStatueUnlock(enumParam1063):
                                    enumParam = enumParam1063;
                            }
                            this._itemData = dataItem19.byId.get(enumParam);
                        }
                        return langT10.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem20: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem20 = Data.item;
                        var kind32: tool.InventItemKind;
                        kind32 = this.kind;
                        switch (kind32) {
                            case Weapon(enumParam1064):
                                enumParam = enumParam1064;
                            case Active(enumParam1065):
                                enumParam = enumParam1065;
                            case Talisman(enumParam1066):
                                enumParam = enumParam1066;
                            case BagItem(enumParam1067):
                                enumParam = enumParam1067;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1068):
                                enumParam = enumParam1068;
                            case PreciousLoot(enumParam1069):
                                enumParam = enumParam1069;
                            case Meta(enumParam1070):
                                enumParam = enumParam1070;
                            case Perk(enumParam1071):
                                enumParam = enumParam1071;
                            case Skin(enumParam1072):
                                enumParam = enumParam1072;
                            case Head(enumParam1073):
                                enumParam = enumParam1073;
                            case Aspect(enumParam1074):
                                enumParam = enumParam1074;
                            case BossRushStatueUnlock(enumParam1075):
                                enumParam = enumParam1075;
                        }
                        this._itemData = dataItem20.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem21: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem21 = Data.item;
                            var kind34: tool.InventItemKind;
                            kind34 = this.kind;
                            switch (kind34) {
                                case Weapon(enumParam1076):
                                    enumParam = enumParam1076;
                                case Active(enumParam1077):
                                    enumParam = enumParam1077;
                                case Talisman(enumParam1078):
                                    enumParam = enumParam1078;
                                case BagItem(enumParam1079):
                                    enumParam = enumParam1079;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1080):
                                    enumParam = enumParam1080;
                                case PreciousLoot(enumParam1081):
                                    enumParam = enumParam1081;
                                case Meta(enumParam1082):
                                    enumParam = enumParam1082;
                                case Perk(enumParam1083):
                                    enumParam = enumParam1083;
                                case Skin(enumParam1084):
                                    enumParam = enumParam1084;
                                case Head(enumParam1085):
                                    enumParam = enumParam1085;
                                case Aspect(enumParam1086):
                                    enumParam = enumParam1086;
                                case BossRushStatueUnlock(enumParam1087):
                                    enumParam = enumParam1087;
                            }
                            this._itemData = dataItem21.byId.get(enumParam);
                        }
                        return langT11.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem22: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem22 = Data.item;
                        var kind35: tool.InventItemKind;
                        kind35 = this.kind;
                        switch (kind35) {
                            case Weapon(enumParam1088):
                                enumParam = enumParam1088;
                            case Active(enumParam1089):
                                enumParam = enumParam1089;
                            case Talisman(enumParam1090):
                                enumParam = enumParam1090;
                            case BagItem(enumParam1091):
                                enumParam = enumParam1091;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1092):
                                enumParam = enumParam1092;
                            case PreciousLoot(enumParam1093):
                                enumParam = enumParam1093;
                            case Meta(enumParam1094):
                                enumParam = enumParam1094;
                            case Perk(enumParam1095):
                                enumParam = enumParam1095;
                            case Skin(enumParam1096):
                                enumParam = enumParam1096;
                            case Head(enumParam1097):
                                enumParam = enumParam1097;
                            case Aspect(enumParam1098):
                                enumParam = enumParam1098;
                            case BossRushStatueUnlock(enumParam1099):
                                enumParam = enumParam1099;
                        }
                        this._itemData = dataItem22.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
                        if (this._itemData == null) {
                            var dataItem23: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem23 = Data.item;
                            var kind37: tool.InventItemKind;
                            kind37 = this.kind;
                            switch (kind37) {
                                case Weapon(enumParam1100):
                                    enumParam = enumParam1100;
                                case Active(enumParam1101):
                                    enumParam = enumParam1101;
                                case Talisman(enumParam1102):
                                    enumParam = enumParam1102;
                                case BagItem(enumParam1103):
                                    enumParam = enumParam1103;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1104):
                                    enumParam = enumParam1104;
                                case PreciousLoot(enumParam1105):
                                    enumParam = enumParam1105;
                                case Meta(enumParam1106):
                                    enumParam = enumParam1106;
                                case Perk(enumParam1107):
                                    enumParam = enumParam1107;
                                case Skin(enumParam1108):
                                    enumParam = enumParam1108;
                                case Head(enumParam1109):
                                    enumParam = enumParam1109;
                                case Aspect(enumParam1110):
                                    enumParam = enumParam1110;
                                case BossRushStatueUnlock(enumParam1111):
                                    enumParam = enumParam1111;
                            }
                            this._itemData = dataItem23.byId.get(enumParam);
                        }
                        return langT12.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        var dataItem24: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem24 = Data.item;
                        var kind38: tool.InventItemKind;
                        kind38 = this.kind;
                        switch (kind38) {
                            case Weapon(enumParam1112):
                                enumParam = enumParam1112;
                            case Active(enumParam1113):
                                enumParam = enumParam1113;
                            case Talisman(enumParam1114):
                                enumParam = enumParam1114;
                            case BagItem(enumParam1115):
                                enumParam = enumParam1115;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1116):
                                enumParam = enumParam1116;
                            case PreciousLoot(enumParam1117):
                                enumParam = enumParam1117;
                            case Meta(enumParam1118):
                                enumParam = enumParam1118;
                            case Perk(enumParam1119):
                                enumParam = enumParam1119;
                            case Skin(enumParam1120):
                                enumParam = enumParam1120;
                            case Head(enumParam1121):
                                enumParam = enumParam1121;
                            case Aspect(enumParam1122):
                                enumParam = enumParam1122;
                            case BossRushStatueUnlock(enumParam1123):
                                enumParam = enumParam1123;
                        }
                        this._itemData = dataItem24.byId.get(enumParam);
                    }
                    return ItemTools.getBlueprintLocalizedName((cast this._itemData));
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
            var enumParam: String;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind3: tool.InventItemKind = this.kind;
                                switch (kind3) {
                                    case Weapon(enumParam522): enumParam = enumParam522;
                                    case Active(enumParam523): enumParam = enumParam523;
                                    case Talisman(enumParam524): enumParam = enumParam524;
                                    case BagItem(enumParam525): enumParam = enumParam525;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam526): enumParam = enumParam526;
                                    case PreciousLoot(enumParam527): enumParam = enumParam527;
                                    case Meta(enumParam528): enumParam = enumParam528;
                                    case Perk(enumParam529): enumParam = enumParam529;
                                    case Skin(enumParam530): enumParam = enumParam530;
                                    case Head(enumParam531): enumParam = enumParam531;
                                    case Aspect(enumParam532): enumParam = enumParam532;
                                    case BossRushStatueUnlock(enumParam533): enumParam = enumParam533;
                                }
                                this._itemData = dataItem.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = this.kind;
                                switch (kind4) {
                                    case Weapon(enumParam534): enumParam = enumParam534;
                                    case Active(enumParam535): enumParam = enumParam535;
                                    case Talisman(enumParam536): enumParam = enumParam536;
                                    case BagItem(enumParam537): enumParam = enumParam537;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam538): enumParam = enumParam538;
                                    case PreciousLoot(enumParam539): enumParam = enumParam539;
                                    case Meta(enumParam540): enumParam = enumParam540;
                                    case Perk(enumParam541): enumParam = enumParam541;
                                    case Skin(enumParam542): enumParam = enumParam542;
                                    case Head(enumParam543): enumParam = enumParam543;
                                    case Aspect(enumParam544): enumParam = enumParam544;
                                    case BossRushStatueUnlock(enumParam545): enumParam = enumParam545;
                                }
                                this._itemData = dataItem2.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = this.kind;
                                switch (kind5) {
                                    case Weapon(enumParam546): enumParam = enumParam546;
                                    case Active(enumParam547): enumParam = enumParam547;
                                    case Talisman(enumParam548): enumParam = enumParam548;
                                    case BagItem(enumParam549): enumParam = enumParam549;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam550): enumParam = enumParam550;
                                    case PreciousLoot(enumParam551): enumParam = enumParam551;
                                    case Meta(enumParam552): enumParam = enumParam552;
                                    case Perk(enumParam553): enumParam = enumParam553;
                                    case Skin(enumParam554): enumParam = enumParam554;
                                    case Head(enumParam555): enumParam = enumParam555;
                                    case Aspect(enumParam556): enumParam = enumParam556;
                                    case BossRushStatueUnlock(enumParam557): enumParam = enumParam557;
                                }
                                this._itemData = dataItem3.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind6: tool.InventItemKind = this.kind;
                                switch (kind6) {
                                    case Weapon(enumParam558): enumParam = enumParam558;
                                    case Active(enumParam559): enumParam = enumParam559;
                                    case Talisman(enumParam560): enumParam = enumParam560;
                                    case BagItem(enumParam561): enumParam = enumParam561;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam562): enumParam = enumParam562;
                                    case PreciousLoot(enumParam563): enumParam = enumParam563;
                                    case Meta(enumParam564): enumParam = enumParam564;
                                    case Perk(enumParam565): enumParam = enumParam565;
                                    case Skin(enumParam566): enumParam = enumParam566;
                                    case Head(enumParam567): enumParam = enumParam567;
                                    case Aspect(enumParam568): enumParam = enumParam568;
                                    case BossRushStatueUnlock(enumParam569): enumParam = enumParam569;
                                }
                                this._itemData = dataItem4.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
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
                            if (this._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind7: tool.InventItemKind = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam570): enumParam = enumParam570;
                                    case Active(enumParam571): enumParam = enumParam571;
                                    case Talisman(enumParam572): enumParam = enumParam572;
                                    case BagItem(enumParam573): enumParam = enumParam573;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam574): enumParam = enumParam574;
                                    case PreciousLoot(enumParam575): enumParam = enumParam575;
                                    case Meta(enumParam576): enumParam = enumParam576;
                                    case Perk(enumParam577): enumParam = enumParam577;
                                    case Skin(enumParam578): enumParam = enumParam578;
                                    case Head(enumParam579): enumParam = enumParam579;
                                    case Aspect(enumParam580): enumParam = enumParam580;
                                    case BossRushStatueUnlock(enumParam581): enumParam = enumParam581;
                                }
                                this._itemData = dataItem5.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind8: tool.InventItemKind = this.kind;
                                switch (kind8) {
                                    case Weapon(enumParam582): enumParam = enumParam582;
                                    case Active(enumParam583): enumParam = enumParam583;
                                    case Talisman(enumParam584): enumParam = enumParam584;
                                    case BagItem(enumParam585): enumParam = enumParam585;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam586): enumParam = enumParam586;
                                    case PreciousLoot(enumParam587): enumParam = enumParam587;
                                    case Meta(enumParam588): enumParam = enumParam588;
                                    case Perk(enumParam589): enumParam = enumParam589;
                                    case Skin(enumParam590): enumParam = enumParam590;
                                    case Head(enumParam591): enumParam = enumParam591;
                                    case Aspect(enumParam592): enumParam = enumParam592;
                                    case BossRushStatueUnlock(enumParam593): enumParam = enumParam593;
                                }
                                this._itemData = dataItem6.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind9: tool.InventItemKind = this.kind;
                                switch (kind9) {
                                    case Weapon(enumParam594): enumParam = enumParam594;
                                    case Active(enumParam595): enumParam = enumParam595;
                                    case Talisman(enumParam596): enumParam = enumParam596;
                                    case BagItem(enumParam597): enumParam = enumParam597;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam598): enumParam = enumParam598;
                                    case PreciousLoot(enumParam599): enumParam = enumParam599;
                                    case Meta(enumParam600): enumParam = enumParam600;
                                    case Perk(enumParam601): enumParam = enumParam601;
                                    case Skin(enumParam602): enumParam = enumParam602;
                                    case Head(enumParam603): enumParam = enumParam603;
                                    case Aspect(enumParam604): enumParam = enumParam604;
                                    case BossRushStatueUnlock(enumParam605): enumParam = enumParam605;
                                }
                                this._itemData = dataItem7.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind10: tool.InventItemKind = this.kind;
                                switch (kind10) {
                                    case Weapon(enumParam606): enumParam = enumParam606;
                                    case Active(enumParam607): enumParam = enumParam607;
                                    case Talisman(enumParam608): enumParam = enumParam608;
                                    case BagItem(enumParam609): enumParam = enumParam609;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam610): enumParam = enumParam610;
                                    case PreciousLoot(enumParam611): enumParam = enumParam611;
                                    case Meta(enumParam612): enumParam = enumParam612;
                                    case Perk(enumParam613): enumParam = enumParam613;
                                    case Skin(enumParam614): enumParam = enumParam614;
                                    case Head(enumParam615): enumParam = enumParam615;
                                    case Aspect(enumParam616): enumParam = enumParam616;
                                    case BossRushStatueUnlock(enumParam617): enumParam = enumParam617;
                                }
                                this._itemData = dataItem8.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind11: tool.InventItemKind = this.kind;
                                switch (kind11) {
                                    case Weapon(enumParam618): enumParam = enumParam618;
                                    case Active(enumParam619): enumParam = enumParam619;
                                    case Talisman(enumParam620): enumParam = enumParam620;
                                    case BagItem(enumParam621): enumParam = enumParam621;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam622): enumParam = enumParam622;
                                    case PreciousLoot(enumParam623): enumParam = enumParam623;
                                    case Meta(enumParam624): enumParam = enumParam624;
                                    case Perk(enumParam625): enumParam = enumParam625;
                                    case Skin(enumParam626): enumParam = enumParam626;
                                    case Head(enumParam627): enumParam = enumParam627;
                                    case Aspect(enumParam628): enumParam = enumParam628;
                                    case BossRushStatueUnlock(enumParam629): enumParam = enumParam629;
                                }
                                this._itemData = dataItem9.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind12: tool.InventItemKind = this.kind;
                                switch (kind12) {
                                    case Weapon(enumParam630): enumParam = enumParam630;
                                    case Active(enumParam631): enumParam = enumParam631;
                                    case Talisman(enumParam632): enumParam = enumParam632;
                                    case BagItem(enumParam633): enumParam = enumParam633;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam634): enumParam = enumParam634;
                                    case PreciousLoot(enumParam635): enumParam = enumParam635;
                                    case Meta(enumParam636): enumParam = enumParam636;
                                    case Perk(enumParam637): enumParam = enumParam637;
                                    case Skin(enumParam638): enumParam = enumParam638;
                                    case Head(enumParam639): enumParam = enumParam639;
                                    case Aspect(enumParam640): enumParam = enumParam640;
                                    case BossRushStatueUnlock(enumParam641): enumParam = enumParam641;
                                }
                                this._itemData = dataItem10.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind13: tool.InventItemKind = this.kind;
                                switch (kind13) {
                                    case Weapon(enumParam642): enumParam = enumParam642;
                                    case Active(enumParam643): enumParam = enumParam643;
                                    case Talisman(enumParam644): enumParam = enumParam644;
                                    case BagItem(enumParam645): enumParam = enumParam645;
                                    case __D_Passive: enumParam = null;
                                    case Consumable(enumParam646): enumParam = enumParam646;
                                    case PreciousLoot(enumParam647): enumParam = enumParam647;
                                    case Meta(enumParam648): enumParam = enumParam648;
                                    case Perk(enumParam649): enumParam = enumParam649;
                                    case Skin(enumParam650): enumParam = enumParam650;
                                    case Head(enumParam651): enumParam = enumParam651;
                                    case Aspect(enumParam652): enumParam = enumParam652;
                                    case BossRushStatueUnlock(enumParam653): enumParam = enumParam653;
                                }
                                this._itemData = dataItem11.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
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
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            switch (kind14) {
                case Weapon(enumParam654): str = enumParam654;
                case Active(enumParam655): str = enumParam655;
                case Talisman(enumParam656): str = enumParam656;
                case BagItem(enumParam657): str = enumParam657;
                case __D_Passive: str = null;
                case Consumable(enumParam658): str = enumParam658;
                case PreciousLoot(enumParam659): str = enumParam659;
                case Meta(enumParam660): str = enumParam660;
                case Perk(enumParam661): str = enumParam661;
                case Skin(enumParam662): str = enumParam662;
                case Head(enumParam663): str = enumParam663;
                case Aspect(enumParam664): str = enumParam664;
                case BossRushStatueUnlock(enumParam665): str = enumParam665;
            }
            this._itemData = dataItem12.byId.get(str);
        }
        var itemData = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind15: tool.InventItemKind = this.kind;
                switch (kind15) {
                    case Weapon(enumParam666): str = enumParam666;
                    case Active(enumParam667): str = enumParam667;
                    case Talisman(enumParam668): str = enumParam668;
                    case BagItem(enumParam669): str = enumParam669;
                    case __D_Passive: str = null;
                    case Consumable(enumParam670): str = enumParam670;
                    case PreciousLoot(enumParam671): str = enumParam671;
                    case Meta(enumParam672): str = enumParam672;
                    case Perk(enumParam673): str = enumParam673;
                    case Skin(enumParam674): str = enumParam674;
                    case Head(enumParam675): str = enumParam675;
                    case Aspect(enumParam676): str = enumParam676;
                    case BossRushStatueUnlock(enumParam677): str = enumParam677;
                }
                this._itemData = dataItem13.byId.get(str);
            }
            var itemData2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind16: tool.InventItemKind = this.kind;
                switch (kind16) {
                    case Weapon(enumParam678): str = enumParam678;
                    case Active(enumParam679): str = enumParam679;
                    case Talisman(enumParam680): str = enumParam680;
                    case BagItem(enumParam681): str = enumParam681;
                    case __D_Passive: str = null;
                    case Consumable(enumParam682): str = enumParam682;
                    case PreciousLoot(enumParam683): str = enumParam683;
                    case Meta(enumParam684): str = enumParam684;
                    case Perk(enumParam685): str = enumParam685;
                    case Skin(enumParam686): str = enumParam686;
                    case Head(enumParam687): str = enumParam687;
                    case Aspect(enumParam688): str = enumParam688;
                    case BossRushStatueUnlock(enumParam689): str = enumParam689;
                }
                this._itemData = dataItem14.byId.get(str);
            }
            flag2 = this._itemData.group == 7;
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
            var enumParam: String;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem = Data.item;
                                var kind3: tool.InventItemKind;
                                kind3 = this.kind;
                                switch (kind3) {
                                    case Weapon(enumParam499):
                                        enumParam = enumParam499;
                                    case Active(enumParam500):
                                        enumParam = enumParam500;
                                    case Talisman(enumParam501):
                                        enumParam = enumParam501;
                                    case BagItem(enumParam502):
                                        enumParam = enumParam502;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam503):
                                        enumParam = enumParam503;
                                    case PreciousLoot(enumParam504):
                                        enumParam = enumParam504;
                                    case Meta(enumParam505):
                                        enumParam = enumParam505;
                                    case Perk(enumParam506):
                                        enumParam = enumParam506;
                                    case Skin(enumParam507):
                                        enumParam = enumParam507;
                                    case Head(enumParam508):
                                        enumParam = enumParam508;
                                    case Aspect(enumParam509):
                                        enumParam = enumParam509;
                                    case BossRushStatueUnlock(enumParam510):
                                        enumParam = enumParam510;
                                }
                                this._itemData = dataItem.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem2 = Data.item;
                                var kind4: tool.InventItemKind;
                                kind4 = this.kind;
                                switch (kind4) {
                                    case Weapon(enumParam511):
                                        enumParam = enumParam511;
                                    case Active(enumParam512):
                                        enumParam = enumParam512;
                                    case Talisman(enumParam513):
                                        enumParam = enumParam513;
                                    case BagItem(enumParam514):
                                        enumParam = enumParam514;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam515):
                                        enumParam = enumParam515;
                                    case PreciousLoot(enumParam516):
                                        enumParam = enumParam516;
                                    case Meta(enumParam517):
                                        enumParam = enumParam517;
                                    case Perk(enumParam518):
                                        enumParam = enumParam518;
                                    case Skin(enumParam519):
                                        enumParam = enumParam519;
                                    case Head(enumParam520):
                                        enumParam = enumParam520;
                                    case Aspect(enumParam521):
                                        enumParam = enumParam521;
                                    case BossRushStatueUnlock(enumParam522):
                                        enumParam = enumParam522;
                                }
                                this._itemData = dataItem2.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem3 = Data.item;
                                var kind5: tool.InventItemKind;
                                kind5 = this.kind;
                                switch (kind5) {
                                    case Weapon(enumParam523):
                                        enumParam = enumParam523;
                                    case Active(enumParam524):
                                        enumParam = enumParam524;
                                    case Talisman(enumParam525):
                                        enumParam = enumParam525;
                                    case BagItem(enumParam526):
                                        enumParam = enumParam526;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam527):
                                        enumParam = enumParam527;
                                    case PreciousLoot(enumParam528):
                                        enumParam = enumParam528;
                                    case Meta(enumParam529):
                                        enumParam = enumParam529;
                                    case Perk(enumParam530):
                                        enumParam = enumParam530;
                                    case Skin(enumParam531):
                                        enumParam = enumParam531;
                                    case Head(enumParam532):
                                        enumParam = enumParam532;
                                    case Aspect(enumParam533):
                                        enumParam = enumParam533;
                                    case BossRushStatueUnlock(enumParam534):
                                        enumParam = enumParam534;
                                }
                                this._itemData = dataItem3.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem4 = Data.item;
                                var kind6: tool.InventItemKind;
                                kind6 = this.kind;
                                switch (kind6) {
                                    case Weapon(enumParam535):
                                        enumParam = enumParam535;
                                    case Active(enumParam536):
                                        enumParam = enumParam536;
                                    case Talisman(enumParam537):
                                        enumParam = enumParam537;
                                    case BagItem(enumParam538):
                                        enumParam = enumParam538;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam539):
                                        enumParam = enumParam539;
                                    case PreciousLoot(enumParam540):
                                        enumParam = enumParam540;
                                    case Meta(enumParam541):
                                        enumParam = enumParam541;
                                    case Perk(enumParam542):
                                        enumParam = enumParam542;
                                    case Skin(enumParam543):
                                        enumParam = enumParam543;
                                    case Head(enumParam544):
                                        enumParam = enumParam544;
                                    case Aspect(enumParam545):
                                        enumParam = enumParam545;
                                    case BossRushStatueUnlock(enumParam546):
                                        enumParam = enumParam546;
                                }
                                this._itemData = dataItem4.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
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
                            if (this._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem5 = Data.item;
                                var kind7: tool.InventItemKind;
                                kind7 = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam547):
                                        enumParam = enumParam547;
                                    case Active(enumParam548):
                                        enumParam = enumParam548;
                                    case Talisman(enumParam549):
                                        enumParam = enumParam549;
                                    case BagItem(enumParam550):
                                        enumParam = enumParam550;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam551):
                                        enumParam = enumParam551;
                                    case PreciousLoot(enumParam552):
                                        enumParam = enumParam552;
                                    case Meta(enumParam553):
                                        enumParam = enumParam553;
                                    case Perk(enumParam554):
                                        enumParam = enumParam554;
                                    case Skin(enumParam555):
                                        enumParam = enumParam555;
                                    case Head(enumParam556):
                                        enumParam = enumParam556;
                                    case Aspect(enumParam557):
                                        enumParam = enumParam557;
                                    case BossRushStatueUnlock(enumParam558):
                                        enumParam = enumParam558;
                                }
                                this._itemData = dataItem5.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem6 = Data.item;
                                var kind8: tool.InventItemKind;
                                kind8 = this.kind;
                                switch (kind8) {
                                    case Weapon(enumParam559):
                                        enumParam = enumParam559;
                                    case Active(enumParam560):
                                        enumParam = enumParam560;
                                    case Talisman(enumParam561):
                                        enumParam = enumParam561;
                                    case BagItem(enumParam562):
                                        enumParam = enumParam562;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam563):
                                        enumParam = enumParam563;
                                    case PreciousLoot(enumParam564):
                                        enumParam = enumParam564;
                                    case Meta(enumParam565):
                                        enumParam = enumParam565;
                                    case Perk(enumParam566):
                                        enumParam = enumParam566;
                                    case Skin(enumParam567):
                                        enumParam = enumParam567;
                                    case Head(enumParam568):
                                        enumParam = enumParam568;
                                    case Aspect(enumParam569):
                                        enumParam = enumParam569;
                                    case BossRushStatueUnlock(enumParam570):
                                        enumParam = enumParam570;
                                }
                                this._itemData = dataItem6.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem7 = Data.item;
                                var kind9: tool.InventItemKind;
                                kind9 = this.kind;
                                switch (kind9) {
                                    case Weapon(enumParam571):
                                        enumParam = enumParam571;
                                    case Active(enumParam572):
                                        enumParam = enumParam572;
                                    case Talisman(enumParam573):
                                        enumParam = enumParam573;
                                    case BagItem(enumParam574):
                                        enumParam = enumParam574;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam575):
                                        enumParam = enumParam575;
                                    case PreciousLoot(enumParam576):
                                        enumParam = enumParam576;
                                    case Meta(enumParam577):
                                        enumParam = enumParam577;
                                    case Perk(enumParam578):
                                        enumParam = enumParam578;
                                    case Skin(enumParam579):
                                        enumParam = enumParam579;
                                    case Head(enumParam580):
                                        enumParam = enumParam580;
                                    case Aspect(enumParam581):
                                        enumParam = enumParam581;
                                    case BossRushStatueUnlock(enumParam582):
                                        enumParam = enumParam582;
                                }
                                this._itemData = dataItem7.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem8 = Data.item;
                                var kind10: tool.InventItemKind;
                                kind10 = this.kind;
                                switch (kind10) {
                                    case Weapon(enumParam583):
                                        enumParam = enumParam583;
                                    case Active(enumParam584):
                                        enumParam = enumParam584;
                                    case Talisman(enumParam585):
                                        enumParam = enumParam585;
                                    case BagItem(enumParam586):
                                        enumParam = enumParam586;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam587):
                                        enumParam = enumParam587;
                                    case PreciousLoot(enumParam588):
                                        enumParam = enumParam588;
                                    case Meta(enumParam589):
                                        enumParam = enumParam589;
                                    case Perk(enumParam590):
                                        enumParam = enumParam590;
                                    case Skin(enumParam591):
                                        enumParam = enumParam591;
                                    case Head(enumParam592):
                                        enumParam = enumParam592;
                                    case Aspect(enumParam593):
                                        enumParam = enumParam593;
                                    case BossRushStatueUnlock(enumParam594):
                                        enumParam = enumParam594;
                                }
                                this._itemData = dataItem8.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem9 = Data.item;
                                var kind11: tool.InventItemKind;
                                kind11 = this.kind;
                                switch (kind11) {
                                    case Weapon(enumParam595):
                                        enumParam = enumParam595;
                                    case Active(enumParam596):
                                        enumParam = enumParam596;
                                    case Talisman(enumParam597):
                                        enumParam = enumParam597;
                                    case BagItem(enumParam598):
                                        enumParam = enumParam598;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam599):
                                        enumParam = enumParam599;
                                    case PreciousLoot(enumParam600):
                                        enumParam = enumParam600;
                                    case Meta(enumParam601):
                                        enumParam = enumParam601;
                                    case Perk(enumParam602):
                                        enumParam = enumParam602;
                                    case Skin(enumParam603):
                                        enumParam = enumParam603;
                                    case Head(enumParam604):
                                        enumParam = enumParam604;
                                    case Aspect(enumParam605):
                                        enumParam = enumParam605;
                                    case BossRushStatueUnlock(enumParam606):
                                        enumParam = enumParam606;
                                }
                                this._itemData = dataItem9.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem10 = Data.item;
                                var kind12: tool.InventItemKind;
                                kind12 = this.kind;
                                switch (kind12) {
                                    case Weapon(enumParam607):
                                        enumParam = enumParam607;
                                    case Active(enumParam608):
                                        enumParam = enumParam608;
                                    case Talisman(enumParam609):
                                        enumParam = enumParam609;
                                    case BagItem(enumParam610):
                                        enumParam = enumParam610;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam611):
                                        enumParam = enumParam611;
                                    case PreciousLoot(enumParam612):
                                        enumParam = enumParam612;
                                    case Meta(enumParam613):
                                        enumParam = enumParam613;
                                    case Perk(enumParam614):
                                        enumParam = enumParam614;
                                    case Skin(enumParam615):
                                        enumParam = enumParam615;
                                    case Head(enumParam616):
                                        enumParam = enumParam616;
                                    case Aspect(enumParam617):
                                        enumParam = enumParam617;
                                    case BossRushStatueUnlock(enumParam618):
                                        enumParam = enumParam618;
                                }
                                this._itemData = dataItem10.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        overridedMoneyValue = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            overridedMoneyValue = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem11 = Data.item;
                                var kind13: tool.InventItemKind;
                                kind13 = this.kind;
                                switch (kind13) {
                                    case Weapon(enumParam619):
                                        enumParam = enumParam619;
                                    case Active(enumParam620):
                                        enumParam = enumParam620;
                                    case Talisman(enumParam621):
                                        enumParam = enumParam621;
                                    case BagItem(enumParam622):
                                        enumParam = enumParam622;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam623):
                                        enumParam = enumParam623;
                                    case PreciousLoot(enumParam624):
                                        enumParam = enumParam624;
                                    case Meta(enumParam625):
                                        enumParam = enumParam625;
                                    case Perk(enumParam626):
                                        enumParam = enumParam626;
                                    case Skin(enumParam627):
                                        enumParam = enumParam627;
                                    case Head(enumParam628):
                                        enumParam = enumParam628;
                                    case Aspect(enumParam629):
                                        enumParam = enumParam629;
                                    case BossRushStatueUnlock(enumParam630):
                                        enumParam = enumParam630;
                                }
                                this._itemData = dataItem11.byId.get(enumParam);
                            }
                            overridedMoneyValue = this._itemData.moneyCost;
                        }
                    }
                case BossRushStatueUnlock(_):
                    overridedMoneyValue = 0;
            }
        }
        var p: Float = cast(overridedMoneyValue, Int);
        var enumParam2: String;
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            switch (kind14) {
                case Weapon(enumParam631):
                    enumParam2 = enumParam631;
                case Active(enumParam632):
                    enumParam2 = enumParam632;
                case Talisman(enumParam633):
                    enumParam2 = enumParam633;
                case BagItem(enumParam634):
                    enumParam2 = enumParam634;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam635):
                    enumParam2 = enumParam635;
                case PreciousLoot(enumParam636):
                    enumParam2 = enumParam636;
                case Meta(enumParam637):
                    enumParam2 = enumParam637;
                case Perk(enumParam638):
                    enumParam2 = enumParam638;
                case Skin(enumParam639):
                    enumParam2 = enumParam639;
                case Head(enumParam640):
                    enumParam2 = enumParam640;
                case Aspect(enumParam641):
                    enumParam2 = enumParam641;
                case BossRushStatueUnlock(enumParam642):
                    enumParam2 = enumParam642;
            }
            this._itemData = dataItem12.byId.get(enumParam2);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem13 = Data.item;
                var kind15: tool.InventItemKind;
                kind15 = this.kind;
                switch (kind15) {
                    case Weapon(enumParam643):
                        enumParam2 = enumParam643;
                    case Active(enumParam644):
                        enumParam2 = enumParam644;
                    case Talisman(enumParam645):
                        enumParam2 = enumParam645;
                    case BagItem(enumParam646):
                        enumParam2 = enumParam646;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam647):
                        enumParam2 = enumParam647;
                    case PreciousLoot(enumParam648):
                        enumParam2 = enumParam648;
                    case Meta(enumParam649):
                        enumParam2 = enumParam649;
                    case Perk(enumParam650):
                        enumParam2 = enumParam650;
                    case Skin(enumParam651):
                        enumParam2 = enumParam651;
                    case Head(enumParam652):
                        enumParam2 = enumParam652;
                    case Aspect(enumParam653):
                        enumParam2 = enumParam653;
                    case BossRushStatueUnlock(enumParam654):
                        enumParam2 = enumParam654;
                }
                this._itemData = dataItem13.byId.get(enumParam2);
            }
            var itemData2: Rows.ItemRow2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem14 = Data.item;
                var kind16: tool.InventItemKind;
                kind16 = this.kind;
                switch (kind16) {
                    case Weapon(enumParam655):
                        enumParam2 = enumParam655;
                    case Active(enumParam656):
                        enumParam2 = enumParam656;
                    case Talisman(enumParam657):
                        enumParam2 = enumParam657;
                    case BagItem(enumParam658):
                        enumParam2 = enumParam658;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam659):
                        enumParam2 = enumParam659;
                    case PreciousLoot(enumParam660):
                        enumParam2 = enumParam660;
                    case Meta(enumParam661):
                        enumParam2 = enumParam661;
                    case Perk(enumParam662):
                        enumParam2 = enumParam662;
                    case Skin(enumParam663):
                        enumParam2 = enumParam663;
                    case Head(enumParam664):
                        enumParam2 = enumParam664;
                    case Aspect(enumParam665):
                        enumParam2 = enumParam665;
                    case BossRushStatueUnlock(enumParam666):
                        enumParam2 = enumParam666;
                }
                this._itemData = dataItem14.byId.get(enumParam2);
            }
            flag2 = this._itemData.group == 7;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam51):
                    enumParam = enumParam51;
                case Active(enumParam52):
                    enumParam = enumParam52;
                case Talisman(enumParam53):
                    enumParam = enumParam53;
                case BagItem(enumParam54):
                    enumParam = enumParam54;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam55):
                    enumParam = enumParam55;
                case PreciousLoot(enumParam56):
                    enumParam = enumParam56;
                case Meta(enumParam57):
                    enumParam = enumParam57;
                case Perk(enumParam58):
                    enumParam = enumParam58;
                case Skin(enumParam59):
                    enumParam = enumParam59;
                case Head(enumParam60):
                    enumParam = enumParam60;
                case Aspect(enumParam61):
                    enumParam = enumParam61;
                case BossRushStatueUnlock(enumParam62):
                    enumParam = enumParam62;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        if (this._itemData.tier1 == null) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam63):
                        enumParam = enumParam63;
                    case Active(enumParam64):
                        enumParam = enumParam64;
                    case Talisman(enumParam65):
                        enumParam = enumParam65;
                    case BagItem(enumParam66):
                        enumParam = enumParam66;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam67):
                        enumParam = enumParam67;
                    case PreciousLoot(enumParam68):
                        enumParam = enumParam68;
                    case Meta(enumParam69):
                        enumParam = enumParam69;
                    case Perk(enumParam70):
                        enumParam = enumParam70;
                    case Skin(enumParam71):
                        enumParam = enumParam71;
                    case Head(enumParam72):
                        enumParam = enumParam72;
                    case Aspect(enumParam73):
                        enumParam = enumParam73;
                    case BossRushStatueUnlock(enumParam74):
                        enumParam = enumParam74;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind2) {
                case Weapon(enumParam52):
                    enumParam = enumParam52;
                case Active(enumParam53):
                    enumParam = enumParam53;
                case Talisman(enumParam54):
                    enumParam = enumParam54;
                case BagItem(enumParam55):
                    enumParam = enumParam55;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam56):
                    enumParam = enumParam56;
                case PreciousLoot(enumParam57):
                    enumParam = enumParam57;
                case Meta(enumParam58):
                    enumParam = enumParam58;
                case Perk(enumParam59):
                    enumParam = enumParam59;
                case Skin(enumParam60):
                    enumParam = enumParam60;
                case Head(enumParam61):
                    enumParam = enumParam61;
                case Aspect(enumParam62):
                    enumParam = enumParam62;
                case BossRushStatueUnlock(enumParam63):
                    enumParam = enumParam63;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var tier: String = this._itemData.tier1;
        var str: String = k;
        if (tier != k) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam64):
                        str = enumParam64;
                    case Active(enumParam65):
                        str = enumParam65;
                    case Talisman(enumParam66):
                        str = enumParam66;
                    case BagItem(enumParam67):
                        str = enumParam67;
                    case __D_Passive:
                        str = null;
                    case Consumable(enumParam68):
                        str = enumParam68;
                    case PreciousLoot(enumParam69):
                        str = enumParam69;
                    case Meta(enumParam70):
                        str = enumParam70;
                    case Perk(enumParam71):
                        str = enumParam71;
                    case Skin(enumParam72):
                        str = enumParam72;
                    case Head(enumParam73):
                        str = enumParam73;
                    case Aspect(enumParam74):
                        str = enumParam74;
                    case BossRushStatueUnlock(enumParam75):
                        str = enumParam75;
                }
                this._itemData = dataItem2.byId.get(str);
            }
        } else {
            return true;
        }
        return this._itemData.tier2 == k;
    }

    public function getItemKind(): String {
        var kind: tool.InventItemKind = this.kind;
        var k: String;
        switch (kind) {
            case Weapon(enumParam6):
                k = enumParam6;
                return enumParam6;
            case Active(enumParam7):
                k = enumParam7;
                return enumParam7;
            case Talisman(enumParam8):
                k = enumParam8;
                return enumParam8;
            case BagItem(enumParam9):
                k = enumParam9;
                return enumParam9;
            case __D_Passive:
                return null;
            case Consumable(enumParam10):
                k = enumParam10;
                return enumParam10;
            case PreciousLoot(enumParam11):
                k = enumParam11;
                return enumParam11;
            case Meta(enumParam12):
                k = enumParam12;
                return enumParam12;
            case Perk(enumParam13):
                k = enumParam13;
                return enumParam13;
            case Skin(enumParam14):
                k = enumParam14;
                return enumParam14;
            case Head(enumParam15):
                k = enumParam15;
                return enumParam15;
            case Aspect(enumParam16):
                k = enumParam16;
                return enumParam16;
            case BossRushStatueUnlock(enumParam17):
                k = enumParam17;
                return enumParam17;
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
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam108):
                    enumParam = enumParam108;
                case Active(enumParam109):
                    enumParam = enumParam109;
                case Talisman(enumParam110):
                    enumParam = enumParam110;
                case BagItem(enumParam111):
                    enumParam = enumParam111;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam112):
                    enumParam = enumParam112;
                case PreciousLoot(enumParam113):
                    enumParam = enumParam113;
                case Meta(enumParam114):
                    enumParam = enumParam114;
                case Perk(enumParam115):
                    enumParam = enumParam115;
                case Skin(enumParam116):
                    enumParam = enumParam116;
                case Head(enumParam117):
                    enumParam = enumParam117;
                case Aspect(enumParam118):
                    enumParam = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    enumParam = enumParam119;
            }
            flag2 = str != enumParam;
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
        for (k_it in iAffixes) {
            k = k_it;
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam27):
                    enumParam = enumParam27;
                case Active(enumParam28):
                    enumParam = enumParam28;
                case Talisman(enumParam29):
                    enumParam = enumParam29;
                case BagItem(enumParam30):
                    enumParam = enumParam30;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam31):
                    enumParam = enumParam31;
                case PreciousLoot(enumParam32):
                    enumParam = enumParam32;
                case Meta(enumParam33):
                    enumParam = enumParam33;
                case Perk(enumParam34):
                    enumParam = enumParam34;
                case Skin(enumParam35):
                    enumParam = enumParam35;
                case Head(enumParam36):
                    enumParam = enumParam36;
                case Aspect(enumParam37):
                    enumParam = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    enumParam = enumParam38;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        return this._itemData.group == g;
    }

    public function getGroup(): Null<Int> {
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam49):
                    enumParam = enumParam49;
                case Active(enumParam50):
                    enumParam = enumParam50;
                case Talisman(enumParam51):
                    enumParam = enumParam51;
                case BagItem(enumParam52):
                    enumParam = enumParam52;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam53):
                    enumParam = enumParam53;
                case PreciousLoot(enumParam54):
                    enumParam = enumParam54;
                case Meta(enumParam55):
                    enumParam = enumParam55;
                case Perk(enumParam56):
                    enumParam = enumParam56;
                case Skin(enumParam57):
                    enumParam = enumParam57;
                case Head(enumParam58):
                    enumParam = enumParam58;
                case Aspect(enumParam59):
                    enumParam = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    enumParam = enumParam60;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        if (this._itemData == null) {
            return null;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam61):
                    enumParam = enumParam61;
                case Active(enumParam62):
                    enumParam = enumParam62;
                case Talisman(enumParam63):
                    enumParam = enumParam63;
                case BagItem(enumParam64):
                    enumParam = enumParam64;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam65):
                    enumParam = enumParam65;
                case PreciousLoot(enumParam66):
                    enumParam = enumParam66;
                case Meta(enumParam67):
                    enumParam = enumParam67;
                case Perk(enumParam68):
                    enumParam = enumParam68;
                case Skin(enumParam69):
                    enumParam = enumParam69;
                case Head(enumParam70):
                    enumParam = enumParam70;
                case Aspect(enumParam71):
                    enumParam = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    enumParam = enumParam72;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        return this._itemData.group;
    }

    public function getWeaponData(): Rows.WeaponRow {
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = cast null;
        var kind4: tool.InventItemKind = cast null;
        var enumIndex: Int = 0;
        var get3: Dynamic = null;
        var enumParam: String;
        var get2: Dynamic;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam74):
                    enumParam = enumParam74;
                case Active(enumParam75):
                    enumParam = enumParam75;
                case Talisman(enumParam76):
                    enumParam = enumParam76;
                case BagItem(enumParam77):
                    enumParam = enumParam77;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam78):
                    enumParam = enumParam78;
                case PreciousLoot(enumParam79):
                    enumParam = enumParam79;
                case Meta(enumParam80):
                    enumParam = enumParam80;
                case Perk(enumParam81):
                    enumParam = enumParam81;
                case Skin(enumParam82):
                    enumParam = enumParam82;
                case Head(enumParam83):
                    enumParam = enumParam83;
                case Aspect(enumParam84):
                    enumParam = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    enumParam = enumParam85;
            }
            get2 = dataItem.byId.get(enumParam);
            this._itemData = get2;
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            return null;
        }
        try {
            var kind3: tool.InventItemKind = this.kind;
            var enumIndex2: Int = Type.enumIndex(kind3);
            enumParam = switch (kind3) {
                case Weapon(arg0): arg0;
                case Active(arg0): arg0;
                case Talisman(arg0): arg0;
                case BagItem(arg0): arg0;
                case __D_Passive: null;
                case Consumable(arg0): arg0;
                case PreciousLoot(arg0): arg0;
                case Meta(arg0): arg0;
                case Perk(arg0): arg0;
                case Skin(arg0): arg0;
                case Head(arg0): arg0;
                case Aspect(arg0): arg0;
                case BossRushStatueUnlock(arg0): arg0;
            }
            return Cdb.getWeapon(enumParam);
        } catch (get2:Dynamic) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind4 = this.kind;
                enumIndex = Type.enumIndex(kind4);
                enumParam = switch (kind4) {
                    case Weapon(arg0): arg0;
                    case Active(arg0): arg0;
                    case Talisman(arg0): arg0;
                    case BagItem(arg0): arg0;
                    case __D_Passive: null;
                    case Consumable(arg0): arg0;
                    case PreciousLoot(arg0): arg0;
                    case Meta(arg0): arg0;
                    case Perk(arg0): arg0;
                    case Skin(arg0): arg0;
                    case Head(arg0): arg0;
                    case Aspect(arg0): arg0;
                    case BossRushStatueUnlock(arg0): arg0;
                }
                get3 = dataItem2.byId.get(enumParam);
                this._itemData = get3;
            }
            var altItemKind: String = this._itemData.commonProps.item;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam96):
                    enumParam = enumParam96;
                case Active(enumParam97):
                    enumParam = enumParam97;
                case Talisman(enumParam98):
                    enumParam = enumParam98;
                case BagItem(enumParam99):
                    enumParam = enumParam99;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam100):
                    enumParam = enumParam100;
                case PreciousLoot(enumParam101):
                    enumParam = enumParam101;
                case Meta(enumParam102):
                    enumParam = enumParam102;
                case Perk(enumParam103):
                    enumParam = enumParam103;
                case Skin(enumParam104):
                    enumParam = enumParam104;
                case Head(enumParam105):
                    enumParam = enumParam105;
                case Aspect(enumParam106):
                    enumParam = enumParam106;
                case BossRushStatueUnlock(enumParam107):
                    enumParam = enumParam107;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6 || !this.hasTag("Shield")) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam108):
                    enumParam = enumParam108;
                case Active(enumParam109):
                    enumParam = enumParam109;
                case Talisman(enumParam110):
                    enumParam = enumParam110;
                case BagItem(enumParam111):
                    enumParam = enumParam111;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam112):
                    enumParam = enumParam112;
                case PreciousLoot(enumParam113):
                    enumParam = enumParam113;
                case Meta(enumParam114):
                    enumParam = enumParam114;
                case Perk(enumParam115):
                    enumParam = enumParam115;
                case Skin(enumParam116):
                    enumParam = enumParam116;
                case Head(enumParam117):
                    enumParam = enumParam117;
                case Aspect(enumParam118):
                    enumParam = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    enumParam = enumParam119;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        var props: Rows.ItemRowProps = this._itemData.props;
        var v: Null<Float>;
        if (props.prct == null) {
            v = 0.75;
        } else {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam120):
                        enumParam = enumParam120;
                    case Active(enumParam121):
                        enumParam = enumParam121;
                    case Talisman(enumParam122):
                        enumParam = enumParam122;
                    case BagItem(enumParam123):
                        enumParam = enumParam123;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam124):
                        enumParam = enumParam124;
                    case PreciousLoot(enumParam125):
                        enumParam = enumParam125;
                    case Meta(enumParam126):
                        enumParam = enumParam126;
                    case Perk(enumParam127):
                        enumParam = enumParam127;
                    case Skin(enumParam128):
                        enumParam = enumParam128;
                    case Head(enumParam129):
                        enumParam = enumParam129;
                    case Aspect(enumParam130):
                        enumParam = enumParam130;
                    case BossRushStatueUnlock(enumParam131):
                        enumParam = enumParam131;
                }
                this._itemData = dataItem3.byId.get(enumParam);
            }
            v = this._itemData.props.prct;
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
                                var i1: Int = 0;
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
                                while (i1 < bonus3) {
                                    i1++;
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
                                    var i1 = strikeIndex++;
                                    var cProps8: Rows.StrikeRowProps;
                                    cProps8 = c.props;
                                    d += power * Math.pow(cast(cProps8.pct, Float), i1) * critMul;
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
        var pow_: Float;
        if (cPower == null) {
            pow_ = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(cPower);
            switch (typeof) {
                case TInt, TFloat:
                    pow_ = cast(cPower, Float);
                case TBool:
                    pow_ = (cast(cPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            pow_ = 0.0;
                        } else {
                            var cPower2: String = (cPower == null ? null : Std.string(cPower));
                            pow_ = cast(Std.parseInt("0x" + cPower2.substr(1, 999)), Int);
                        }
                    } else {
                        var cPower3: Array<Float>;
                        cPower3 = cPower;
                        if (cPower3.length == 1) {
                            pow_ = cPower3[0];
                        } else {
                            pow_ = (cPower3[0] + cPower3[1]) * 0.5;
                        }
                    }
                default:
                    pow_ = 0.0;
            }
        }
        if (c.canCrit && cast(withCrit, Bool)) {
            pow_ *= 2.0 * cast(c.critMul != null ? c.critMul : cast 1, Float) * (this.hasAffix("HeavyCrit") ? 1.0 + cast((cast Data.affix.byId.get("HeavyCrit") : Rows.AffixRow).props.prct, Float) : 1.0) * (this.hasAffix("SuperCrit") ? 1.0 + cast((cast Data.affix.byId.get("SuperCrit") : Rows.AffixRow).props.prct, Float) : 1.0);
        }
        return pow_ * (1.0 + this.getDamageBonus());
    }

    public function activeHasDamage(): Bool {
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    enumParam = enumParam59;
                case Active(enumParam60):
                    enumParam = enumParam60;
                case Talisman(enumParam61):
                    enumParam = enumParam61;
                case BagItem(enumParam62):
                    enumParam = enumParam62;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam63):
                    enumParam = enumParam63;
                case PreciousLoot(enumParam64):
                    enumParam = enumParam64;
                case Meta(enumParam65):
                    enumParam = enumParam65;
                case Perk(enumParam66):
                    enumParam = enumParam66;
                case Skin(enumParam67):
                    enumParam = enumParam67;
                case Head(enumParam68):
                    enumParam = enumParam68;
                case Aspect(enumParam69):
                    enumParam = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    enumParam = enumParam70;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) {
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    enumParam = enumParam71;
                case Active(enumParam72):
                    enumParam = enumParam72;
                case Talisman(enumParam73):
                    enumParam = enumParam73;
                case BagItem(enumParam74):
                    enumParam = enumParam74;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam75):
                    enumParam = enumParam75;
                case PreciousLoot(enumParam76):
                    enumParam = enumParam76;
                case Meta(enumParam77):
                    enumParam = enumParam77;
                case Perk(enumParam78):
                    enumParam = enumParam78;
                case Skin(enumParam79):
                    enumParam = enumParam79;
                case Head(enumParam80):
                    enumParam = enumParam80;
                case Aspect(enumParam81):
                    enumParam = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    enumParam = enumParam82;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        return this._itemData.props.power != null;
        }
        return false;
    }

    public function getBaseActiveDamage(): Float {
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam377):
                    enumParam = enumParam377;
                case Active(enumParam378):
                    enumParam = enumParam378;
                case Talisman(enumParam379):
                    enumParam = enumParam379;
                case BagItem(enumParam380):
                    enumParam = enumParam380;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam381):
                    enumParam = enumParam381;
                case PreciousLoot(enumParam382):
                    enumParam = enumParam382;
                case Meta(enumParam383):
                    enumParam = enumParam383;
                case Perk(enumParam384):
                    enumParam = enumParam384;
                case Skin(enumParam385):
                    enumParam = enumParam385;
                case Head(enumParam386):
                    enumParam = enumParam386;
                case Aspect(enumParam387):
                    enumParam = enumParam387;
                case BossRushStatueUnlock(enumParam388):
                    enumParam = enumParam388;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = this._itemData;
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
                var commonPropsScaledValueCap8: Float;
                if (scale < 0.0) {
                    commonPropsScaledValueCap8 = 0.0;
                } else {
                    if (commonPropsScaledValueCap2 < scale) {
                        commonPropsScaledValueCap8 = commonPropsScaledValueCap2;
                    } else {
                        commonPropsScaledValueCap8 = scale;
                    }
                }
                scale = commonPropsScaledValueCap8;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    enumParam = enumParam59;
                case Active(enumParam60):
                    enumParam = enumParam60;
                case Talisman(enumParam61):
                    enumParam = enumParam61;
                case BagItem(enumParam62):
                    enumParam = enumParam62;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam63):
                    enumParam = enumParam63;
                case PreciousLoot(enumParam64):
                    enumParam = enumParam64;
                case Meta(enumParam65):
                    enumParam = enumParam65;
                case Perk(enumParam66):
                    enumParam = enumParam66;
                case Skin(enumParam67):
                    enumParam = enumParam67;
                case Head(enumParam68):
                    enumParam = enumParam68;
                case Aspect(enumParam69):
                    enumParam = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    enumParam = enumParam70;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        if (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) {
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    enumParam = enumParam71;
                case Active(enumParam72):
                    enumParam = enumParam72;
                case Talisman(enumParam73):
                    enumParam = enumParam73;
                case BagItem(enumParam74):
                    enumParam = enumParam74;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam75):
                    enumParam = enumParam75;
                case PreciousLoot(enumParam76):
                    enumParam = enumParam76;
                case Meta(enumParam77):
                    enumParam = enumParam77;
                case Perk(enumParam78):
                    enumParam = enumParam78;
                case Skin(enumParam79):
                    enumParam = enumParam79;
                case Head(enumParam80):
                    enumParam = enumParam80;
                case Aspect(enumParam81):
                    enumParam = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    enumParam = enumParam82;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        return this._itemData.props.dps != null;
        }
        return false;
    }

    public function getBaseActiveDPS(): Float {
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam95):
                    enumParam = enumParam95;
                case Active(enumParam96):
                    enumParam = enumParam96;
                case Talisman(enumParam97):
                    enumParam = enumParam97;
                case BagItem(enumParam98):
                    enumParam = enumParam98;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam99):
                    enumParam = enumParam99;
                case PreciousLoot(enumParam100):
                    enumParam = enumParam100;
                case Meta(enumParam101):
                    enumParam = enumParam101;
                case Perk(enumParam102):
                    enumParam = enumParam102;
                case Skin(enumParam103):
                    enumParam = enumParam103;
                case Head(enumParam104):
                    enumParam = enumParam104;
                case Aspect(enumParam105):
                    enumParam = enumParam105;
                case BossRushStatueUnlock(enumParam106):
                    enumParam = enumParam106;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        if (this._itemData.props.dps == null) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam107):
                    enumParam = enumParam107;
                case Active(enumParam108):
                    enumParam = enumParam108;
                case Talisman(enumParam109):
                    enumParam = enumParam109;
                case BagItem(enumParam110):
                    enumParam = enumParam110;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam111):
                    enumParam = enumParam111;
                case PreciousLoot(enumParam112):
                    enumParam = enumParam112;
                case Meta(enumParam113):
                    enumParam = enumParam113;
                case Perk(enumParam114):
                    enumParam = enumParam114;
                case Skin(enumParam115):
                    enumParam = enumParam115;
                case Head(enumParam116):
                    enumParam = enumParam116;
                case Aspect(enumParam117):
                    enumParam = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    enumParam = enumParam118;
            }
            this._itemData = dataItem2.byId.get(enumParam);
        }
        var propsDps: Dynamic = this._itemData.props.dps;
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
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam112):
                    enumParam = enumParam112;
                case Active(enumParam113):
                    enumParam = enumParam113;
                case Talisman(enumParam114):
                    enumParam = enumParam114;
                case BagItem(enumParam115):
                    enumParam = enumParam115;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam116):
                    enumParam = enumParam116;
                case PreciousLoot(enumParam117):
                    enumParam = enumParam117;
                case Meta(enumParam118):
                    enumParam = enumParam118;
                case Perk(enumParam119):
                    enumParam = enumParam119;
                case Skin(enumParam120):
                    enumParam = enumParam120;
                case Head(enumParam121):
                    enumParam = enumParam121;
                case Aspect(enumParam122):
                    enumParam = enumParam122;
                case BossRushStatueUnlock(enumParam123):
                    enumParam = enumParam123;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = this._itemData;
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
        var enumParam: String;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam137):
                    enumParam = enumParam137;
                case Active(enumParam138):
                    enumParam = enumParam138;
                case Talisman(enumParam139):
                    enumParam = enumParam139;
                case BagItem(enumParam140):
                    enumParam = enumParam140;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam141):
                    enumParam = enumParam141;
                case PreciousLoot(enumParam142):
                    enumParam = enumParam142;
                case Meta(enumParam143):
                    enumParam = enumParam143;
                case Perk(enumParam144):
                    enumParam = enumParam144;
                case Skin(enumParam145):
                    enumParam = enumParam145;
                case Head(enumParam146):
                    enumParam = enumParam146;
                case Aspect(enumParam147):
                    enumParam = enumParam147;
                case BossRushStatueUnlock(enumParam148):
                    enumParam = enumParam148;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = this._itemData;
        var flag: Bool;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (this._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam149):
                        enumParam = enumParam149;
                    case Active(enumParam150):
                        enumParam = enumParam150;
                    case Talisman(enumParam151):
                        enumParam = enumParam151;
                    case BagItem(enumParam152):
                        enumParam = enumParam152;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam153):
                        enumParam = enumParam153;
                    case PreciousLoot(enumParam154):
                        enumParam = enumParam154;
                    case Meta(enumParam155):
                        enumParam = enumParam155;
                    case Perk(enumParam156):
                        enumParam = enumParam156;
                    case Skin(enumParam157):
                        enumParam = enumParam157;
                    case Head(enumParam158):
                        enumParam = enumParam158;
                    case Aspect(enumParam159):
                        enumParam = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        enumParam = enumParam160;
                }
                this._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = this._itemData;
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (this._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam161):
                        enumParam = enumParam161;
                    case Active(enumParam162):
                        enumParam = enumParam162;
                    case Talisman(enumParam163):
                        enumParam = enumParam163;
                    case BagItem(enumParam164):
                        enumParam = enumParam164;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam165):
                        enumParam = enumParam165;
                    case PreciousLoot(enumParam166):
                        enumParam = enumParam166;
                    case Meta(enumParam167):
                        enumParam = enumParam167;
                    case Perk(enumParam168):
                        enumParam = enumParam168;
                    case Skin(enumParam169):
                        enumParam = enumParam169;
                    case Head(enumParam170):
                        enumParam = enumParam170;
                    case Aspect(enumParam171):
                        enumParam = enumParam171;
                    case BossRushStatueUnlock(enumParam172):
                        enumParam = enumParam172;
                }
                this._itemData = dataItem3.byId.get(enumParam);
            }
            flag2 = this._itemData.group == 7;
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (!flag2) {
            if (this._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam173):
                        enumParam = enumParam173;
                    case Active(enumParam174):
                        enumParam = enumParam174;
                    case Talisman(enumParam175):
                        enumParam = enumParam175;
                    case BagItem(enumParam176):
                        enumParam = enumParam176;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam177):
                        enumParam = enumParam177;
                    case PreciousLoot(enumParam178):
                        enumParam = enumParam178;
                    case Meta(enumParam179):
                        enumParam = enumParam179;
                    case Perk(enumParam180):
                        enumParam = enumParam180;
                    case Skin(enumParam181):
                        enumParam = enumParam181;
                    case Head(enumParam182):
                        enumParam = enumParam182;
                    case Aspect(enumParam183):
                        enumParam = enumParam183;
                    case BossRushStatueUnlock(enumParam184):
                        enumParam = enumParam184;
                }
                this._itemData = dataItem4.byId.get(enumParam);
            }
            flag3 = this._itemData.group == 12;
        } else {
            flag3 = true;
        }
        if (!flag3) {
            if (this._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = this.kind;
                switch (kind6) {
                    case Weapon(enumParam185):
                        enumParam = enumParam185;
                    case Active(enumParam186):
                        enumParam = enumParam186;
                    case Talisman(enumParam187):
                        enumParam = enumParam187;
                    case BagItem(enumParam188):
                        enumParam = enumParam188;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam189):
                        enumParam = enumParam189;
                    case PreciousLoot(enumParam190):
                        enumParam = enumParam190;
                    case Meta(enumParam191):
                        enumParam = enumParam191;
                    case Perk(enumParam192):
                        enumParam = enumParam192;
                    case Skin(enumParam193):
                        enumParam = enumParam193;
                    case Head(enumParam194):
                        enumParam = enumParam194;
                    case Aspect(enumParam195):
                        enumParam = enumParam195;
                    case BossRushStatueUnlock(enumParam196):
                        enumParam = enumParam196;
                }
                this._itemData = dataItem5.byId.get(enumParam);
            }
        } else {
            return true;
        }
        return this._itemData.group == 15;
    }

    public function countSynergy(synergy: String, trigger: Bool): Int {
        var c: Int = 0;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = this.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam58):
                    enumParam = enumParam58;
                case Active(enumParam59):
                    enumParam = enumParam59;
                case Talisman(enumParam60):
                    enumParam = enumParam60;
                case BagItem(enumParam61):
                    enumParam = enumParam61;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam62):
                    enumParam = enumParam62;
                case PreciousLoot(enumParam63):
                    enumParam = enumParam63;
                case Meta(enumParam64):
                    enumParam = enumParam64;
                case Perk(enumParam65):
                    enumParam = enumParam65;
                case Skin(enumParam66):
                    enumParam = enumParam66;
                case Head(enumParam67):
                    enumParam = enumParam67;
                case Aspect(enumParam68):
                    enumParam = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    enumParam = enumParam69;
            }
            this._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = this._itemData;
        if (inf == null) {
            return c;
        }
        var sTag: { var tag: String; var trigger: Bool; };
        for (sTag_it in (cast inf.synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
            sTag = sTag_it;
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
