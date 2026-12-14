// This file has been completely decompiled.
package tool;

class Inventory implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Inventory);

    public var items: Array<tool.InventItem>;
    public var nbWeapons: Int;
    public var nbActives: Int;
    public var __uid: Int;

    public function new() {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
        this.nbActives = 99999;
        this.nbWeapons = 99999;
        this.items = ([] : Array<tool.InventItem>);
    }

    public function clone(): tool.Inventory {
        var it: tool.InventItem;
        var inv: tool.Inventory = new tool.Inventory();
        var pairedItemIds: Array<Int> = ([] : Array<Int>);
        var it: tool.InventItem = null;
        for (it_it in this.items) {
            it = it_it;
            if (it.get_pairedItem() != null) {
                pairedItemIds.push(it.permanentId);
            }
            inv.items.push(it.clone(true, null));
        }
        while (pairedItemIds.length > 0) {
            var id: Int = pairedItemIds[0];
            it = this.getByPermanentId(id);
            var pairedId: Int = it.get_pairedItem().permanentId;
            var clonedIt: tool.InventItem = inv.getByPermanentId(id);
            var clonedPairedIt: tool.InventItem = inv.getByPermanentId(pairedId);
            clonedIt.setPairedItem(clonedPairedIt);
            clonedPairedIt.setPairedItem(clonedIt);
            pairedItemIds.shift();
            pairedItemIds.remove(pairedId);
        }
        return inv;
    }

    public function add(i: tool.InventItem): tool.InventItem {
        var var8: String = "";
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam33):
                    var8 = enumParam33;
                case Active(enumParam34):
                    var8 = enumParam34;
                case Talisman(enumParam35):
                    var8 = enumParam35;
                case BagItem(enumParam36):
                    var8 = enumParam36;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam37):
                    var8 = enumParam37;
                case PreciousLoot(enumParam38):
                    var8 = enumParam38;
                case Meta(enumParam39):
                    var8 = enumParam39;
                case Perk(enumParam40):
                    var8 = enumParam40;
                case Skin(enumParam41):
                    var8 = enumParam41;
                case Head(enumParam42):
                    var8 = enumParam42;
                case Aspect(enumParam43):
                    var8 = enumParam43;
                case BossRushStatueUnlock(enumParam44):
                    var8 = enumParam44;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        if (i._itemData.group == 7 && this.hasTalisman()) {
            throw "Already have a talisman!";
        }
        i.posID = -1;
        this.items.push(i);
        this.equip(i);
        return i;
    }

    public function putInBackpack(i: tool.InventItem): tool.InventItem {
        var var8: String = "";
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam55):
                    var8 = enumParam55;
                case Active(enumParam56):
                    var8 = enumParam56;
                case Talisman(enumParam57):
                    var8 = enumParam57;
                case BagItem(enumParam58):
                    var8 = enumParam58;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam59):
                    var8 = enumParam59;
                case PreciousLoot(enumParam60):
                    var8 = enumParam60;
                case Meta(enumParam61):
                    var8 = enumParam61;
                case Perk(enumParam62):
                    var8 = enumParam62;
                case Skin(enumParam63):
                    var8 = enumParam63;
                case Head(enumParam64):
                    var8 = enumParam64;
                case Aspect(enumParam65):
                    var8 = enumParam65;
                case BossRushStatueUnlock(enumParam66):
                    var8 = enumParam66;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
        if (var28.group != 4 && var28.group != 5 && var28.group != 6) {
            throw "Items in backpack must be weapons.";
        }
        if (this.hasWeaponInBackpack()) {
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam67):
                    var8 = enumParam67;
                case Active(enumParam68):
                    var8 = enumParam68;
                case Talisman(enumParam69):
                    var8 = enumParam69;
                case BagItem(enumParam70):
                    var8 = enumParam70;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam71):
                    var8 = enumParam71;
                case PreciousLoot(enumParam72):
                    var8 = enumParam72;
                case Meta(enumParam73):
                    var8 = enumParam73;
                case Perk(enumParam74):
                    var8 = enumParam74;
                case Skin(enumParam75):
                    var8 = enumParam75;
                case Head(enumParam76):
                    var8 = enumParam76;
                case Aspect(enumParam77):
                    var8 = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    var8 = enumParam78;
            }
            throw "You can't stock Weapon : " + var8 + " in full backpack.";
        }
        i.posID = 2;
        this.items.push(i);
        return i;
    }

    public function hasTalisman(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var13: String = "";
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam35):
                        var13 = enumParam35;
                    case Active(enumParam36):
                        var13 = enumParam36;
                    case Talisman(enumParam37):
                        var13 = enumParam37;
                    case BagItem(enumParam38):
                        var13 = enumParam38;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam39):
                        var13 = enumParam39;
                    case PreciousLoot(enumParam40):
                        var13 = enumParam40;
                    case Meta(enumParam41):
                        var13 = enumParam41;
                    case Perk(enumParam42):
                        var13 = enumParam42;
                    case Skin(enumParam43):
                        var13 = enumParam43;
                    case Head(enumParam44):
                        var13 = enumParam44;
                    case Aspect(enumParam45):
                        var13 = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        var13 = enumParam46;
                }
                i._itemData = dataItem.byId.get(var13);
            }
            if (i._itemData.group == 7) {
                return true;
            }
        }
        return false;
    }

    public function getTalisman(): tool.InventItem {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var13: String = "";
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam34):
                        var13 = enumParam34;
                    case Active(enumParam35):
                        var13 = enumParam35;
                    case Talisman(enumParam36):
                        var13 = enumParam36;
                    case BagItem(enumParam37):
                        var13 = enumParam37;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam38):
                        var13 = enumParam38;
                    case PreciousLoot(enumParam39):
                        var13 = enumParam39;
                    case Meta(enumParam40):
                        var13 = enumParam40;
                    case Perk(enumParam41):
                        var13 = enumParam41;
                    case Skin(enumParam42):
                        var13 = enumParam42;
                    case Head(enumParam43):
                        var13 = enumParam43;
                    case Aspect(enumParam44):
                        var13 = enumParam44;
                    case BossRushStatueUnlock(enumParam45):
                        var13 = enumParam45;
                }
                i._itemData = dataItem.byId.get(var13);
            }
            if (i._itemData.group == 7) {
                return i;
            }
        }
        return null;
    }

    public function remove(ii: tool.InventItem): Void {
        ii.posID = -1;
        this.items.remove(ii);
    }

    public function replace(old: tool.InventItem, by: tool.InventItem): Void {
        var var11: String = "";
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var oldKind2: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byKind2: tool.InventItemKind;
        var var128: Bool;
        if (old._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var oldKind: tool.InventItemKind = old.kind;
            switch (oldKind) {
                case Weapon(enumParam140):
                    var11 = enumParam140;
                case Active(enumParam141):
                    var11 = enumParam141;
                case Talisman(enumParam142):
                    var11 = enumParam142;
                case BagItem(enumParam143):
                    var11 = enumParam143;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam144):
                    var11 = enumParam144;
                case PreciousLoot(enumParam145):
                    var11 = enumParam145;
                case Meta(enumParam146):
                    var11 = enumParam146;
                case Perk(enumParam147):
                    var11 = enumParam147;
                case Skin(enumParam148):
                    var11 = enumParam148;
                case Head(enumParam149):
                    var11 = enumParam149;
                case Aspect(enumParam150):
                    var11 = enumParam150;
                case BossRushStatueUnlock(enumParam151):
                    var11 = enumParam151;
            }
            old._itemData = dataItem.byId.get(var11);
        }
        var var37: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = old._itemData;
        var var14: Bool = var37.group == 0 || var37.group == 1 || var37.group == 2 || var37.group == 3;
        if (by._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var byKind: tool.InventItemKind = by.kind;
            switch (byKind) {
                case Weapon(enumParam152):
                    var11 = enumParam152;
                case Active(enumParam153):
                    var11 = enumParam153;
                case Talisman(enumParam154):
                    var11 = enumParam154;
                case BagItem(enumParam155):
                    var11 = enumParam155;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam156):
                    var11 = enumParam156;
                case PreciousLoot(enumParam157):
                    var11 = enumParam157;
                case Meta(enumParam158):
                    var11 = enumParam158;
                case Perk(enumParam159):
                    var11 = enumParam159;
                case Skin(enumParam160):
                    var11 = enumParam160;
                case Head(enumParam161):
                    var11 = enumParam161;
                case Aspect(enumParam162):
                    var11 = enumParam162;
                case BossRushStatueUnlock(enumParam163):
                    var11 = enumParam163;
            }
            by._itemData = dataItem2.byId.get(var11);
        }
        if (var14 == (by._itemData.group == 0 || by._itemData.group == 1 || by._itemData.group == 2 || by._itemData.group == 3)) {
            if (old._itemData == null) {
                dataItem3 = Data.item;
                oldKind2 = old.kind;
                switch (oldKind2) {
                    case Weapon(enumParam164):
                        var11 = enumParam164;
                    case Active(enumParam165):
                        var11 = enumParam165;
                    case Talisman(enumParam166):
                        var11 = enumParam166;
                    case BagItem(enumParam167):
                        var11 = enumParam167;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam168):
                        var11 = enumParam168;
                    case PreciousLoot(enumParam169):
                        var11 = enumParam169;
                    case Meta(enumParam170):
                        var11 = enumParam170;
                    case Perk(enumParam171):
                        var11 = enumParam171;
                    case Skin(enumParam172):
                        var11 = enumParam172;
                    case Head(enumParam173):
                        var11 = enumParam173;
                    case Aspect(enumParam174):
                        var11 = enumParam174;
                    case BossRushStatueUnlock(enumParam175):
                        var11 = enumParam175;
                }
                old._itemData = dataItem3.byId.get(var11);
            }
            var var94: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = old._itemData;
            var var17: Bool = var94.group == 4 || var94.group == 5 || var94.group == 6;
            if (by._itemData == null) {
                dataItem4 = Data.item;
                byKind2 = by.kind;
                switch (byKind2) {
                    case Weapon(enumParam176):
                        var11 = enumParam176;
                    case Active(enumParam177):
                        var11 = enumParam177;
                    case Talisman(enumParam178):
                        var11 = enumParam178;
                    case BagItem(enumParam179):
                        var11 = enumParam179;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam180):
                        var11 = enumParam180;
                    case PreciousLoot(enumParam181):
                        var11 = enumParam181;
                    case Meta(enumParam182):
                        var11 = enumParam182;
                    case Perk(enumParam183):
                        var11 = enumParam183;
                    case Skin(enumParam184):
                        var11 = enumParam184;
                    case Head(enumParam185):
                        var11 = enumParam185;
                    case Aspect(enumParam186):
                        var11 = enumParam186;
                    case BossRushStatueUnlock(enumParam187):
                        var11 = enumParam187;
                }
                by._itemData = dataItem4.byId.get(var11);
            }
            var var121: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = by._itemData;
            var128 = var17 != (var121.group == 4 || var121.group == 5 || var121.group == 6);
        } else {
            var128 = true;
        }
        if (var128) {
            throw 'Cannot replace ${Std.string(old)} by ${Std.string(by)}';
        }
        var oldPos: Int = old.posID;
        this.remove(old);
        if (oldPos != 2) {
            this.add(by);
            by.posID = oldPos;
        } else {
            this.putInBackpack(by);
        }
    }

    public function removeAll(k: String): Void {
        var var12: String = "";
        var i: Int = 0;
        while (i < this.items.length) {
            var kind2: tool.InventItemKind = this.items[i].kind;
            switch (kind2) {
                case Weapon(enumParam33):
                    var12 = enumParam33;
                case Active(enumParam34):
                    var12 = enumParam34;
                case Talisman(enumParam35):
                    var12 = enumParam35;
                case BagItem(enumParam36):
                    var12 = enumParam36;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam37):
                    var12 = enumParam37;
                case PreciousLoot(enumParam38):
                    var12 = enumParam38;
                case Meta(enumParam39):
                    var12 = enumParam39;
                case Perk(enumParam40):
                    var12 = enumParam40;
                case Skin(enumParam41):
                    var12 = enumParam41;
                case Head(enumParam42):
                    var12 = enumParam42;
                case Aspect(enumParam43):
                    var12 = enumParam43;
                case BossRushStatueUnlock(enumParam44):
                    var12 = enumParam44;
            }
            if (var12 == k) {
                this.remove(this.items[i]);
            } else {
                i++;
            }
        }
    }

    public function hasPerk(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var13: String = "";
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam35):
                        var13 = enumParam35;
                    case Active(enumParam36):
                        var13 = enumParam36;
                    case Talisman(enumParam37):
                        var13 = enumParam37;
                    case BagItem(enumParam38):
                        var13 = enumParam38;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam39):
                        var13 = enumParam39;
                    case PreciousLoot(enumParam40):
                        var13 = enumParam40;
                    case Meta(enumParam41):
                        var13 = enumParam41;
                    case Perk(enumParam42):
                        var13 = enumParam42;
                    case Skin(enumParam43):
                        var13 = enumParam43;
                    case Head(enumParam44):
                        var13 = enumParam44;
                    case Aspect(enumParam45):
                        var13 = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        var13 = enumParam46;
                }
                i._itemData = dataItem.byId.get(var13);
            }
            if (i._itemData.group == 12) {
                return true;
            }
        }
        return false;
    }

    public function removeAllPerks(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var15: String = "";
        for (i in this.items.copy()) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam37):
                        var15 = enumParam37;
                    case Active(enumParam38):
                        var15 = enumParam38;
                    case Talisman(enumParam39):
                        var15 = enumParam39;
                    case BagItem(enumParam40):
                        var15 = enumParam40;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam41):
                        var15 = enumParam41;
                    case PreciousLoot(enumParam42):
                        var15 = enumParam42;
                    case Meta(enumParam43):
                        var15 = enumParam43;
                    case Perk(enumParam44):
                        var15 = enumParam44;
                    case Skin(enumParam45):
                        var15 = enumParam45;
                    case Head(enumParam46):
                        var15 = enumParam46;
                    case Aspect(enumParam47):
                        var15 = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        var15 = enumParam48;
                }
                i._itemData = dataItem.byId.get(var15);
            }
            if (i._itemData.group == 12) {
                this.items.remove(i);
            }
        }
    }

    public function getAllPerks(): Array<tool.InventItem> {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var15: String = "";
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (i in this.items.copy()) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam39):
                        var15 = enumParam39;
                    case Active(enumParam40):
                        var15 = enumParam40;
                    case Talisman(enumParam41):
                        var15 = enumParam41;
                    case BagItem(enumParam42):
                        var15 = enumParam42;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam43):
                        var15 = enumParam43;
                    case PreciousLoot(enumParam44):
                        var15 = enumParam44;
                    case Meta(enumParam45):
                        var15 = enumParam45;
                    case Perk(enumParam46):
                        var15 = enumParam46;
                    case Skin(enumParam47):
                        var15 = enumParam47;
                    case Head(enumParam48):
                        var15 = enumParam48;
                    case Aspect(enumParam49):
                        var15 = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        var15 = enumParam50;
                }
                i._itemData = dataItem.byId.get(var15);
            }
            if (i._itemData.group == 12) {
                out.push(i);
            }
        }
        return out;
    }

    public function hasAspect(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var13: String = "";
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam35):
                        var13 = enumParam35;
                    case Active(enumParam36):
                        var13 = enumParam36;
                    case Talisman(enumParam37):
                        var13 = enumParam37;
                    case BagItem(enumParam38):
                        var13 = enumParam38;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam39):
                        var13 = enumParam39;
                    case PreciousLoot(enumParam40):
                        var13 = enumParam40;
                    case Meta(enumParam41):
                        var13 = enumParam41;
                    case Perk(enumParam42):
                        var13 = enumParam42;
                    case Skin(enumParam43):
                        var13 = enumParam43;
                    case Head(enumParam44):
                        var13 = enumParam44;
                    case Aspect(enumParam45):
                        var13 = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        var13 = enumParam46;
                }
                i._itemData = dataItem.byId.get(var13);
            }
            if (i._itemData.group == 15) {
                return true;
            }
        }
        return false;
    }

    public function removeAllAspects(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var15: String = "";
        for (i in this.items.copy()) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam37):
                        var15 = enumParam37;
                    case Active(enumParam38):
                        var15 = enumParam38;
                    case Talisman(enumParam39):
                        var15 = enumParam39;
                    case BagItem(enumParam40):
                        var15 = enumParam40;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam41):
                        var15 = enumParam41;
                    case PreciousLoot(enumParam42):
                        var15 = enumParam42;
                    case Meta(enumParam43):
                        var15 = enumParam43;
                    case Perk(enumParam44):
                        var15 = enumParam44;
                    case Skin(enumParam45):
                        var15 = enumParam45;
                    case Head(enumParam46):
                        var15 = enumParam46;
                    case Aspect(enumParam47):
                        var15 = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        var15 = enumParam48;
                }
                i._itemData = dataItem.byId.get(var15);
            }
            if (i._itemData.group == 15) {
                this.items.remove(i);
            }
        }
    }

    public function removeOne(k: String): Bool {
        var iKind: tool.InventItemKind;
        var var12: String = "";
        for (i in this.items) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam29):
                    var12 = enumParam29;
                case Active(enumParam30):
                    var12 = enumParam30;
                case Talisman(enumParam31):
                    var12 = enumParam31;
                case BagItem(enumParam32):
                    var12 = enumParam32;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam33):
                    var12 = enumParam33;
                case PreciousLoot(enumParam34):
                    var12 = enumParam34;
                case Meta(enumParam35):
                    var12 = enumParam35;
                case Perk(enumParam36):
                    var12 = enumParam36;
                case Skin(enumParam37):
                    var12 = enumParam37;
                case Head(enumParam38):
                    var12 = enumParam38;
                case Aspect(enumParam39):
                    var12 = enumParam39;
                case BossRushStatueUnlock(enumParam40):
                    var12 = enumParam40;
            }
            if (var12 == k) {
                this.remove(i);
                return true;
            }
        }
        return false;
    }

    public function equip(gi: tool.InventItem): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var giKind2: tool.InventItemKind;
        var var12: String = "";
        var nbWeapons2: Int;
        var logMessage: String;
        var nbWeapons3: Int;
        var logMessage1: String;
        var var20: haxe.PosInfos;
        var var55: String;
        var giKind3: tool.InventItemKind;
        var giKind: tool.InventItemKind = gi.kind;
        switch (giKind) {
            case Weapon(_):
                if (gi._itemData == null) {
                    dataItem = Data.item;
                    giKind2 = gi.kind;
                    switch (giKind2) {
                        case Weapon(enumParam110):
                            var12 = enumParam110;
                        case Active(enumParam111):
                            var12 = enumParam111;
                        case Talisman(enumParam112):
                            var12 = enumParam112;
                        case BagItem(enumParam113):
                            var12 = enumParam113;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam114):
                            var12 = enumParam114;
                        case PreciousLoot(enumParam115):
                            var12 = enumParam115;
                        case Meta(enumParam116):
                            var12 = enumParam116;
                        case Perk(enumParam117):
                            var12 = enumParam117;
                        case Skin(enumParam118):
                            var12 = enumParam118;
                        case Head(enumParam119):
                            var12 = enumParam119;
                        case Aspect(enumParam120):
                            var12 = enumParam120;
                        case BossRushStatueUnlock(enumParam121):
                            var12 = enumParam121;
                    }
                    gi._itemData = dataItem.byId.get(var12);
                }
                var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = gi._itemData;
                if (var36.group == 4 || var36.group == 5 || var36.group == 6) {
                    nbWeapons2 = this.nbWeapons;
                    for (i in 0...nbWeapons2) {
                        if (this.getEquippedWeaponOn(i) == null) {
                            gi.posID = i;
                            return true;
                        }
                    }
                    logMessage = "Weapons full: {" + Std.string(this.getEquippedWeaponOn(0));
                    nbWeapons3 = this.nbWeapons;
                    for (i in 1...nbWeapons3) {
                        logMessage = logMessage + " - " + Std.string(this.getEquippedWeaponOn(i));
                    }
                    logMessage1 = logMessage + "}";
                    var20 = cast {};
                    var20.fileName = "src/tool/Inventory.hx";
                    var20.lineNumber = 206;
                    var20.className = "tool.Inventory";
                    var55 = "equip";
                    var20.methodName = "equip";
                    tool.log.LogUtils.logFatal(logMessage1, var20);
                    giKind3 = gi.kind;
                    switch (giKind3) {
                        case Weapon(enumParam122):
                            var55 = enumParam122;
                        case Active(enumParam123):
                            var55 = enumParam123;
                        case Talisman(enumParam124):
                            var55 = enumParam124;
                        case BagItem(enumParam125):
                            var55 = enumParam125;
                        case __D_Passive:
                            var55 = null;
                        case Consumable(enumParam126):
                            var55 = enumParam126;
                        case PreciousLoot(enumParam127):
                            var55 = enumParam127;
                        case Meta(enumParam128):
                            var55 = enumParam128;
                        case Perk(enumParam129):
                            var55 = enumParam129;
                        case Skin(enumParam130):
                            var55 = enumParam130;
                        case Head(enumParam131):
                            var55 = enumParam131;
                        case Aspect(enumParam132):
                            var55 = enumParam132;
                        case BossRushStatueUnlock(enumParam133):
                            var55 = enumParam133;
                    }
                    throw "You can't stock Weapon : " + var55 + " - Use ReplaceItem UI";
                }
            case Active(_):
                var nbActives2: Int = this.nbActives;
                for (i in 0...nbActives2) {
                    if (this.getActiveOn(i) == null) {
                        gi.posID = i;
                        return true;
                    }
                }
                logMessage = "Actives full: {" + Std.string(this.getActiveOn(0));
                var nbActives3: Int = this.nbActives;
                for (i in 1...nbActives3) {
                    logMessage = logMessage + " - " + Std.string(this.getActiveOn(i));
                }
                logMessage1 = logMessage + "}";
                var var74: haxe.PosInfos = cast {};
                var74.fileName = "src/tool/Inventory.hx";
                var74.lineNumber = 225;
                var74.className = "tool.Inventory";
                var var78: String = "equip";
                var74.methodName = "equip";
                tool.log.LogUtils.logFatal(logMessage1, var74);
                var giKind4: tool.InventItemKind = gi.kind;
                switch (giKind4) {
                    case Weapon(enumParam134):
                        var78 = enumParam134;
                    case Active(enumParam135):
                        var78 = enumParam135;
                    case Talisman(enumParam136):
                        var78 = enumParam136;
                    case BagItem(enumParam137):
                        var78 = enumParam137;
                    case __D_Passive:
                        var78 = null;
                    case Consumable(enumParam138):
                        var78 = enumParam138;
                    case PreciousLoot(enumParam139):
                        var78 = enumParam139;
                    case Meta(enumParam140):
                        var78 = enumParam140;
                    case Perk(enumParam141):
                        var78 = enumParam141;
                    case Skin(enumParam142):
                        var78 = enumParam142;
                    case Head(enumParam143):
                        var78 = enumParam143;
                    case Aspect(enumParam144):
                        var78 = enumParam144;
                    case BossRushStatueUnlock(enumParam145):
                        var78 = enumParam145;
                }
                throw "You can't stock Actives : " + var78 + " - Use ReplaceItem UI";
            case Talisman(_):
            case BagItem(_):
            case __D_Passive:
                throw "Deprecated!";
            case Consumable(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case PreciousLoot(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Meta(_):
            case Perk(_):
            case Skin(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Head(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Aspect(_):
            case BossRushStatueUnlock(_):
        }
        return true;
    }

    public function getEquippedWeaponOn(posId: Int): tool.InventItem {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var14: String = "";
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam40):
                        var14 = enumParam40;
                    case Active(enumParam41):
                        var14 = enumParam41;
                    case Talisman(enumParam42):
                        var14 = enumParam42;
                    case BagItem(enumParam43):
                        var14 = enumParam43;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam44):
                        var14 = enumParam44;
                    case PreciousLoot(enumParam45):
                        var14 = enumParam45;
                    case Meta(enumParam46):
                        var14 = enumParam46;
                    case Perk(enumParam47):
                        var14 = enumParam47;
                    case Skin(enumParam48):
                        var14 = enumParam48;
                    case Head(enumParam49):
                        var14 = enumParam49;
                    case Aspect(enumParam50):
                        var14 = enumParam50;
                    case BossRushStatueUnlock(enumParam51):
                        var14 = enumParam51;
                }
                i._itemData = dataItem.byId.get(var14);
            }
            var31 = i._itemData;
            if (var31.group != 4 && var31.group != 5 && var31.group != 6 || i.posID != posId) {
                continue;
            }
            return i;
        }
        return null;
    }

    public function swapWeapons(): Void {
        this.swapItems(true);
    }

    public function swapSkills(): Void {
        this.swapItems(false);
    }

    public function swapItems(shouldSwapWeapons: Bool): Void {
        var itemLeft: tool.InventItem;
        var itemRight: tool.InventItem;
        if (shouldSwapWeapons) {
            itemLeft = this.getEquippedWeaponOn(0);
        } else {
            itemLeft = this.getActiveOn(0);
        }
        if (shouldSwapWeapons) {
            itemRight = this.getEquippedWeaponOn(1);
        } else {
            itemRight = this.getActiveOn(1);
        }
        if (itemLeft == null && itemRight == null) {
            return;
        }
        if (itemLeft != null) {
            itemLeft.posID = 1;
        }
        if (itemRight != null) {
            itemRight.posID = 0;
        }
    }

    public function getBackpackWeapon(): tool.InventItem {
        return this.getEquippedWeaponOn(this.nbWeapons);
    }

    public function hasEmptyWeaponSlot(): Bool {
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) == null) {
                return true;
            }
        }
        return false;
    }

    public function hasNoWeaponEquipped(): Bool {
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) != null) {
                return false;
            }
        }
        return true;
    }

    public function hasDualWeapon(): Bool {
        var equippedWeaponOn: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var40: Bool;
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) != null) {
                equippedWeaponOn = this.getEquippedWeaponOn(i);
                if (equippedWeaponOn._itemData == null) {
                    dataItem = Data.item;
                    kind2 = equippedWeaponOn.kind;
                    switch (kind2) {
                        case Weapon(enumParam42):
                            var11 = enumParam42;
                        case Active(enumParam43):
                            var11 = enumParam43;
                        case Talisman(enumParam44):
                            var11 = enumParam44;
                        case BagItem(enumParam45):
                            var11 = enumParam45;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam46):
                            var11 = enumParam46;
                        case PreciousLoot(enumParam47):
                            var11 = enumParam47;
                        case Meta(enumParam48):
                            var11 = enumParam48;
                        case Perk(enumParam49):
                            var11 = enumParam49;
                        case Skin(enumParam50):
                            var11 = enumParam50;
                        case Head(enumParam51):
                            var11 = enumParam51;
                        case Aspect(enumParam52):
                            var11 = enumParam52;
                        case BossRushStatueUnlock(enumParam53):
                            var11 = enumParam53;
                    }
                    equippedWeaponOn._itemData = dataItem.byId.get(var11);
                }
                var31 = equippedWeaponOn._itemData;
                var40 = (var31.group == 4 || var31.group == 5 || var31.group == 6) && (equippedWeaponOn.hasTag("DualWeaponBase") || equippedWeaponOn.hasTag("DualWeaponOffhand"));
            } else {
                var40 = false;
            }
            if (var40) {
                return true;
            }
        }
        return false;
    }

    public function hasBackpackSlot(): Bool {
        return pr.Game.ME.user.itemMeta.hasUnlockedItem("BackpackUnlock") && pr.Game.ME.hero != null && pr.Game.ME.hero.weaponsManager.backpackWeapons.length > 0;
    }

    public function hasWeaponInBackpack(): Bool {
        return this.getEquippedWeaponOn(this.nbWeapons) != null;
    }

    public function canPutInBackpack(i: tool.InventItem): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var9: String = "";
        var var12: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var66: Bool;
        if (this.hasBackpackSlot()) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam71):
                        var9 = enumParam71;
                    case Active(enumParam72):
                        var9 = enumParam72;
                    case Talisman(enumParam73):
                        var9 = enumParam73;
                    case BagItem(enumParam74):
                        var9 = enumParam74;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam75):
                        var9 = enumParam75;
                    case PreciousLoot(enumParam76):
                        var9 = enumParam76;
                    case Meta(enumParam77):
                        var9 = enumParam77;
                    case Perk(enumParam78):
                        var9 = enumParam78;
                    case Skin(enumParam79):
                        var9 = enumParam79;
                    case Head(enumParam80):
                        var9 = enumParam80;
                    case Aspect(enumParam81):
                        var9 = enumParam81;
                    case BossRushStatueUnlock(enumParam82):
                        var9 = enumParam82;
                }
                i._itemData = dataItem.byId.get(var9);
            }
            var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            var12 = var28.group == 4 || var28.group == 5 || var28.group == 6;
        } else {
            var12 = false;
        }
        if (var12) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam83):
                        var9 = enumParam83;
                    case Active(enumParam84):
                        var9 = enumParam84;
                    case Talisman(enumParam85):
                        var9 = enumParam85;
                    case BagItem(enumParam86):
                        var9 = enumParam86;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam87):
                        var9 = enumParam87;
                    case PreciousLoot(enumParam88):
                        var9 = enumParam88;
                    case Meta(enumParam89):
                        var9 = enumParam89;
                    case Perk(enumParam90):
                        var9 = enumParam90;
                    case Skin(enumParam91):
                        var9 = enumParam91;
                    case Head(enumParam92):
                        var9 = enumParam92;
                    case Aspect(enumParam93):
                        var9 = enumParam93;
                    case BossRushStatueUnlock(enumParam94):
                        var9 = enumParam94;
                }
                i._itemData = dataItem2.byId.get(var9);
            }
            var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            var66 = !((var55.group == 4 || var55.group == 5 || var55.group == 6) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")));
        } else {
            var66 = false;
        }
        if (var66) {
            return !i.hasAffix("CantPutInBackpack");
        }
        return false;
    }

    public function isEquiped(item: tool.InventItem): Bool {
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) == item) {
                return true;
            }
        }
        if (this.getBackpackWeapon() == item) {
            return true;
        }
        var nbActives2: Int = this.nbActives;
        for (i in 0...nbActives2) {
            if (this.getActiveOn(i) == item) {
                return true;
            }
        }
        return false;
    }

    public function countItemKind(ik: String): Int {
        var iKind: tool.InventItemKind;
        var var12: String = "";
        var n: Int = 0;
        for (i in this.items) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam26):
                    var12 = enumParam26;
                case Active(enumParam27):
                    var12 = enumParam27;
                case Talisman(enumParam28):
                    var12 = enumParam28;
                case BagItem(enumParam29):
                    var12 = enumParam29;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam30):
                    var12 = enumParam30;
                case PreciousLoot(enumParam31):
                    var12 = enumParam31;
                case Meta(enumParam32):
                    var12 = enumParam32;
                case Perk(enumParam33):
                    var12 = enumParam33;
                case Skin(enumParam34):
                    var12 = enumParam34;
                case Head(enumParam35):
                    var12 = enumParam35;
                case Aspect(enumParam36):
                    var12 = enumParam36;
                case BossRushStatueUnlock(enumParam37):
                    var12 = enumParam37;
            }
            if (var12 == ik) {
                n++;
            }
        }
        return n;
    }

    public function removeAllEquipments(): Void {
        if (this.hasTalisman()) {
            this.remove(this.getTalisman());
        }
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) != null) {
                this.remove(this.getEquippedWeaponOn(i));
            }
        }
        var nbActives2: Int = this.nbActives;
        for (i in 0...nbActives2) {
            if (this.getActiveOn(i) != null) {
                this.remove(this.getActiveOn(i));
            }
        }
        this.removeAll("SurvivalUp");
        this.removeAll("BrutalityUp");
        this.removeAll("TacticUp");
        this.removeAllPerks();
    }

    public function countItemGroup(g: Int): Int {
        var iKind: tool.InventItemKind;
        var ik: String = "";
        var n: Int = 0;
        for (i in this.items) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam32):
                    ik = enumParam32;
                case Active(enumParam33):
                    ik = enumParam33;
                case Talisman(enumParam34):
                    ik = enumParam34;
                case BagItem(enumParam35):
                    ik = enumParam35;
                case __D_Passive:
                    ik = null;
                case Consumable(enumParam36):
                    ik = enumParam36;
                case PreciousLoot(enumParam37):
                    ik = enumParam37;
                case Meta(enumParam38):
                    ik = enumParam38;
                case Perk(enumParam39):
                    ik = enumParam39;
                case Skin(enumParam40):
                    ik = enumParam40;
                case Head(enumParam41):
                    ik = enumParam41;
                case Aspect(enumParam42):
                    ik = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    ik = enumParam43;
            }
            if (ik != null && (cast Data.item.byId.get(ik) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == g) {
                n++;
            }
        }
        return n;
    }

    public function getItemGroup(g: Int): Array<tool.InventItem> {
        var iKind: tool.InventItemKind;
        var ik: String = "";
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (i in this.items) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam36):
                    ik = enumParam36;
                case Active(enumParam37):
                    ik = enumParam37;
                case Talisman(enumParam38):
                    ik = enumParam38;
                case BagItem(enumParam39):
                    ik = enumParam39;
                case __D_Passive:
                    ik = null;
                case Consumable(enumParam40):
                    ik = enumParam40;
                case PreciousLoot(enumParam41):
                    ik = enumParam41;
                case Meta(enumParam42):
                    ik = enumParam42;
                case Perk(enumParam43):
                    ik = enumParam43;
                case Skin(enumParam44):
                    ik = enumParam44;
                case Head(enumParam45):
                    ik = enumParam45;
                case Aspect(enumParam46):
                    ik = enumParam46;
                case BossRushStatueUnlock(enumParam47):
                    ik = enumParam47;
            }
            if (ik != null && (cast Data.item.byId.get(ik) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == g) {
                out.push(i);
            }
        }
        return out;
    }

    public function countTacticUp(withAffix: Bool = true): Int {
        var equippedWeaponOn: tool.InventItem;
        var var10: Int;
        var affixesLength: Int;
        var activeOn: tool.InventItem;
        var var32: Int;
        var affixesLength3: Int;
        var talisman: tool.InventItem;
        var var44: Int;
        var affixesLength4: Int;
        var var54: Int;
        var var61: Int;
        var nbWeapons3: Int;
        var equippedWeaponOn2: tool.InventItem;
        var var67: Int;
        var affixesLength2: Int;
        var nbActives3: Int;
        var activeOn2: tool.InventItem;
        var var81: Int;
        var affixesLength5: Int;
        var talisman2: tool.InventItem;
        var var94: Int;
        var affixesLength6: Int;
        var var104: Int;
        var ret: Int = this.countItemKind("TacticUp");
        if (withAffix) {
            var var6: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (var9 in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(var9) != null) {
                    equippedWeaponOn = this.getEquippedWeaponOn(var9);
                    var10 = 0;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (var15 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[var15] == "TacticUp") {
                            var10++;
                        }
                    }
                    var6 += var10;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (var29 in 0...nbActives2) {
                if (this.getActiveOn(var29) != null) {
                    activeOn = this.getActiveOn(var29);
                    var32 = 0;
                    affixesLength3 = activeOn.affixes.length;
                    for (var36 in 0...affixesLength3) {
                        if (activeOn.affixes[var36] == "TacticUp") {
                            var32++;
                        }
                    }
                    var6 += var32;
                }
            }
            if (this.hasTalisman()) {
                talisman = this.getTalisman();
                var44 = 0;
                affixesLength4 = talisman.affixes.length;
                for (var48 in 0...affixesLength4) {
                    if (talisman.affixes[var48] == "TacticUp") {
                        var44++;
                    }
                }
                var54 = var44;
            } else {
                var54 = 0;
            }
            ret += var6 + var54;
            if (this.getMainTier(false) == "Tactic") {
                var61 = 0;
                nbWeapons3 = this.nbWeapons;
                for (var64 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(var64) != null) {
                        equippedWeaponOn2 = this.getEquippedWeaponOn(var64);
                        var67 = 0;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (var70 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[var70] == "ColorlessUp") {
                                var67++;
                            }
                        }
                        var61 += var67;
                    }
                }
                nbActives3 = this.nbActives;
                for (var78 in 0...nbActives3) {
                    if (this.getActiveOn(var78) != null) {
                        activeOn2 = this.getActiveOn(var78);
                        var81 = 0;
                        affixesLength5 = activeOn2.affixes.length;
                        for (var85 in 0...affixesLength5) {
                            if (activeOn2.affixes[var85] == "ColorlessUp") {
                                var81++;
                            }
                        }
                        var61 += var81;
                    }
                }
                if (this.hasTalisman()) {
                    talisman2 = this.getTalisman();
                    var94 = 0;
                    affixesLength6 = talisman2.affixes.length;
                    for (var98 in 0...affixesLength6) {
                        if (talisman2.affixes[var98] == "ColorlessUp") {
                            var94++;
                        }
                    }
                    var104 = var94;
                } else {
                    var104 = 0;
                }
                ret += var61 + var104;
            }
        }
        return ret;
    }

    public function countSurvivalUp(withAffix: Bool = true): Int {
        var equippedWeaponOn: tool.InventItem;
        var var10: Int;
        var affixesLength: Int;
        var activeOn: tool.InventItem;
        var var32: Int;
        var affixesLength3: Int;
        var talisman: tool.InventItem;
        var var44: Int;
        var affixesLength4: Int;
        var var54: Int;
        var var61: Int;
        var nbWeapons3: Int;
        var equippedWeaponOn2: tool.InventItem;
        var var67: Int;
        var affixesLength2: Int;
        var nbActives3: Int;
        var activeOn2: tool.InventItem;
        var var81: Int;
        var affixesLength5: Int;
        var talisman2: tool.InventItem;
        var var94: Int;
        var affixesLength6: Int;
        var var104: Int;
        var ret: Int = this.countItemKind("SurvivalUp");
        if (withAffix) {
            var var6: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (var9 in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(var9) != null) {
                    equippedWeaponOn = this.getEquippedWeaponOn(var9);
                    var10 = 0;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (var15 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[var15] == "SurvivalUp") {
                            var10++;
                        }
                    }
                    var6 += var10;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (var29 in 0...nbActives2) {
                if (this.getActiveOn(var29) != null) {
                    activeOn = this.getActiveOn(var29);
                    var32 = 0;
                    affixesLength3 = activeOn.affixes.length;
                    for (var36 in 0...affixesLength3) {
                        if (activeOn.affixes[var36] == "SurvivalUp") {
                            var32++;
                        }
                    }
                    var6 += var32;
                }
            }
            if (this.hasTalisman()) {
                talisman = this.getTalisman();
                var44 = 0;
                affixesLength4 = talisman.affixes.length;
                for (var48 in 0...affixesLength4) {
                    if (talisman.affixes[var48] == "SurvivalUp") {
                        var44++;
                    }
                }
                var54 = var44;
            } else {
                var54 = 0;
            }
            ret += var6 + var54;
            if (this.getMainTier(false) == "Survival") {
                var61 = 0;
                nbWeapons3 = this.nbWeapons;
                for (var64 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(var64) != null) {
                        equippedWeaponOn2 = this.getEquippedWeaponOn(var64);
                        var67 = 0;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (var70 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[var70] == "ColorlessUp") {
                                var67++;
                            }
                        }
                        var61 += var67;
                    }
                }
                nbActives3 = this.nbActives;
                for (var78 in 0...nbActives3) {
                    if (this.getActiveOn(var78) != null) {
                        activeOn2 = this.getActiveOn(var78);
                        var81 = 0;
                        affixesLength5 = activeOn2.affixes.length;
                        for (var85 in 0...affixesLength5) {
                            if (activeOn2.affixes[var85] == "ColorlessUp") {
                                var81++;
                            }
                        }
                        var61 += var81;
                    }
                }
                if (this.hasTalisman()) {
                    talisman2 = this.getTalisman();
                    var94 = 0;
                    affixesLength6 = talisman2.affixes.length;
                    for (var98 in 0...affixesLength6) {
                        if (talisman2.affixes[var98] == "ColorlessUp") {
                            var94++;
                        }
                    }
                    var104 = var94;
                } else {
                    var104 = 0;
                }
                ret += var61 + var104;
            }
        }
        return ret;
    }

    public function countBrutalityUp(withAffix: Bool = true): Int {
        var equippedWeaponOn: tool.InventItem;
        var var10: Int;
        var affixesLength: Int;
        var activeOn: tool.InventItem;
        var var32: Int;
        var affixesLength3: Int;
        var talisman: tool.InventItem;
        var var44: Int;
        var affixesLength4: Int;
        var var54: Int;
        var var61: Int;
        var nbWeapons3: Int;
        var equippedWeaponOn2: tool.InventItem;
        var var67: Int;
        var affixesLength2: Int;
        var nbActives3: Int;
        var activeOn2: tool.InventItem;
        var var81: Int;
        var affixesLength5: Int;
        var talisman2: tool.InventItem;
        var var94: Int;
        var affixesLength6: Int;
        var var104: Int;
        var ret: Int = this.countItemKind("BrutalityUp");
        if (withAffix) {
            var var6: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (var9 in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(var9) != null) {
                    equippedWeaponOn = this.getEquippedWeaponOn(var9);
                    var10 = 0;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (var15 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[var15] == "BrutalityUp") {
                            var10++;
                        }
                    }
                    var6 += var10;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (var29 in 0...nbActives2) {
                if (this.getActiveOn(var29) != null) {
                    activeOn = this.getActiveOn(var29);
                    var32 = 0;
                    affixesLength3 = activeOn.affixes.length;
                    for (var36 in 0...affixesLength3) {
                        if (activeOn.affixes[var36] == "BrutalityUp") {
                            var32++;
                        }
                    }
                    var6 += var32;
                }
            }
            if (this.hasTalisman()) {
                talisman = this.getTalisman();
                var44 = 0;
                affixesLength4 = talisman.affixes.length;
                for (var48 in 0...affixesLength4) {
                    if (talisman.affixes[var48] == "BrutalityUp") {
                        var44++;
                    }
                }
                var54 = var44;
            } else {
                var54 = 0;
            }
            ret += var6 + var54;
            if (this.getMainTier(false) == "Brutality") {
                var61 = 0;
                nbWeapons3 = this.nbWeapons;
                for (var64 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(var64) != null) {
                        equippedWeaponOn2 = this.getEquippedWeaponOn(var64);
                        var67 = 0;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (var70 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[var70] == "ColorlessUp") {
                                var67++;
                            }
                        }
                        var61 += var67;
                    }
                }
                nbActives3 = this.nbActives;
                for (var78 in 0...nbActives3) {
                    if (this.getActiveOn(var78) != null) {
                        activeOn2 = this.getActiveOn(var78);
                        var81 = 0;
                        affixesLength5 = activeOn2.affixes.length;
                        for (var85 in 0...affixesLength5) {
                            if (activeOn2.affixes[var85] == "ColorlessUp") {
                                var81++;
                            }
                        }
                        var61 += var81;
                    }
                }
                if (this.hasTalisman()) {
                    talisman2 = this.getTalisman();
                    var94 = 0;
                    affixesLength6 = talisman2.affixes.length;
                    for (var98 in 0...affixesLength6) {
                        if (talisman2.affixes[var98] == "ColorlessUp") {
                            var94++;
                        }
                    }
                    var104 = var94;
                } else {
                    var104 = 0;
                }
                ret += var61 + var104;
            }
        }
        return ret;
    }

    public function getMainTier(withAffix: Bool): String {
        var brutalityCount: Int = this.countBrutalityUp(withAffix);
        var tacticCount: Int = this.countTacticUp(withAffix);
        var survivalCount: Int = this.countSurvivalUp(withAffix);
        if (brutalityCount >= survivalCount && brutalityCount >= tacticCount) {
            return "Brutality";
        }
        return (tacticCount >= survivalCount ? "Tactic" : "Survival");
    }

    public function getDamageReduction(): Float {
        var r: Float = 0.0;
        for (i in this.items) {
            r += i.getDamageReduction();
        }
        return r;
    }

    public function hasEquipedTag(t: String): Bool {
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) != null && this.getEquippedWeaponOn(i).hasTag(t)) {
                return true;
            }
        }
        var nbActives2: Int = this.nbActives;
        for (i in 0...nbActives2) {
            if (this.getActiveOn(i) != null && this.getActiveOn(i).hasTag(t)) {
                return true;
            }
        }
        if (this.hasTalisman() && this.getTalisman().hasTag(t)) {
            return true;
        }
        return false;
    }

    public function hasEquipedAffix(k: String): Bool {
        var nbWeapons2: Int = this.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (this.getEquippedWeaponOn(i) != null && this.getEquippedWeaponOn(i).hasAffix(k)) {
                return true;
            }
        }
        var nbActives2: Int = this.nbActives;
        for (i in 0...nbActives2) {
            if (this.getActiveOn(i) != null && this.getActiveOn(i).hasAffix(k)) {
                return true;
            }
        }
        if (this.hasTalisman() && this.getTalisman().hasAffix(k)) {
            return true;
        }
        return false;
    }

    public function hasItemKindOrTransformed(k: String, ignoreLegendary: Null<Bool> = false): Bool {
        return this.findItemKindOrTransformed(k, ignoreLegendary) != null;
    }

    public function hasItem(k: String): Bool {
        var iKind: tool.InventItemKind;
        var var11: String = "";
        for (i in this.items) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam27):
                    var11 = enumParam27;
                case Active(enumParam28):
                    var11 = enumParam28;
                case Talisman(enumParam29):
                    var11 = enumParam29;
                case BagItem(enumParam30):
                    var11 = enumParam30;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam31):
                    var11 = enumParam31;
                case PreciousLoot(enumParam32):
                    var11 = enumParam32;
                case Meta(enumParam33):
                    var11 = enumParam33;
                case Perk(enumParam34):
                    var11 = enumParam34;
                case Skin(enumParam35):
                    var11 = enumParam35;
                case Head(enumParam36):
                    var11 = enumParam36;
                case Aspect(enumParam37):
                    var11 = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    var11 = enumParam38;
            }
            if (var11 == k) {
                return true;
            }
        }
        return false;
    }

    public function findItemKindOrTransformed(k: String, ignoreLegendary: Null<Bool> = false): tool.InventItem {
        var iKind: tool.InventItemKind;
        var var20: String = "";
        var var25: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var altItem: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var28: Bool;
        var iKind3: tool.InventItemKind;
        var var111: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var137: Bool;
        var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        var var10: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var19 in item.tags) {
            if (var19.tag == "Unique") {
                var10.push(var19);
            }
        }
        if (var10.length > 0) {
            ignoreLegendary = false;
        }
        var i: tool.InventItem = null;
        for (i_it in this.items) {
            i = i_it;
            if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                continue;
            }
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam142):
                    var20 = enumParam142;
                case Active(enumParam143):
                    var20 = enumParam143;
                case Talisman(enumParam144):
                    var20 = enumParam144;
                case BagItem(enumParam145):
                    var20 = enumParam145;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam146):
                    var20 = enumParam146;
                case PreciousLoot(enumParam147):
                    var20 = enumParam147;
                case Meta(enumParam148):
                    var20 = enumParam148;
                case Perk(enumParam149):
                    var20 = enumParam149;
                case Skin(enumParam150):
                    var20 = enumParam150;
                case Head(enumParam151):
                    var20 = enumParam151;
                case Aspect(enumParam152):
                    var20 = enumParam152;
                case BossRushStatueUnlock(enumParam153):
                    var20 = enumParam153;
            }
            var25 = k;
            if (var20 != k) {
                if (i._itemData == null) {
                    dataItem = Data.item;
                    iKind2 = i.kind;
                    switch (iKind2) {
                        case Weapon(enumParam154):
                            var25 = enumParam154;
                        case Active(enumParam155):
                            var25 = enumParam155;
                        case Talisman(enumParam156):
                            var25 = enumParam156;
                        case BagItem(enumParam157):
                            var25 = enumParam157;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam158):
                            var25 = enumParam158;
                        case PreciousLoot(enumParam159):
                            var25 = enumParam159;
                        case Meta(enumParam160):
                            var25 = enumParam160;
                        case Perk(enumParam161):
                            var25 = enumParam161;
                        case Skin(enumParam162):
                            var25 = enumParam162;
                        case Head(enumParam163):
                            var25 = enumParam163;
                        case Aspect(enumParam164):
                            var25 = enumParam164;
                        case BossRushStatueUnlock(enumParam165):
                            var25 = enumParam165;
                    }
                    i._itemData = dataItem.byId.get(var25);
                }
                altItem = (i._itemData.commonProps : Data.Item_commonProps).item;
                var28 = altItem != null && altItem.id == k;
            } else {
                var28 = true;
            }
            if (var28) {
                return i;
            }
        }
        var linkedItems: Array<{ var item: String; }> = cast item.commonProps.linkedItems;
        if (linkedItems != null) {
            for (links in linkedItems) {
                for (i in this.items) {
                    if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                        continue;
                    }
                    iKind3 = i.kind;
                    switch (iKind3) {
                        case Weapon(enumParam166):
                            var20 = enumParam166;
                        case Active(enumParam167):
                            var20 = enumParam167;
                        case Talisman(enumParam168):
                            var20 = enumParam168;
                        case BagItem(enumParam169):
                            var20 = enumParam169;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam170):
                            var20 = enumParam170;
                        case PreciousLoot(enumParam171):
                            var20 = enumParam171;
                        case Meta(enumParam172):
                            var20 = enumParam172;
                        case Perk(enumParam173):
                            var20 = enumParam173;
                        case Skin(enumParam174):
                            var20 = enumParam174;
                        case Head(enumParam175):
                            var20 = enumParam175;
                        case Aspect(enumParam176):
                            var20 = enumParam176;
                        case BossRushStatueUnlock(enumParam177):
                            var20 = enumParam177;
                    }
                    var111 = links.item;
                    if (var20 != var111) {
                        if (i._itemData == null) {
                            dataItem2 = Data.item;
                            iKind4 = i.kind;
                            switch (iKind4) {
                                case Weapon(enumParam178):
                                    var111 = enumParam178;
                                case Active(enumParam179):
                                    var111 = enumParam179;
                                case Talisman(enumParam180):
                                    var111 = enumParam180;
                                case BagItem(enumParam181):
                                    var111 = enumParam181;
                                case __D_Passive:
                                    var111 = null;
                                case Consumable(enumParam182):
                                    var111 = enumParam182;
                                case PreciousLoot(enumParam183):
                                    var111 = enumParam183;
                                case Meta(enumParam184):
                                    var111 = enumParam184;
                                case Perk(enumParam185):
                                    var111 = enumParam185;
                                case Skin(enumParam186):
                                    var111 = enumParam186;
                                case Head(enumParam187):
                                    var111 = enumParam187;
                                case Aspect(enumParam188):
                                    var111 = enumParam188;
                                case BossRushStatueUnlock(enumParam189):
                                    var111 = enumParam189;
                            }
                            i._itemData = dataItem2.byId.get(var111);
                        }
                        altItem = (i._itemData.commonProps : Data.Item_commonProps).item;
                        var137 = altItem != null && altItem.id == links.item;
                    } else {
                        var137 = true;
                    }
                    if (var137) {
                        return i;
                    }
                }
            }
        }
        return null;
    }

    public function getActiveOn(posID: Int): tool.InventItem {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var14: String = "";
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        for (i in this.items) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam42):
                        var14 = enumParam42;
                    case Active(enumParam43):
                        var14 = enumParam43;
                    case Talisman(enumParam44):
                        var14 = enumParam44;
                    case BagItem(enumParam45):
                        var14 = enumParam45;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam46):
                        var14 = enumParam46;
                    case PreciousLoot(enumParam47):
                        var14 = enumParam47;
                    case Meta(enumParam48):
                        var14 = enumParam48;
                    case Perk(enumParam49):
                        var14 = enumParam49;
                    case Skin(enumParam50):
                        var14 = enumParam50;
                    case Head(enumParam51):
                        var14 = enumParam51;
                    case Aspect(enumParam52):
                        var14 = enumParam52;
                    case BossRushStatueUnlock(enumParam53):
                        var14 = enumParam53;
                }
                i._itemData = dataItem.byId.get(var14);
            }
            var31 = i._itemData;
            if (var31.group != 0 && var31.group != 1 && var31.group != 2 && var31.group != 3 || i.posID != posID) {
                continue;
            }
            return i;
        }
        return null;
    }

    public function getByPermanentId(permanentID: Int): tool.InventItem {
        for (i in this.items) {
            if (i.permanentId == permanentID) {
                return i;
            }
        }
        return null;
    }

    public function hasEmptyActiveSlot(): Bool {
        var nbActives2: Int = this.nbActives;
        for (i in 0...nbActives2) {
            if (this.getActiveOn(i) == null) {
                return true;
            }
        }
        return false;
    }

    public function needPlayerDecision(item: tool.InventItem): Bool {
        var var9: String = "";
        var var8: String = "";
        var var20: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind3: tool.InventItemKind;
        var var97: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind4: tool.InventItemKind;
        var var130: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind5: tool.InventItemKind;
        var doubleOk: Bool = item.authorizeDoublons();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(var7):
                var9 = var7;
                var8 = var7;
            case Active(var23):
                var9 = var23;
                var8 = var23;
            case Talisman(var24):
                var9 = var24;
                var8 = var24;
            case BagItem(var25):
                var9 = var25;
                var8 = var25;
            case __D_Passive:
                var8 = null;
            case Consumable(var27):
                var9 = var27;
                var8 = var27;
            case PreciousLoot(var28):
                var9 = var28;
                var8 = var28;
            case Meta(var29):
                var9 = var29;
                var8 = var29;
            case Perk(var30):
                var9 = var30;
                var8 = var30;
            case Skin(var31):
                var9 = var31;
                var8 = var31;
            case Head(var32):
                var9 = var32;
                var8 = var32;
            case Aspect(var33):
                var9 = var33;
                var8 = var33;
            case BossRushStatueUnlock(var34):
                var9 = var34;
                var8 = var34;
        }
        var hasItem: Bool = this.hasItemKindOrTransformed(var8, true);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind2: tool.InventItemKind = item.kind;
            switch (itemKind2) {
                case Weapon(enumParam165):
                    var9 = enumParam165;
                case Active(enumParam166):
                    var9 = enumParam166;
                case Talisman(enumParam167):
                    var9 = enumParam167;
                case BagItem(enumParam168):
                    var9 = enumParam168;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam169):
                    var9 = enumParam169;
                case PreciousLoot(enumParam170):
                    var9 = enumParam170;
                case Meta(enumParam171):
                    var9 = enumParam171;
                case Perk(enumParam172):
                    var9 = enumParam172;
                case Skin(enumParam173):
                    var9 = enumParam173;
                case Head(enumParam174):
                    var9 = enumParam174;
                case Aspect(enumParam175):
                    var9 = enumParam175;
                case BossRushStatueUnlock(enumParam176):
                    var9 = enumParam176;
            }
            item._itemData = dataItem.byId.get(var9);
        }
        if (item._itemData.group == 7 && this.hasTalisman()) {
            var kind2: tool.InventItemKind = this.getTalisman().kind;
            switch (kind2) {
                case Weapon(enumParam177):
                    var9 = enumParam177;
                case Active(enumParam178):
                    var9 = enumParam178;
                case Talisman(enumParam179):
                    var9 = enumParam179;
                case BagItem(enumParam180):
                    var9 = enumParam180;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam181):
                    var9 = enumParam181;
                case PreciousLoot(enumParam182):
                    var9 = enumParam182;
                case Meta(enumParam183):
                    var9 = enumParam183;
                case Perk(enumParam184):
                    var9 = enumParam184;
                case Skin(enumParam185):
                    var9 = enumParam185;
                case Head(enumParam186):
                    var9 = enumParam186;
                case Aspect(enumParam187):
                    var9 = enumParam187;
                case BossRushStatueUnlock(enumParam188):
                    var9 = enumParam188;
            }
            var20 = var9 != "PrisonerCloth";
        } else {
            var20 = false;
        }
        if (!var20) {
            if (item._itemData == null) {
                dataItem2 = Data.item;
                itemKind3 = item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam189):
                        var9 = enumParam189;
                    case Active(enumParam190):
                        var9 = enumParam190;
                    case Talisman(enumParam191):
                        var9 = enumParam191;
                    case BagItem(enumParam192):
                        var9 = enumParam192;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam193):
                        var9 = enumParam193;
                    case PreciousLoot(enumParam194):
                        var9 = enumParam194;
                    case Meta(enumParam195):
                        var9 = enumParam195;
                    case Perk(enumParam196):
                        var9 = enumParam196;
                    case Skin(enumParam197):
                        var9 = enumParam197;
                    case Head(enumParam198):
                        var9 = enumParam198;
                    case Aspect(enumParam199):
                        var9 = enumParam199;
                    case BossRushStatueUnlock(enumParam200):
                        var9 = enumParam200;
                }
                item._itemData = dataItem2.byId.get(var9);
            }
            var var88: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
            var97 = (var88.group == 0 || var88.group == 1 || var88.group == 2 || var88.group == 3) && (!this.hasEmptyActiveSlot() || !doubleOk && hasItem);
        } else {
            var97 = true;
        }
        if (!var97) {
            if (item._itemData == null) {
                dataItem3 = Data.item;
                itemKind4 = item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam201):
                        var9 = enumParam201;
                    case Active(enumParam202):
                        var9 = enumParam202;
                    case Talisman(enumParam203):
                        var9 = enumParam203;
                    case BagItem(enumParam204):
                        var9 = enumParam204;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam205):
                        var9 = enumParam205;
                    case PreciousLoot(enumParam206):
                        var9 = enumParam206;
                    case Meta(enumParam207):
                        var9 = enumParam207;
                    case Perk(enumParam208):
                        var9 = enumParam208;
                    case Skin(enumParam209):
                        var9 = enumParam209;
                    case Head(enumParam210):
                        var9 = enumParam210;
                    case Aspect(enumParam211):
                        var9 = enumParam211;
                    case BossRushStatueUnlock(enumParam212):
                        var9 = enumParam212;
                }
                item._itemData = dataItem3.byId.get(var9);
            }
            var var119: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
            var130 = (var119.group == 4 || var119.group == 5 || var119.group == 6) && (item.hasTag("DualWeaponBase") || item.hasTag("DualWeaponOffhand")) && !this.hasNoWeaponEquipped();
        } else {
            var130 = true;
        }
        if (!var130) {
            if (item._itemData == null) {
                dataItem4 = Data.item;
                itemKind5 = item.kind;
                switch (itemKind5) {
                    case Weapon(enumParam213):
                        var9 = enumParam213;
                    case Active(enumParam214):
                        var9 = enumParam214;
                    case Talisman(enumParam215):
                        var9 = enumParam215;
                    case BagItem(enumParam216):
                        var9 = enumParam216;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam217):
                        var9 = enumParam217;
                    case PreciousLoot(enumParam218):
                        var9 = enumParam218;
                    case Meta(enumParam219):
                        var9 = enumParam219;
                    case Perk(enumParam220):
                        var9 = enumParam220;
                    case Skin(enumParam221):
                        var9 = enumParam221;
                    case Head(enumParam222):
                        var9 = enumParam222;
                    case Aspect(enumParam223):
                        var9 = enumParam223;
                    case BossRushStatueUnlock(enumParam224):
                        var9 = enumParam224;
                }
                item._itemData = dataItem4.byId.get(var9);
            }
        } else {
            return true;
        }
        var var152: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        if (var152.group != 4 && var152.group != 5 && var152.group != 6) {
            return false;
        }
        if (this.hasEmptyWeaponSlot()) {
            return (!doubleOk ? hasItem : false);
        }
        return true;
    }

    public function onReload(): Void {
        var i: Int;
        var curItem: tool.InventItem;
        var curId: Int;
        var j: Int;
        var otherItem: tool.InventItem;
        var otherId: Int;
        var curPermId: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var19: String = "";
        if (pr.Game.ME != null) {
            i = 0;
            while (i < this.items.length) {
                curItem = this.items[i];
                curId = curItem.permanentId;
                j = i + 1;
                while (j < this.items.length) {
                    otherItem = this.items[j];
                    otherId = otherItem.permanentId;
                    if (curId == otherId) {
                        otherItem.permanentId = pr.Game.ME.data.getNextItemPermanentId();
                        curPermId = otherItem.permanentId;
                    }
                    j++;
                }
                i++;
            }
        }
        i = 0;
        while (i < this.items.length) {
            dataItem = Data.item;
            var kind2: tool.InventItemKind = this.items[i].kind;
            switch (kind2) {
                case Weapon(enumParam76):
                    var19 = enumParam76;
                case Active(enumParam77):
                    var19 = enumParam77;
                case Talisman(enumParam78):
                    var19 = enumParam78;
                case BagItem(enumParam79):
                    var19 = enumParam79;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam80):
                    var19 = enumParam80;
                case PreciousLoot(enumParam81):
                    var19 = enumParam81;
                case Meta(enumParam82):
                    var19 = enumParam82;
                case Perk(enumParam83):
                    var19 = enumParam83;
                case Skin(enumParam84):
                    var19 = enumParam84;
                case Head(enumParam85):
                    var19 = enumParam85;
                case Aspect(enumParam86):
                    var19 = enumParam86;
                case BossRushStatueUnlock(enumParam87):
                    var19 = enumParam87;
            }
            if (dataItem.byId.get(var19) != null) {
                var var54: tool.InventItem = this.items[i];
                if (!var54.hasTag("Deprecated")) {
                    i++;
                    continue;
                }
            }
            this.remove(this.items[i]);
        }
        for (i1 in this.items) {
            i1.onReload();
        }
    }

    public function getCLID(): Int {
        return tool.Inventory.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var items2: Array<tool.InventItem> = cast this.items;
        if (items2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var20: Int = items2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in items2) {
                __ctx.addKnownRef(var10);
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("items");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Inventory.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.nbWeapons = 99999;
        this.nbActives = 99999;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<tool.InventItem>;
        var e0: tool.InventItem;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var19 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<tool.InventItem>);
            var var30: Int = var19 - 1;
            for (var11 in 0...var30) {
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var8[var11] = e0;
            }
        }
        this.items = var8;
    }
}
