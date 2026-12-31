// This file has been completely decompiled.
package tool;

import steam.Api;

class ItemMetaManager implements hxbit.Serializable {
    @:s public var _user: User;
    @:s public var itemProgress: Array<tool.ItemMetaManager.ItemProgress>;
    @:s public var permanentItems: Array<String>;
    @:s public var forgeInvestedCells: haxe.ds.IntMap<Int>;

    public function new(user: User) {
        this._user = user;
        this.itemProgress = new Array();
        this.permanentItems = new Array();
        this.forgeInvestedCells = new haxe.ds.IntMap<Int>();
    }

    public function onReload(): Void {
        if (this.forgeInvestedCells == null) {
            this.forgeInvestedCells = new haxe.ds.IntMap<Int>();
        }
        for (i in this.itemProgress.copy()) {
            if ((cast Data.item.byId.get(i.itemId) : Rows.ItemRow2) == null) {
                this.itemProgress.remove(i);
            } else {
                var iInvestedCells: Int = i.investedCells;
                var cellCost: Int = (i.unlocked ? -1 : (cast Data.item.byId.get(i.itemId) : Rows.ItemRow2).cellCost);
                if (cellCost < iInvestedCells) {
                    var cellCost2: Int = (i.unlocked ? -1 : (cast Data.item.byId.get(i.itemId) : Rows.ItemRow2).cellCost);
                    i.investedCells = cellCost2 - 1;
                }
            }
        }
    }

    public function importOldUser(user: User): Void {
        var p: tool.ItemMetaManager.ItemProgress;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId: haxe.ds.StringMap<Dynamic>;
        var it: Rows.ItemRow2;
        var eUpgradeLevel: Null<Int>;
        var eUpgradeLevel2: Int;
        if (user.meta != null) {
            for (m in user.meta) {
                this.revealItem(m.itemId, false);
                p = this.getItemProgress(m.itemId);
                p.investedCells = m.investedCells;
                p.isNew = m.isNew;
                p.unlocked = m.unlocked;
            }
        }
        if (user.metaItems != null) {
            for (k in user.metaItems) {
                dataItem = Data.item;
                byId = dataItem.byId;
                it = byId.get(k);
                if (it == null || it.group != 9) {
                    continue;
                }
                this.addPermanentItem(k);
            }
        }
        var total: Int = 80;
        var n0: Int = 0;
        var n1: Int = 0;
        var n2: Int = 0;
        var n3: Int = 0;
        if (user.meta != null) {
            for (e in user.meta) {
                if (e.upgradeLevel == null) {
                    continue;
                }
                eUpgradeLevel = e.upgradeLevel;
                if (eUpgradeLevel != null) {
                    eUpgradeLevel2 = cast(eUpgradeLevel, Int);
                    switch (eUpgradeLevel2) {
                        case 0:
                            n0++;
                        case 1:
                            n1++;
                        case 2:
                            n2++;
                            n1++;
                        case 3:
                            n3++;
                            n2++;
                            n1++;
                    }
                }
            }
        }
        this.forgeInvestedCells = new haxe.ds.IntMap<Int>();
        var forgeInvestedCells2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.forgeInvestedCells;
        var value: Float = n1 / total;
        (cast forgeInvestedCells2 : haxe.ds.IntMap<Dynamic>).set(1, Std.int(this.f_getMaxCells(1) * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value))));
        var forgeInvestedCells3: haxe.Constraints.IMap<Dynamic, Dynamic> = this.forgeInvestedCells;
        var value2: Float = n2 / total;
        (cast forgeInvestedCells3 : haxe.ds.IntMap<Dynamic>).set(2, Std.int(this.f_getMaxCells(2) * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2))));
        var forgeInvestedCells4: haxe.Constraints.IMap<Dynamic, Dynamic> = this.forgeInvestedCells;
        var value3: Float = n3 / total;
        (cast forgeInvestedCells4 : haxe.ds.IntMap<Dynamic>).set(3, Std.int(this.f_getMaxCells(3) * (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3))));
    }

    public function revealAllBaseItems(): Void {
        var rtIterator45Rows = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var rtIterator45Index: Int = 0;
        while (rtIterator45Index < rtIterator45Rows.length) {
            var i = rtIterator45Rows[rtIterator45Index++];
            var ii: tool.InventItem;
            ii = tool.InventItem.fromItem(i.id, null);
            var enumParam: String;
            if (ii._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iiKind: tool.InventItemKind;
                iiKind = ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam226):
                        enumParam = enumParam226;
                    case Active(enumParam227):
                        enumParam = enumParam227;
                    case Talisman(enumParam228):
                        enumParam = enumParam228;
                    case BagItem(enumParam229):
                        enumParam = enumParam229;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam230):
                        enumParam = enumParam230;
                    case PreciousLoot(enumParam231):
                        enumParam = enumParam231;
                    case Meta(enumParam232):
                        enumParam = enumParam232;
                    case Perk(enumParam233):
                        enumParam = enumParam233;
                    case Skin(enumParam234):
                        enumParam = enumParam234;
                    case Head(enumParam235):
                        enumParam = enumParam235;
                    case Aspect(enumParam236):
                        enumParam = enumParam236;
                    case BossRushStatueUnlock(enumParam237):
                        enumParam = enumParam237;
                }
                ii._itemData = dataItem.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2;
            itemData = ii._itemData;
            var group: Int;
            group = ii._itemData.group;
            var flag: Bool;
            if (group != 9) {
                if (ii._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var iiKind2: tool.InventItemKind;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam238):
                            enumParam = enumParam238;
                        case Active(enumParam239):
                            enumParam = enumParam239;
                        case Talisman(enumParam240):
                            enumParam = enumParam240;
                        case BagItem(enumParam241):
                            enumParam = enumParam241;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam242):
                            enumParam = enumParam242;
                        case PreciousLoot(enumParam243):
                            enumParam = enumParam243;
                        case Meta(enumParam244):
                            enumParam = enumParam244;
                        case Perk(enumParam245):
                            enumParam = enumParam245;
                        case Skin(enumParam246):
                            enumParam = enumParam246;
                        case Head(enumParam247):
                            enumParam = enumParam247;
                        case Aspect(enumParam248):
                            enumParam = enumParam248;
                        case BossRushStatueUnlock(enumParam249):
                            enumParam = enumParam249;
                    }
                    ii._itemData = dataItem2.byId.get(enumParam);
                }
                var itemData2: Rows.ItemRow2;
                itemData2 = ii._itemData;
                flag = !(itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                if (ii._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var iiKind3: tool.InventItemKind;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam250):
                            enumParam = enumParam250;
                        case Active(enumParam251):
                            enumParam = enumParam251;
                        case Talisman(enumParam252):
                            enumParam = enumParam252;
                        case BagItem(enumParam253):
                            enumParam = enumParam253;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam254):
                            enumParam = enumParam254;
                        case PreciousLoot(enumParam255):
                            enumParam = enumParam255;
                        case Meta(enumParam256):
                            enumParam = enumParam256;
                        case Perk(enumParam257):
                            enumParam = enumParam257;
                        case Skin(enumParam258):
                            enumParam = enumParam258;
                        case Head(enumParam259):
                            enumParam = enumParam259;
                        case Aspect(enumParam260):
                            enumParam = enumParam260;
                        case BossRushStatueUnlock(enumParam261):
                            enumParam = enumParam261;
                    }
                    ii._itemData = dataItem3.byId.get(enumParam);
                }
                var itemData3: Rows.ItemRow2;
                itemData3 = ii._itemData;
                flag2 = !(itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3);
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                if (ii._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var iiKind4: tool.InventItemKind;
                    iiKind4 = ii.kind;
                    switch (iiKind4) {
                        case Weapon(enumParam262):
                            enumParam = enumParam262;
                        case Active(enumParam263):
                            enumParam = enumParam263;
                        case Talisman(enumParam264):
                            enumParam = enumParam264;
                        case BagItem(enumParam265):
                            enumParam = enumParam265;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam266):
                            enumParam = enumParam266;
                        case PreciousLoot(enumParam267):
                            enumParam = enumParam267;
                        case Meta(enumParam268):
                            enumParam = enumParam268;
                        case Perk(enumParam269):
                            enumParam = enumParam269;
                        case Skin(enumParam270):
                            enumParam = enumParam270;
                        case Head(enumParam271):
                            enumParam = enumParam271;
                        case Aspect(enumParam272):
                            enumParam = enumParam272;
                        case BossRushStatueUnlock(enumParam273):
                            enumParam = enumParam273;
                    }
                    ii._itemData = dataItem4.byId.get(enumParam);
                }
                flag3 = ii._itemData.group != 12;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                if (ii._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var iiKind5: tool.InventItemKind;
                    iiKind5 = ii.kind;
                    switch (iiKind5) {
                        case Weapon(enumParam274):
                            enumParam = enumParam274;
                        case Active(enumParam275):
                            enumParam = enumParam275;
                        case Talisman(enumParam276):
                            enumParam = enumParam276;
                        case BagItem(enumParam277):
                            enumParam = enumParam277;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam278):
                            enumParam = enumParam278;
                        case PreciousLoot(enumParam279):
                            enumParam = enumParam279;
                        case Meta(enumParam280):
                            enumParam = enumParam280;
                        case Perk(enumParam281):
                            enumParam = enumParam281;
                        case Skin(enumParam282):
                            enumParam = enumParam282;
                        case Head(enumParam283):
                            enumParam = enumParam283;
                        case Aspect(enumParam284):
                            enumParam = enumParam284;
                        case BossRushStatueUnlock(enumParam285):
                            enumParam = enumParam285;
                    }
                    ii._itemData = dataItem5.byId.get(enumParam);
                }
                flag4 = ii._itemData.group != 13;
            } else {
                flag4 = false;
            }
            if (flag4 || ii.hasTag("NotRealItem") || this.hasRevealedItem(i.id)) {
                continue;
            }
            var flag5: Bool;
            if (!i.droppable) {
                if (ii._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var iiKind6: tool.InventItemKind;
                    iiKind6 = ii.kind;
                    switch (iiKind6) {
                        case Weapon(enumParam286):
                            enumParam = enumParam286;
                        case Active(enumParam287):
                            enumParam = enumParam287;
                        case Talisman(enumParam288):
                            enumParam = enumParam288;
                        case BagItem(enumParam289):
                            enumParam = enumParam289;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam290):
                            enumParam = enumParam290;
                        case PreciousLoot(enumParam291):
                            enumParam = enumParam291;
                        case Meta(enumParam292):
                            enumParam = enumParam292;
                        case Perk(enumParam293):
                            enumParam = enumParam293;
                        case Skin(enumParam294):
                            enumParam = enumParam294;
                        case Head(enumParam295):
                            enumParam = enumParam295;
                        case Aspect(enumParam296):
                            enumParam = enumParam296;
                        case BossRushStatueUnlock(enumParam297):
                            enumParam = enumParam297;
                    }
                    ii._itemData = dataItem6.byId.get(enumParam);
                }
                flag5 = ii._itemData.group == 12;
            } else {
                flag5 = true;
            }
            var flag6: Bool;
            if (!flag5) {
                if (ii._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var iiKind7: tool.InventItemKind;
                    iiKind7 = ii.kind;
                    switch (iiKind7) {
                        case Weapon(enumParam298):
                            enumParam = enumParam298;
                        case Active(enumParam299):
                            enumParam = enumParam299;
                        case Talisman(enumParam300):
                            enumParam = enumParam300;
                        case BagItem(enumParam301):
                            enumParam = enumParam301;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam302):
                            enumParam = enumParam302;
                        case PreciousLoot(enumParam303):
                            enumParam = enumParam303;
                        case Meta(enumParam304):
                            enumParam = enumParam304;
                        case Perk(enumParam305):
                            enumParam = enumParam305;
                        case Skin(enumParam306):
                            enumParam = enumParam306;
                        case Head(enumParam307):
                            enumParam = enumParam307;
                        case Aspect(enumParam308):
                            enumParam = enumParam308;
                        case BossRushStatueUnlock(enumParam309):
                            enumParam = enumParam309;
                    }
                    ii._itemData = dataItem7.byId.get(enumParam);
                }
                flag6 = ii._itemData.group == 13;
            } else {
                flag6 = true;
            }
            if (flag6 && Cdb.itemHasTag((cast i), "AutoUnlocked") && !Cdb.itemHasTag((cast i), "NeedManualUnlock")) {
                this.revealItem(i.id, false);
                var mp: tool.ItemMetaManager.ItemProgress;
                mp = this.getItemProgress(i.id);
                mp.unlocked = true;
            } else {
                if (i.cellCost > 0 && cast(i.commonProps.revealedAtStart, Bool)) {
                    this.revealItem(i.id, true);
                }
            }
        }
    }

    public function revealItem(k: String, showAsNew: Bool): Bool {
        if (this.hasRevealedItemOrInCollector(k)) {
            return false;
        }
        var e: tool.ItemMetaManager.ItemProgress = new tool.ItemMetaManager.ItemProgress(k);
        e.isNew = showAsNew;
        this.itemProgress.push(e);
        return true;
    }

    public function getItemProgress(k: String): tool.ItemMetaManager.ItemProgress {
        for (e in this.itemProgress) {
            if (e.itemId == k) {
                return e;
            }
        }
        throw "Item " + k + " was not revealed first";
    }

    public function hasUnlockedItem(k: String): Bool {
        if (k == null) {
            return false;
        }
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        if (inf == null) {
            return false;
        }
        var flag: Bool;
        if (inf.dlc != null) {
            var infDlc: String = inf.dlc;
            var installMaskCacheDirty: Bool;
            if (infDlc != null) {
                var enumFromCdbId: tool.DLCId;
                enumFromCdbId = tool.DLC.getEnumFromCdbId(infDlc);
                installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                if (installMaskCacheDirty) {
                    var installMask: Int;
                    installMask = 0;
                    var n: Int;
                    n = 1;
                    for (allEnum in Type.allEnums(tool.DLCId)) {
                        if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                            installMask = installMask | n;
                        }
                        n = n << 1;
                    }
                    tool.DLC.installMask = installMask;
                    installMaskCacheDirty = false;
                    tool.DLC.installMaskCacheDirty = false;
                }
                switch (enumFromCdbId) {
                    case RiseOfTheGiant:
                        installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                    case BadSeed:
                        installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                    case FatalFalls:
                        installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                    case TheQueenAndTheSea:
                        installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                    case Purple:
                        installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                }
            } else {
                installMaskCacheDirty = true;
            }
            flag = !installMaskCacheDirty;
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        if (Cdb.itemHasTag((cast inf), "NotRealItem")) {
            return false;
        }
        if (inf.cellCost <= 0 && !Cdb.itemHasTag((cast inf), "NeedManualUnlock")) {
            return true;
        }
        var list: Array<{ var tag: String; }>;
        list = ([] : Array<{ var tag: String; }>);
        var infTags: Array<{ var tag: String; }>;
        infTags = cast inf.tags;
        for (infTag in infTags) {
            if (infTag.tag == "DualWeaponOffhand") {
                list.push(infTag);
            }
        }
        if (list.length > 0) {
            return this.hasUnlockedItem(inf.commonProps.item);
        }
        var itemProgress: Array<tool.ItemMetaManager.ItemProgress>;
        itemProgress = cast this.itemProgress;
        for (e in itemProgress) {
            if (e.itemId == k) {
                return e.unlocked;
            }
        }
        return false;
    }

    public function unlockItem(k: String): Bool {
        if (this.hasUnlockedItem(k)) {
            return false;
        }
        if (this.hasRevealedItem(k)) {
            this.getItemProgress(k).unlocked = true;
        } else {
            var e: tool.ItemMetaManager.ItemProgress = new tool.ItemMetaManager.ItemProgress(k);
            e.unlocked = true;
            this.itemProgress.push(e);
        }
        this._user.userSignals.itemUnlocked.dispatch(k);
        return true;
    }

    public function relockItem(k: String): Void {
        if (!this.hasUnlockedItem(k)) {
            return;
        }
        if (this.hasRevealedItem(k)) {
            this.getItemProgress(k).unlocked = false;
        }
    }

    public function unrevealItem(k: String): Void {
        this.relockItem(k);
        var progress: tool.ItemMetaManager.ItemProgress = null;
        for (e in this.itemProgress) {
            if (e.itemId == k) {
                progress = e;
                break;
            }
        }
        if (progress != null) {
            this.itemProgress.remove(progress);
        }
    }

    public function getAllLockedItems(): Array<String> {
        var all: Array<String> = ([] : Array<String>);
        var itemsAll = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var idx: Int = 0;
        while (idx < itemsAll.length) {
            var i = itemsAll[idx++];
            if (!this.hasUnlockedItem(i.id) && i.group != 9) {
                all.push(i.id);
            }
        }
        return all;
    }

    public function getAllUnlockedWeapons(): Array<String> {
        var all: Array<String> = ([] : Array<String>);
        for (i in this.itemProgress) {
            var flag: Bool;
            if (this.hasUnlockedItem(i.itemId)) {
                var fromItem: tool.InventItem;
                fromItem = tool.InventItem.fromItem(i.itemId, null);
                if (fromItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = fromItem.kind;
                    var enumParam: String;
                    switch (kind) {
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
                    fromItem._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2;
                var itemData = fromItem._itemData;
                flag = itemData.group == 4 || itemData.group == 5 || itemData.group == 6;
            } else {
                flag = false;
            }
            if (flag) {
                all.push(i.itemId);
            }
        }
        return all;
    }

    public function getAllUnlockedSkills(): Array<String> {
        var all: Array<String> = ([] : Array<String>);
        for (i in this.itemProgress) {
            var flag: Bool;
            if (this.hasUnlockedItem(i.itemId)) {
                var fromItem: tool.InventItem;
                fromItem = tool.InventItem.fromItem(i.itemId, null);
                if (fromItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = fromItem.kind;
                    var enumParam: String;
                    switch (kind) {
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
                    fromItem._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2;
                var itemData = fromItem._itemData;
                flag = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                flag = false;
            }
            if (flag) {
                all.push(i.itemId);
            }
        }
        return all;
    }

    public function getAllUnlockedPerks(): Array<String> {
        var all: Array<String> = ([] : Array<String>);
        for (i in this.itemProgress) {
            var flag: Bool;
            if (this.hasUnlockedItem(i.itemId)) {
                var fromItem: tool.InventItem;
                fromItem = tool.InventItem.fromItem(i.itemId, null);
                if (fromItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = fromItem.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam45):
                            enumParam = enumParam45;
                        case Active(enumParam46):
                            enumParam = enumParam46;
                        case Talisman(enumParam47):
                            enumParam = enumParam47;
                        case BagItem(enumParam48):
                            enumParam = enumParam48;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam49):
                            enumParam = enumParam49;
                        case PreciousLoot(enumParam50):
                            enumParam = enumParam50;
                        case Meta(enumParam51):
                            enumParam = enumParam51;
                        case Perk(enumParam52):
                            enumParam = enumParam52;
                        case Skin(enumParam53):
                            enumParam = enumParam53;
                        case Head(enumParam54):
                            enumParam = enumParam54;
                        case Aspect(enumParam55):
                            enumParam = enumParam55;
                        case BossRushStatueUnlock(enumParam56):
                            enumParam = enumParam56;
                    }
                    fromItem._itemData = dataItem.byId.get(enumParam);
                }
                flag = fromItem._itemData.group == 12;
            } else {
                flag = false;
            }
            if (flag) {
                all.push(i.itemId);
            }
        }
        return all;
    }

    public function getAllMetaUnlocked(): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        for (i in this.itemProgress) {
            if (this.hasUnlockedItem(i.itemId) && (cast Data.item.byId.get(i.itemId) : Rows.ItemRow2).group == 9) {
                out.push(i.itemId);
            }
        }
        return out;
    }

    public function hasRevealedItem(k: String): Bool {
        if (k == null) {
            return false;
        }
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        var flag: Bool;
        if (inf != null) {
            if (inf.dlc != null) {
                var infDlc: String;
                infDlc = inf.dlc;
                var installMaskCacheDirty: Bool;
                if (infDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(infDlc);
                    installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                    if (installMaskCacheDirty) {
                        var installMask: Int;
                        installMask = 0;
                        var n: Int;
                        n = 1;
                        for (allEnum in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                installMask = installMask | n;
                            }
                            n = n << 1;
                        }
                        tool.DLC.installMask = installMask;
                        installMaskCacheDirty = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    installMaskCacheDirty = true;
                }
                flag = !installMaskCacheDirty;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        for (e in this.itemProgress) {
            if (e.itemId == k) {
                return true;
            }
        }
        return false;
    }

    public function hasRevealedItemOrInCollector(k: String): Bool {
        if (this.hasRevealedItem(k)) {
            return true;
        }
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        var flag: Bool;
        if (inf != null) {
            if (inf.dlc != null) {
                var infDlc: String;
                infDlc = inf.dlc;
                var installMaskCacheDirty: Bool;
                if (infDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(infDlc);
                    installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                    if (installMaskCacheDirty) {
                        var installMask: Int;
                        installMask = 0;
                        var n: Int;
                        n = 1;
                        for (allEnum in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                installMask = installMask | n;
                            }
                            n = n << 1;
                        }
                        tool.DLC.installMask = installMask;
                        installMaskCacheDirty = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    installMaskCacheDirty = true;
                }
                flag = !installMaskCacheDirty;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            for (e in this.itemProgress) {
                if (e.itemId == k) {
                    return true;
                }
            }
        }
        return false;
    }

    public function countUnlockedItems(): Int {
        var n: Int = 0;
        for (e in this.itemProgress) {
            if (e.unlocked && (cast Data.item.byId.get(e.itemId) : Rows.ItemRow2).cellCost > 0) {
                n++;
            }
        }
        return n;
    }

    public function getAllMetaKeys(): Array<String> {
        var out: Array<String> = [];
        for (i in this.permanentItems) {
            if (Cdb.itemHasTag(Data.item.byId.get(i), Cdb.META_KEY)) {
                out.push(i);
            }
        }
        return out;
    }

    public function hasPermanentItem(k: String): Bool {
        for (i in this.permanentItems) {
            if (i == k) {
                return true;
            }
        }
        return false;
    }

    public function addPermanentItem(k: String): Bool {
        if (this.hasPermanentItem(k)) {
            return false;
        }
        var group: Int = (cast Data.item.byId.get(k) : Rows.ItemRow2).group;
        if (group != 9) {
            throw "Not a permanent item!";
        }
        this.permanentItems.push(k);
        return true;
    }

    public function hasItemToUnlock(): Bool {
        for (e in this.itemProgress) {
            if (!e.unlocked && this.canInvestOnItem(e.itemId)) {
                return true;
            }
        }
        return false;
    }

    public function getDeathMoneyRetrieval(forcedMetaMoneyCount: Int = -1): Int {
        var v: Int = forcedMetaMoneyCount >= 0 ? forcedMetaMoneyCount : this.getMetaMoneyCount();
        if (v == 5) {
            return cast((cast Data.item.byId.get("Money5") : Rows.ItemRow2).props.power, Int);
        }
        if (v == 4) {
            return cast((cast Data.item.byId.get("Money4") : Rows.ItemRow2).props.power, Int);
        }
        if (v == 3) {
            return cast((cast Data.item.byId.get("Money3") : Rows.ItemRow2).props.power, Int);
        }
        if (v == 2) {
            return cast((cast Data.item.byId.get("Money2") : Rows.ItemRow2).props.power, Int);
        }
        if (v == 1) {
            return cast((cast Data.item.byId.get("Money1") : Rows.ItemRow2).props.power, Int);
        }
        return 0;
    }

    public function getForgeMaxRefineCount(): Int {
        return (this.getForgeRefineProgress() == 1 ? 2 : 1);
    }

    public function getForgeRefineProgress(): Int {
        return (this.hasUnlockedItem("ForgeRefine1") ? 1 : 0);
    }

    public function getMetaMoneyCount(): Int {
        return (this.hasUnlockedItem("Money1") ? 1 : 0) + (this.hasUnlockedItem("Money2") ? 1 : 0) + (this.hasUnlockedItem("Money3") ? 1 : 0) + (this.hasUnlockedItem("Money4") ? 1 : 0) + (this.hasUnlockedItem("Money5") ? 1 : 0);
    }

    public function getHealingsCount(): Int {
        return Std.int(cast 0) + (this.hasUnlockedItem("Flask4") ? 4 : (this.hasUnlockedItem("Flask3") ? 3 : (this.hasUnlockedItem("Flask2") ? 2 : (this.hasUnlockedItem("Flask1") ? 1 : 0))));
    }

    public function getRecycleCount(): Int {
        return (this.hasUnlockedItem("Recycling1") ? 1 : 0) + (this.hasUnlockedItem("Recycling2") ? 1 : 0);
    }

    public function canRecycle(): Bool {
        return this.getRecycleCount() > 0;
    }

    public function canInvestOnItem(k: String): Bool {
        var installMaskCacheDirty: Bool;
        var installMask: Int;
        var n: Int;
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        if (k != "Flask1" && !this.hasUnlockedItem("Flask1")) {
            return false;
        }
        var infDlc: String = inf.dlc;
        if (infDlc != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(infDlc);
            installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                installMask = 0;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
        } else {
            installMaskCacheDirty = true;
        }
        if (!installMaskCacheDirty) {
            return false;
        }
        if (inf.commonProps.reqUnlocks != null && this.countUnlockedItems() < cast(inf.commonProps.reqUnlocks, Int)) {
            return false;
        }
        if ((inf.commonProps : Data.Item_commonProps).reqItem != null && !this.hasUnlockedItem(inf.commonProps.reqItem)) {
            return false;
        }
        return true;
    }

    public function investOnItemProgress(k: String): Bool {
        var e: tool.ItemMetaManager.ItemProgress = this.getItemProgress(k);
        e.investedCells++;
        var eInvestedCells: Int = e.investedCells;
        var cellCost: Int;
        cellCost = (e.unlocked ? -1 : (cast Data.item.byId.get(e.itemId) : Rows.ItemRow2).cellCost);
        if (eInvestedCells >= cellCost) {
            e.investedCells = 0;
            if (!e.unlocked) {
                e.unlocked = true;
            }
            return true;
        }
        return false;
    }

    public function listSkinAvailable(): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var skinsAll = (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>);
        var idx: Int = 0;
        while (idx < skinsAll.length) {
            var skin = skinsAll[idx++];
            if (this.hasUnlockedItem(skin.item)) {
                out.push(skin.item);
            }
        }
        return out;
    }

    public function listHeadsAvailable(): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var headsAll = (cast (cast (Data.customHead.all)) : Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }>);
        var idx: Int = 0;
        while (idx < headsAll.length) {
            var head = headsAll[idx++];
            if (this.hasUnlockedItem(head.item)) {
                out.push(head.item);
            }
        }
        return out;
    }

    public function canUseSkinRoom(): Bool {
        return this.listSkinAvailable().length > 3;
    }

    public function cleanDuplicatedItemProgress(): Void {
        var uniqueItemProgress: Array<tool.ItemMetaManager.ItemProgress> = new Array();
        for (item in this.itemProgress) {
            var n: Int;
            n = -1;
            var n2: Int;
            n2 = -1;
            for (uniqueItemProgres in uniqueItemProgress) {
                n2++;
                if (uniqueItemProgres == item) {
                    n = n2;
                    break;
                }
            }
            if (n < 0) {
                uniqueItemProgress.push(item);
            }
        }
        var itemProgressLength: Int = this.itemProgress.length;
        if (itemProgressLength != uniqueItemProgress.length) {
            this.itemProgress = uniqueItemProgress.copy();
        }
    }

    public function f_getMaxUpgradeLevel(): Int {
        return 3;
    }

    public function f_getMaxCells(upLevel: Int): Float {
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("ForgeCellCosts"));
        var a: Array<Float> = (info == null ? null : info.value0);
        if (upLevel - 1 >= a.length) {
            return a[a.length - 1];
        }
        return a[upLevel - 1];
    }

    public function f_getMaxCellsOnCurrentBC(upLevel: Int): Int {
        return Std.int(this.f_getMaxCells(upLevel) * this.f_getMaxLootRatio(upLevel));
    }

    public function f_getInvestedCells(upLevel: Int): Float {
        var forgeInvestedCell: Float = (this.forgeInvestedCells.exists(upLevel) ? cast(this.forgeInvestedCells.get(upLevel), Int) : 0.0);
        var f_getMaxCells: Float = this.f_getMaxCells(upLevel);
        if (forgeInvestedCell < 0.0) {
            return 0.0;
        }
        return (f_getMaxCells < forgeInvestedCell ? f_getMaxCells : forgeInvestedCell);
    }

    public function f_getRawInvestedRatio(upLevel: Int): Float {
        var value: Float = this.f_getInvestedCells(upLevel) / this.f_getMaxCells(upLevel);
        if (value < 0.0) {
            return 0.0;
        }
        return (value > 1.0 ? 1.0 : value);
    }

    public function f_getUnlockedLootRatio(upLevel: Int): Float {
        return Std.int(this.f_getRawInvestedRatio(upLevel) / 0.05) * 0.05;
    }

    public function f_getIngameLootRatio(upLevel: Int): Float {
        return Std.int(this.f_getRawInvestedRatio(upLevel) / 0.05) * 0.05;
    }

    public function f_getMaxLootRatio(upLevel: Int): Float {
        if (this._user == null) {
            return 0.0;
        }
        return this._user.br_getForgeCappedRatio(upLevel);
    }

    public function f_isBarComplete(upLevel: Int): Bool {
        return this.f_getRawInvestedRatio(upLevel) >= 1.0;
    }

    public function f_canInvestOn(upLevel: Int): Bool {
        if (upLevel < 1 || this.f_getMaxUpgradeLevel() < upLevel) {
            return false;
        }
        if (upLevel > 1 && !this.f_isBarComplete(upLevel - 1)) {
            return false;
        }
        if (this.f_isBarComplete(upLevel) || this.f_getRawInvestedRatio(upLevel) >= this.f_getMaxLootRatio(upLevel)) {
            return false;
        }
        return true;
    }

    public function f_investOn(upLevel: Int): Bool {
        if (!this.f_canInvestOn(upLevel)) {
            return false;
        }
        if (!this.forgeInvestedCells.exists(upLevel)) {
            this.forgeInvestedCells.set(upLevel, 1);
        } else {
            this.forgeInvestedCells.set(upLevel, cast(this.forgeInvestedCells.get(upLevel), Int) + 1);
        }
        return true;
    }

    public function f_getMinBCRequiredCurrent(upLevel: Int, currentProgress: Float): Int {
        var all = (cast (cast (Data.difficulty.all)) : Array<{ var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; }>);
        var i:Int = 0;
        while (i < all.length) {
            var idx = i;
            i++;
            var d = all[idx];
            if (currentProgress < cast(d.forgeCaps[upLevel - 1], Float)) {
                return d.difficultyLevel;
            }
        }
        return 0;
    }
}

class ItemProgress implements hxbit.Serializable {
    @:s public var itemId: String;
    @:s public var investedCells: Int;
    @:s public var isNew: Bool;
    @:s public var unlocked: Bool;

    public function new(i: String) {
        this.itemId = i;
        this.investedCells = 0;
        this.unlocked = false;
        this.isNew = false;
    }

    public function hasTag(t: String): Bool {
        var tags = (cast Data.item.byId.get(this.itemId) : Rows.ItemRow2).tags;
        var i = 0;
        while (i < tags.length) {
            var it = tags[i++];
            if (it.tag == t) {
                return true;
            }
        }
        return false;
    }
}
