// This file has been completely decompiled.
package tool;

import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;

class InventItem implements hxbit.Serializable {
    public static var DEFAULT_TIER_IF_NULL: Int = 1;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.InventItem);

    public var kind: tool.InventItemKind;
    public var pairedItem: tool.InventItem;
    public var posID: Int;
    public var _itemLevel: Int;
    public var affixes: Array<String>;
    public var inactiveAffixes: Array<String>;
    public var ammo: Int;
    public var permanentId: Int;
    public var altItem: tool.InventItem;
    public var overridedMoneyValue: Null<Int>;
    public var _itemData: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public dynamic function getCountdown(): { var i: Int; @:optional var max: Null<Int>; } {
        return null;
    }

    public var __uid: Int;

    public function new(k: tool.InventItemKind) {
        var var19: Bool;
        var var17: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: Bool;
        var var85: Int;
        var var29: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var30: Bool;
        var var32: Int;
        var var31: Int;
        var var147: Int;
        var var35: Int = hxbit.Serializer.SEQ << 24;
        var var38: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var38;
        this.__uid = var35 | var38;
        this.kind = k;
        this._itemLevel = 1;
        this.posID = -1;
        this.affixes = ([] : Array<String>);
        this.inactiveAffixes = ([] : Array<String>);
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var19 = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam148):
                    var17 = enumParam148;
                case Active(enumParam149):
                    var17 = enumParam149;
                case Talisman(enumParam150):
                    var17 = enumParam150;
                case BagItem(enumParam151):
                    var17 = enumParam151;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam152):
                    var17 = enumParam152;
                case PreciousLoot(enumParam153):
                    var17 = enumParam153;
                case Meta(enumParam154):
                    var17 = enumParam154;
                case Perk(enumParam155):
                    var17 = enumParam155;
                case Skin(enumParam156):
                    var17 = enumParam156;
                case Head(enumParam157):
                    var17 = enumParam157;
                case Aspect(enumParam158):
                    var17 = enumParam158;
                case BossRushStatueUnlock(enumParam159):
                    var17 = enumParam159;
            }
            var19 = var17 != null;
        }
        if (var19) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam160):
                        var17 = enumParam160;
                    case Active(enumParam161):
                        var17 = enumParam161;
                    case Talisman(enumParam162):
                        var17 = enumParam162;
                    case BagItem(enumParam163):
                        var17 = enumParam163;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam164):
                        var17 = enumParam164;
                    case PreciousLoot(enumParam165):
                        var17 = enumParam165;
                    case Meta(enumParam166):
                        var17 = enumParam166;
                    case Perk(enumParam167):
                        var17 = enumParam167;
                    case Skin(enumParam168):
                        var17 = enumParam168;
                    case Head(enumParam169):
                        var17 = enumParam169;
                    case Aspect(enumParam170):
                        var17 = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        var17 = enumParam171;
                }
                this._itemData = dataItem.byId.get(var17);
            }
            var25 = this._itemData.commonProps.ammo != null;
        } else {
            var25 = false;
        }
        if (var25 && !this.hasTag("ManualAmmoRefill")) {
            var85 = this.getMaxAmmo();
        } else {
            var85 = 0;
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var29 = false;
        } else {
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam172):
                    var17 = enumParam172;
                case Active(enumParam173):
                    var17 = enumParam173;
                case Talisman(enumParam174):
                    var17 = enumParam174;
                case BagItem(enumParam175):
                    var17 = enumParam175;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam176):
                    var17 = enumParam176;
                case PreciousLoot(enumParam177):
                    var17 = enumParam177;
                case Meta(enumParam178):
                    var17 = enumParam178;
                case Perk(enumParam179):
                    var17 = enumParam179;
                case Skin(enumParam180):
                    var17 = enumParam180;
                case Head(enumParam181):
                    var17 = enumParam181;
                case Aspect(enumParam182):
                    var17 = enumParam182;
                case BossRushStatueUnlock(enumParam183):
                    var17 = enumParam183;
            }
            var29 = var17 != null;
        }
        if (var29) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam184):
                        var17 = enumParam184;
                    case Active(enumParam185):
                        var17 = enumParam185;
                    case Talisman(enumParam186):
                        var17 = enumParam186;
                    case BagItem(enumParam187):
                        var17 = enumParam187;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam188):
                        var17 = enumParam188;
                    case PreciousLoot(enumParam189):
                        var17 = enumParam189;
                    case Meta(enumParam190):
                        var17 = enumParam190;
                    case Perk(enumParam191):
                        var17 = enumParam191;
                    case Skin(enumParam192):
                        var17 = enumParam192;
                    case Head(enumParam193):
                        var17 = enumParam193;
                    case Aspect(enumParam194):
                        var17 = enumParam194;
                    case BossRushStatueUnlock(enumParam195):
                        var17 = enumParam195;
                }
                this._itemData = dataItem2.byId.get(var17);
            }
            var30 = this._itemData.commonProps.ammo != null;
        } else {
            var30 = false;
        }
        if (var30) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (var85 < 0) {
                var32 = 0;
            } else {
                if (maxAmmo < var85) {
                    var32 = maxAmmo;
                } else {
                    var32 = var85;
                }
            }
            var31 = var32;
        } else {
            var31 = var85;
        }
        this.ammo = var31;
        if (pr.Game.ME != null && pr.Game.ME.data != null) {
            var147 = pr.Game.ME.data.getNextItemPermanentId();
        } else {
            var147 = -1;
        }
        this.permanentId = var147;
    }

    public static function canBeUpgraded(i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return i.group == 0 || i.group == 1 || i.group == 3 || i.group == 4 || i.group == 5 || i.group == 6;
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

    public static function fromItem(k: String, iLevel: Null<Int>): tool.InventItem {
        var var11: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var19: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var173: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var21: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind5: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind6: tool.InventItemKind;
        var var236: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var23: Bool;
        var ik: tool.InventItemKind = null;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        if (inf == null) {
            throw "Invalid ItemKind: " + k;
        }
        if (inf.group != 0 && inf.group != 1 && inf.group != 2 && inf.group != 3) {
            if (inf.group == 8) {
                ik = tool.InventItemKind.BagItem(k);
            } else {
                if (inf.group == 10) {
                    ik = tool.InventItemKind.Consumable(k);
                } else {
                    if (inf.group == 11) {
                        ik = tool.InventItemKind.PreciousLoot(k);
                    } else {
                        if (inf.group != 4 && inf.group != 5 && inf.group != 6) {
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
                        } else {
                            ik = tool.InventItemKind.Weapon(k);
                        }
                    }
                }
            }
        } else {
            ik = tool.InventItemKind.Active(k);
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
            switch (iKind) {
                case Weapon(enumParam249):
                    var11 = enumParam249;
                case Active(enumParam250):
                    var11 = enumParam250;
                case Talisman(enumParam251):
                    var11 = enumParam251;
                case BagItem(enumParam252):
                    var11 = enumParam252;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam253):
                    var11 = enumParam253;
                case PreciousLoot(enumParam254):
                    var11 = enumParam254;
                case Meta(enumParam255):
                    var11 = enumParam255;
                case Perk(enumParam256):
                    var11 = enumParam256;
                case Skin(enumParam257):
                    var11 = enumParam257;
                case Head(enumParam258):
                    var11 = enumParam258;
                case Aspect(enumParam259):
                    var11 = enumParam259;
                case BossRushStatueUnlock(enumParam260):
                    var11 = enumParam260;
            }
            i._itemData = dataItem.byId.get(var11);
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam261):
                        var11 = enumParam261;
                    case Active(enumParam262):
                        var11 = enumParam262;
                    case Talisman(enumParam263):
                        var11 = enumParam263;
                    case BagItem(enumParam264):
                        var11 = enumParam264;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam265):
                        var11 = enumParam265;
                    case PreciousLoot(enumParam266):
                        var11 = enumParam266;
                    case Meta(enumParam267):
                        var11 = enumParam267;
                    case Perk(enumParam268):
                        var11 = enumParam268;
                    case Skin(enumParam269):
                        var11 = enumParam269;
                    case Head(enumParam270):
                        var11 = enumParam270;
                    case Aspect(enumParam271):
                        var11 = enumParam271;
                    case BossRushStatueUnlock(enumParam272):
                        var11 = enumParam272;
                }
                i._itemData = dataItem2.byId.get(var11);
            }
            var19 = i._itemData.tier2 != null;
        } else {
            var19 = true;
        }
        if (!var19) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam273):
                        var11 = enumParam273;
                    case Active(enumParam274):
                        var11 = enumParam274;
                    case Talisman(enumParam275):
                        var11 = enumParam275;
                    case BagItem(enumParam276):
                        var11 = enumParam276;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam277):
                        var11 = enumParam277;
                    case PreciousLoot(enumParam278):
                        var11 = enumParam278;
                    case Meta(enumParam279):
                        var11 = enumParam279;
                    case Perk(enumParam280):
                        var11 = enumParam280;
                    case Skin(enumParam281):
                        var11 = enumParam281;
                    case Head(enumParam282):
                        var11 = enumParam282;
                    case Aspect(enumParam283):
                        var11 = enumParam283;
                    case BossRushStatueUnlock(enumParam284):
                        var11 = enumParam284;
                }
                i._itemData = dataItem3.byId.get(var11);
            }
            var var144: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            if (var144.group != 0 && var144.group != 1 && var144.group != 2 && var144.group != 3) {
                if (i._itemData == null) {
                    dataItem4 = Data.item;
                    iKind4 = i.kind;
                    switch (iKind4) {
                        case Weapon(enumParam285):
                            var11 = enumParam285;
                        case Active(enumParam286):
                            var11 = enumParam286;
                        case Talisman(enumParam287):
                            var11 = enumParam287;
                        case BagItem(enumParam288):
                            var11 = enumParam288;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam289):
                            var11 = enumParam289;
                        case PreciousLoot(enumParam290):
                            var11 = enumParam290;
                        case Meta(enumParam291):
                            var11 = enumParam291;
                        case Perk(enumParam292):
                            var11 = enumParam292;
                        case Skin(enumParam293):
                            var11 = enumParam293;
                        case Head(enumParam294):
                            var11 = enumParam294;
                        case Aspect(enumParam295):
                            var11 = enumParam295;
                        case BossRushStatueUnlock(enumParam296):
                            var11 = enumParam296;
                    }
                    i._itemData = dataItem4.byId.get(var11);
                }
                var173 = i._itemData;
                var21 = var173.group == 4 || var173.group == 5 || var173.group == 6;
            } else {
                var21 = true;
            }
        } else {
            var21 = false;
        }
        if (var21 && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        if (i.hasTag("Unique")) {
            if (i._itemData == null) {
                dataItem5 = Data.item;
                iKind5 = i.kind;
                switch (iKind5) {
                    case Weapon(enumParam297):
                        var11 = enumParam297;
                    case Active(enumParam298):
                        var11 = enumParam298;
                    case Talisman(enumParam299):
                        var11 = enumParam299;
                    case BagItem(enumParam300):
                        var11 = enumParam300;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam301):
                        var11 = enumParam301;
                    case PreciousLoot(enumParam302):
                        var11 = enumParam302;
                    case Meta(enumParam303):
                        var11 = enumParam303;
                    case Perk(enumParam304):
                        var11 = enumParam304;
                    case Skin(enumParam305):
                        var11 = enumParam305;
                    case Head(enumParam306):
                        var11 = enumParam306;
                    case Aspect(enumParam307):
                        var11 = enumParam307;
                    case BossRushStatueUnlock(enumParam308):
                        var11 = enumParam308;
                }
                i._itemData = dataItem5.byId.get(var11);
            }
            var var206: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            if (var206.group != 0 && var206.group != 1 && var206.group != 2 && var206.group != 3) {
                if (i._itemData == null) {
                    dataItem6 = Data.item;
                    iKind6 = i.kind;
                    switch (iKind6) {
                        case Weapon(enumParam309):
                            var11 = enumParam309;
                        case Active(enumParam310):
                            var11 = enumParam310;
                        case Talisman(enumParam311):
                            var11 = enumParam311;
                        case BagItem(enumParam312):
                            var11 = enumParam312;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam313):
                            var11 = enumParam313;
                        case PreciousLoot(enumParam314):
                            var11 = enumParam314;
                        case Meta(enumParam315):
                            var11 = enumParam315;
                        case Perk(enumParam316):
                            var11 = enumParam316;
                        case Skin(enumParam317):
                            var11 = enumParam317;
                        case Head(enumParam318):
                            var11 = enumParam318;
                        case Aspect(enumParam319):
                            var11 = enumParam319;
                        case BossRushStatueUnlock(enumParam320):
                            var11 = enumParam320;
                    }
                    i._itemData = dataItem6.byId.get(var11);
                }
                var236 = i._itemData;
                var23 = var236.group == 4 || var236.group == 5 || var236.group == 6;
            } else {
                var23 = true;
            }
        } else {
            var23 = false;
        }
        if (var23 && i.canReceiveAffix("Unique")) {
            i.addAffix("Unique");
        }
        return i;
    }

    public function getRawItemLevel(): Int {
        return this._itemLevel;
    }

    public function getAdjustedItemLevel(): Int {
        var hero: en.Hero;
        var var14: Int;
        if (pr.Game.ME != null) {
            hero = pr.Game.ME.hero;
        } else {
            hero = null;
        }
        var isRichter: Bool = hero != null && Std.is(hero, en.hero.Richter);
        var var6: Int = this._itemLevel;
        if (this.hasAffix("Legendary") && !isRichter) {
            var14 = Std.int(cast 6);
        } else {
            var14 = this.getUpgradeLevel() * Std.int(cast 2);
        }
        return var6 + var14;
    }

    public function setItemLevel(v: Int): Int {
        this._itemLevel = v;
        return v;
    }

    public function onReload(): Void {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var k: String = null;
        for (k_it in this.affixes.copy()) {
            k = k_it;
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            if (dataAffix.byId.get(k) == null) {
                this.affixes.remove(k);
            }
        }
        for (k in this.inactiveAffixes.copy()) {
            dataAffix2 = Data.affix;
            byId3 = dataAffix2.byId;
            if (dataAffix2.byId.get(k) == null) {
                this.inactiveAffixes.remove(k);
            }
        }
    }

    public function clone(keepPermanentId: Bool, newItemKind: String): tool.InventItem {
        var dataKind: String;
        var var11: String = "";
        var var20: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var19: String = "";
        var var26: Bool;
        var var30: Int;
        var var29: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var118: Array<{ var affix: String; }>;
        var var129: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var var154: Array<{ var affix: String; }>;
        var var168: Bool;
        var k: tool.InventItemKind = this.kind;
        var ni: tool.InventItem = null;
        if (newItemKind != null) {
            ni = tool.InventItem.fromItem(newItemKind, null);
            k = ni.kind;
            var niKind: tool.InventItemKind = ni.kind;
            switch (niKind) {
                case Weapon(enumParam180):
                    dataKind = enumParam180;
                    var11 = enumParam180;
                case Active(enumParam181):
                    dataKind = enumParam181;
                    var11 = enumParam181;
                case Talisman(enumParam182):
                    dataKind = enumParam182;
                    var11 = enumParam182;
                case BagItem(enumParam183):
                    dataKind = enumParam183;
                    var11 = enumParam183;
                case __D_Passive:
                    dataKind = null;
                case Consumable(enumParam184):
                    dataKind = enumParam184;
                    var11 = enumParam184;
                case PreciousLoot(enumParam185):
                    dataKind = enumParam185;
                    var11 = enumParam185;
                case Meta(enumParam186):
                    dataKind = enumParam186;
                    var11 = enumParam186;
                case Perk(enumParam187):
                    dataKind = enumParam187;
                    var11 = enumParam187;
                case Skin(enumParam188):
                    dataKind = enumParam188;
                    var11 = enumParam188;
                case Head(enumParam189):
                    dataKind = enumParam189;
                    var11 = enumParam189;
                case Aspect(enumParam190):
                    dataKind = enumParam190;
                    var11 = enumParam190;
                case BossRushStatueUnlock(enumParam191):
                    dataKind = enumParam191;
                    var11 = enumParam191;
            }
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam192):
                    dataKind = enumParam192;
                    var11 = enumParam192;
                case Active(enumParam193):
                    dataKind = enumParam193;
                    var11 = enumParam193;
                case Talisman(enumParam194):
                    dataKind = enumParam194;
                    var11 = enumParam194;
                case BagItem(enumParam195):
                    dataKind = enumParam195;
                    var11 = enumParam195;
                case __D_Passive:
                    dataKind = null;
                case Consumable(enumParam196):
                    dataKind = enumParam196;
                    var11 = enumParam196;
                case PreciousLoot(enumParam197):
                    dataKind = enumParam197;
                    var11 = enumParam197;
                case Meta(enumParam198):
                    dataKind = enumParam198;
                    var11 = enumParam198;
                case Perk(enumParam199):
                    dataKind = enumParam199;
                    var11 = enumParam199;
                case Skin(enumParam200):
                    dataKind = enumParam200;
                    var11 = enumParam200;
                case Head(enumParam201):
                    dataKind = enumParam201;
                    var11 = enumParam201;
                case Aspect(enumParam202):
                    dataKind = enumParam202;
                    var11 = enumParam202;
                case BossRushStatueUnlock(enumParam203):
                    dataKind = enumParam203;
                    var11 = enumParam203;
            }
        }
        var i: tool.InventItem = new tool.InventItem(k);
        if (keepPermanentId) {
            i.permanentId = this.permanentId;
        }
        i.posID = this.posID;
        i.setItemLevel(this._itemLevel);
        var ammo2: Int = this.ammo;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var20 = false;
        } else {
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam204):
                    var11 = enumParam204;
                case Active(enumParam205):
                    var11 = enumParam205;
                case Talisman(enumParam206):
                    var11 = enumParam206;
                case BagItem(enumParam207):
                    var11 = enumParam207;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam208):
                    var11 = enumParam208;
                case PreciousLoot(enumParam209):
                    var11 = enumParam209;
                case Meta(enumParam210):
                    var11 = enumParam210;
                case Perk(enumParam211):
                    var11 = enumParam211;
                case Skin(enumParam212):
                    var11 = enumParam212;
                case Head(enumParam213):
                    var11 = enumParam213;
                case Aspect(enumParam214):
                    var11 = enumParam214;
                case BossRushStatueUnlock(enumParam215):
                    var11 = enumParam215;
            }
            var20 = var11 != null;
        }
        if (var20) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(var68):
                        var19 = var68;
                        var11 = var68;
                    case Active(var69):
                        var19 = var69;
                        var11 = var69;
                    case Talisman(var70):
                        var19 = var70;
                        var11 = var70;
                    case BagItem(var71):
                        var19 = var71;
                        var11 = var71;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(var73):
                        var19 = var73;
                        var11 = var73;
                    case PreciousLoot(var74):
                        var19 = var74;
                        var11 = var74;
                    case Meta(var75):
                        var19 = var75;
                        var11 = var75;
                    case Perk(var76):
                        var19 = var76;
                        var11 = var76;
                    case Skin(var77):
                        var19 = var77;
                        var11 = var77;
                    case Head(var78):
                        var19 = var78;
                        var11 = var78;
                    case Aspect(var79):
                        var19 = var79;
                        var11 = var79;
                    case BossRushStatueUnlock(var80):
                        var19 = var80;
                        var11 = var80;
                }
                i._itemData = dataItem.byId.get(var11);
            }
            var26 = i._itemData.commonProps.ammo != null;
        } else {
            var26 = false;
        }
        if (var26) {
            var maxAmmo: Int = i.getMaxAmmo();
            if (ammo2 < 0) {
                var30 = 0;
            } else {
                if (maxAmmo < ammo2) {
                    var30 = maxAmmo;
                } else {
                    var30 = ammo2;
                }
            }
            var29 = var30;
        } else {
            var29 = ammo2;
        }
        i.ammo = var29;
        if (ni != null && ni.hasAffix("Unique")) {
            i.addAffix("Unique");
        }
        var allAffixes: Array<String> = cast this.affixes.concat(cast this.inactiveAffixes);
        for (a in allAffixes) {
            if (!i.canReceiveAffix(a)) {
                if (this.hasAffix("Legendary")) {
                    if (this._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = this.kind;
                        switch (kind3) {
                            case Weapon(enumParam216):
                                var19 = enumParam216;
                            case Active(enumParam217):
                                var19 = enumParam217;
                            case Talisman(enumParam218):
                                var19 = enumParam218;
                            case BagItem(enumParam219):
                                var19 = enumParam219;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam220):
                                var19 = enumParam220;
                            case PreciousLoot(enumParam221):
                                var19 = enumParam221;
                            case Meta(enumParam222):
                                var19 = enumParam222;
                            case Perk(enumParam223):
                                var19 = enumParam223;
                            case Skin(enumParam224):
                                var19 = enumParam224;
                            case Head(enumParam225):
                                var19 = enumParam225;
                            case Aspect(enumParam226):
                                var19 = enumParam226;
                            case BossRushStatueUnlock(enumParam227):
                                var19 = enumParam227;
                        }
                        this._itemData = dataItem2.byId.get(var19);
                    }
                    var118 = ([] : Array<{ var affix: String; }>);
                    for (var38 in this._itemData.legendAffixes) {
                        var19 = a;
                        if (var38.affix == a) {
                            var118.push(var38);
                        }
                    }
                    var129 = var118.length > 0;
                } else {
                    var129 = false;
                }
                if (var129) {
                    if (i._itemData == null) {
                        dataItem3 = Data.item;
                        iKind3 = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam228):
                                var19 = enumParam228;
                            case Active(enumParam229):
                                var19 = enumParam229;
                            case Talisman(enumParam230):
                                var19 = enumParam230;
                            case BagItem(enumParam231):
                                var19 = enumParam231;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam232):
                                var19 = enumParam232;
                            case PreciousLoot(enumParam233):
                                var19 = enumParam233;
                            case Meta(enumParam234):
                                var19 = enumParam234;
                            case Perk(enumParam235):
                                var19 = enumParam235;
                            case Skin(enumParam236):
                                var19 = enumParam236;
                            case Head(enumParam237):
                                var19 = enumParam237;
                            case Aspect(enumParam238):
                                var19 = enumParam238;
                            case BossRushStatueUnlock(enumParam239):
                                var19 = enumParam239;
                        }
                        i._itemData = dataItem3.byId.get(var19);
                    }
                    var154 = ([] : Array<{ var affix: String; }>);
                    for (var160 in i._itemData.legendAffixes) {
                        var19 = a;
                        if (var160.affix == a) {
                            var154.push(var160);
                        }
                    }
                    var168 = var154.length > 0;
                } else {
                    var168 = false;
                }
            } else {
                var168 = true;
            }
            if (var168) {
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        if (this.hasTag("DualWeaponBase")) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind2 = this.kind;
                switch (kind2) {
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
                this._itemData = dataItem.byId.get(var8);
            }
        } else {
            return null;
        }
        var otherItem: tool.InventItem = tool.InventItem.fromItem(this._itemData.commonProps.item, null);
        this.setPairedItem(otherItem);
        otherItem.setPairedItem(this);
        return otherItem;
    }

    public function getAffixSimilarityRatio(i: tool.InventItem): Float {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: Dynamic;
        var total: Int = 0;
        var ident: Int = 0;
        for (k in this.affixes) {
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            get2 = dataAffix.byId.get(k);
            if ((cast get2 : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).group != 2 && (cast Data.affix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).group != 3) {
                continue;
            }
            if (i.hasAffix(k)) {
                ident++;
            }
            total++;
        }
        var var29: Float = ident / total;
        var r: Float = (var29 < 0.0 ? 0.0 : (var29 > 1.0 ? 1.0 : var29));
        return r;
    }

    public function getRandomTierAffixCount(): Int {
        var var7: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam40):
                    var7 = enumParam40;
                case Active(enumParam41):
                    var7 = enumParam41;
                case Talisman(enumParam42):
                    var7 = enumParam42;
                case BagItem(enumParam43):
                    var7 = enumParam43;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam44):
                    var7 = enumParam44;
                case PreciousLoot(enumParam45):
                    var7 = enumParam45;
                case Meta(enumParam46):
                    var7 = enumParam46;
                case Perk(enumParam47):
                    var7 = enumParam47;
                case Skin(enumParam48):
                    var7 = enumParam48;
                case Head(enumParam49):
                    var7 = enumParam49;
                case Aspect(enumParam50):
                    var7 = enumParam50;
                case BossRushStatueUnlock(enumParam51):
                    var7 = enumParam51;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        if (this._itemData.group != 7) {
            return 0;
        }
        if (this.getAdjustedItemLevel() <= 1) {
            return 0;
        }
        var var35: Float = this.getAdjustedItemLevel() / 3.0;
        if (var35 >= 0.0) {
            return Std.int(var35);
        }
        var var37: Int = Std.int(var35);
        return (var35 == var37 ? var37 : var37 - 1);
    }

    public function getMiscAffixCount(): Int {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        if (this.getAdjustedItemLevel() <= 1) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind2 = this.kind;
                switch (kind2) {
                    case Weapon(enumParam42):
                        var8 = enumParam42;
                    case Active(enumParam43):
                        var8 = enumParam43;
                    case Talisman(enumParam44):
                        var8 = enumParam44;
                    case BagItem(enumParam45):
                        var8 = enumParam45;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam46):
                        var8 = enumParam46;
                    case PreciousLoot(enumParam47):
                        var8 = enumParam47;
                    case Meta(enumParam48):
                        var8 = enumParam48;
                    case Perk(enumParam49):
                        var8 = enumParam49;
                    case Skin(enumParam50):
                        var8 = enumParam50;
                    case Head(enumParam51):
                        var8 = enumParam51;
                    case Aspect(enumParam52):
                        var8 = enumParam52;
                    case BossRushStatueUnlock(enumParam53):
                        var8 = enumParam53;
                }
                this._itemData = dataItem.byId.get(var8);
            }
            return (this._itemData.group == 7 ? 1 : 0);
        }
        var var37: Float = (this.getAdjustedItemLevel() + 1) / 3.0;
        if (var37 >= 0.0) {
            return Std.int(var37);
        }
        var var39: Int = Std.int(var37);
        return (var37 == var39 ? var39 : var39 - 1);
    }

    public function getStatBonusCount(): Int {
        var var7: String = "";
        var var53: Int;
        var var54: Int;
        var var64: Int;
        var var65: Int;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam69):
                    var7 = enumParam69;
                case Active(enumParam70):
                    var7 = enumParam70;
                case Talisman(enumParam71):
                    var7 = enumParam71;
                case BagItem(enumParam72):
                    var7 = enumParam72;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam73):
                    var7 = enumParam73;
                case PreciousLoot(enumParam74):
                    var7 = enumParam74;
                case Meta(enumParam75):
                    var7 = enumParam75;
                case Perk(enumParam76):
                    var7 = enumParam76;
                case Skin(enumParam77):
                    var7 = enumParam77;
                case Head(enumParam78):
                    var7 = enumParam78;
                case Aspect(enumParam79):
                    var7 = enumParam79;
                case BossRushStatueUnlock(enumParam80):
                    var7 = enumParam80;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        if (this._itemData.group == 7) {
            if (this.getAdjustedItemLevel() <= 1) {
                return 0;
            }
            var var39: Float = (this.getAdjustedItemLevel() - 1) / 3.0;
            if (var39 >= 0.0) {
                return Std.int(var39);
            }
            var var41: Int = Std.int(var39);
            return (var39 == var41 ? var41 : var41 - 1);
        }
        if (this.getAdjustedItemLevel() <= 1) {
            return 0;
        }
        var var50: Float = this.getAdjustedItemLevel() / 3.0;
        if (var50 >= 0.0) {
            var53 = Std.int(var50);
        } else {
            var54 = Std.int(var50);
            var53 = (var50 == var54 ? var54 : var54 - 1);
        }
        var var62: Float = (this.getAdjustedItemLevel() - 1) / 3.0;
        if (var62 >= 0.0) {
            var64 = Std.int(var62);
        } else {
            var65 = Std.int(var62);
            var64 = (var62 == var65 ? var65 : var65 - 1);
        }
        return var53 + var64;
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
        var var7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var12: Array<Float>;
        var var13: Int;
        if (pr.Game.ME.isTraining()) {
            return 0;
        }
        if (pr.Game.ME.isBossRush()) {
            return Std.int(cast 200);
        }
        var round: Int = Std.int(cast 10);
        if (Data.truelle == null) {
            var7 = null;
        } else {
            var7 = Data.truelle.byId.get("ForgeRerollCost");
        }
        if (var7 == null) {
            var12 = null;
        } else {
            var12 = var7.value0;
        }
        if (this.hasAffix("Legendary")) {
            var13 = 4;
        } else {
            var13 = this.getUpgradeLevel();
        }
        var ratio: Float = var12[var13];
        var var40: Int = 0;
        var affixesLength: Int = this.affixes.length;
        for (var18 in 0...affixesLength) {
            if (this.affixes[var18] == "Rerolled") {
                var40++;
            }
        }
        var count: Int = 1 + var40;
        var defaultPriceWithoutAffixes: Int = this.getDefaultPriceWithoutAffixes();
        var var48: Float = Math.log(1.0 + count * ratio);
        return Math.floor(defaultPriceWithoutAffixes * var48 / round) * round;
    }

    public function getForgeRefineCost(): Int {
        var var8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var14: Array<Float>;
        if (pr.Game.ME.isTraining()) {
            return 0;
        }
        if (pr.Game.ME.isBossRush()) {
            return Std.int(cast 800);
        }
        var round: Int = Std.int(cast 10);
        var defaultPriceWithAffixes: Int = this.getDefaultPriceWithAffixes();
        if (Data.truelle == null) {
            var8 = null;
        } else {
            var8 = Data.truelle.byId.get("ForgeRefineCost");
        }
        var var27: Float = defaultPriceWithAffixes;
        if (var8 == null) {
            var14 = null;
        } else {
            var14 = var8.value0;
        }
        return Math.floor(var27 * var14[this.getUpgradeLevel()] / round) * round;
    }

    public function getUpgradeLevel(): Int {
        var var2: Int = 0;
        var affixesLength: Int = this.affixes.length;
        for (var6 in 0...affixesLength) {
            if (this.affixes[var6] == "QualityUp") {
                var2++;
            }
        }
        return var2;
    }

    public function getDamageReduction(): Float {
        var var11: String = "";
        if (!this.hasDamageReduction()) {
            return 0.0;
        }
        var statBonusCount: Int = this.getStatBonusCount();
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam32):
                    var11 = enumParam32;
                case Active(enumParam33):
                    var11 = enumParam33;
                case Talisman(enumParam34):
                    var11 = enumParam34;
                case BagItem(enumParam35):
                    var11 = enumParam35;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam36):
                    var11 = enumParam36;
                case PreciousLoot(enumParam37):
                    var11 = enumParam37;
                case Meta(enumParam38):
                    var11 = enumParam38;
                case Perk(enumParam39):
                    var11 = enumParam39;
                case Skin(enumParam40):
                    var11 = enumParam40;
                case Head(enumParam41):
                    var11 = enumParam41;
                case Aspect(enumParam42):
                    var11 = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    var11 = enumParam43;
            }
            this._itemData = dataItem.byId.get(var11);
        }
        return statBonusCount * (this._itemData.group == 7 ? 0.05 : 0.01);
    }

    public function hasLevels(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        if (!this.hasDamageBonus() && !this.hasDamageReduction()) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind2 = this.kind;
                switch (kind2) {
                    case Weapon(enumParam28):
                        var8 = enumParam28;
                    case Active(enumParam29):
                        var8 = enumParam29;
                    case Talisman(enumParam30):
                        var8 = enumParam30;
                    case BagItem(enumParam31):
                        var8 = enumParam31;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam32):
                        var8 = enumParam32;
                    case PreciousLoot(enumParam33):
                        var8 = enumParam33;
                    case Meta(enumParam34):
                        var8 = enumParam34;
                    case Perk(enumParam35):
                        var8 = enumParam35;
                    case Skin(enumParam36):
                        var8 = enumParam36;
                    case Head(enumParam37):
                        var8 = enumParam37;
                    case Aspect(enumParam38):
                        var8 = enumParam38;
                    case BossRushStatueUnlock(enumParam39):
                        var8 = enumParam39;
                }
                this._itemData = dataItem.byId.get(var8);
            }
        } else {
            return true;
        }
        return tool.InventItem.canBeUpgraded(this._itemData);
    }

    public function hasDamageBonus(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var13: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (!this.hasAffix("DefensiveItem") && !this.hasTag("NoDamage") && !this.hasTag("NegligibleDamage")) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind2 = this.kind;
                switch (kind2) {
                    case Weapon(enumParam94):
                        var8 = enumParam94;
                    case Active(enumParam95):
                        var8 = enumParam95;
                    case Talisman(enumParam96):
                        var8 = enumParam96;
                    case BagItem(enumParam97):
                        var8 = enumParam97;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam98):
                        var8 = enumParam98;
                    case PreciousLoot(enumParam99):
                        var8 = enumParam99;
                    case Meta(enumParam100):
                        var8 = enumParam100;
                    case Perk(enumParam101):
                        var8 = enumParam101;
                    case Skin(enumParam102):
                        var8 = enumParam102;
                    case Head(enumParam103):
                        var8 = enumParam103;
                    case Aspect(enumParam104):
                        var8 = enumParam104;
                    case BossRushStatueUnlock(enumParam105):
                        var8 = enumParam105;
                }
                this._itemData = dataItem.byId.get(var8);
            }
        } else {
            return false;
        }
        var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var32.group != 4 && var32.group != 5 && var32.group != 6) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam106):
                        var8 = enumParam106;
                    case Active(enumParam107):
                        var8 = enumParam107;
                    case Talisman(enumParam108):
                        var8 = enumParam108;
                    case BagItem(enumParam109):
                        var8 = enumParam109;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam110):
                        var8 = enumParam110;
                    case PreciousLoot(enumParam111):
                        var8 = enumParam111;
                    case Meta(enumParam112):
                        var8 = enumParam112;
                    case Perk(enumParam113):
                        var8 = enumParam113;
                    case Skin(enumParam114):
                        var8 = enumParam114;
                    case Head(enumParam115):
                        var8 = enumParam115;
                    case Aspect(enumParam116):
                        var8 = enumParam116;
                    case BossRushStatueUnlock(enumParam117):
                        var8 = enumParam117;
                }
                this._itemData = dataItem2.byId.get(var8);
            }
            var var58: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var13 = var58.group == 0 || var58.group == 1 || var58.group == 2 || var58.group == 3;
        } else {
            var13 = true;
        }
        if (!var13) {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam118):
                        var8 = enumParam118;
                    case Active(enumParam119):
                        var8 = enumParam119;
                    case Talisman(enumParam120):
                        var8 = enumParam120;
                    case BagItem(enumParam121):
                        var8 = enumParam121;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam122):
                        var8 = enumParam122;
                    case PreciousLoot(enumParam123):
                        var8 = enumParam123;
                    case Meta(enumParam124):
                        var8 = enumParam124;
                    case Perk(enumParam125):
                        var8 = enumParam125;
                    case Skin(enumParam126):
                        var8 = enumParam126;
                    case Head(enumParam127):
                        var8 = enumParam127;
                    case Aspect(enumParam128):
                        var8 = enumParam128;
                    case BossRushStatueUnlock(enumParam129):
                        var8 = enumParam129;
                }
                this._itemData = dataItem3.byId.get(var8);
            }
        } else {
            return true;
        }
        return this._itemData.group == 7;
    }

    public function hasDamageReduction(): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var13: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (!this.hasAffix("DefensiveItem")) {
            if (!this.hasDamageBonus()) {
                if (this._itemData == null) {
                    dataItem = Data.item;
                    kind2 = this.kind;
                    switch (kind2) {
                        case Weapon(enumParam92):
                            var8 = enumParam92;
                        case Active(enumParam93):
                            var8 = enumParam93;
                        case Talisman(enumParam94):
                            var8 = enumParam94;
                        case BagItem(enumParam95):
                            var8 = enumParam95;
                        case __D_Passive:
                            var8 = null;
                        case Consumable(enumParam96):
                            var8 = enumParam96;
                        case PreciousLoot(enumParam97):
                            var8 = enumParam97;
                        case Meta(enumParam98):
                            var8 = enumParam98;
                        case Perk(enumParam99):
                            var8 = enumParam99;
                        case Skin(enumParam100):
                            var8 = enumParam100;
                        case Head(enumParam101):
                            var8 = enumParam101;
                        case Aspect(enumParam102):
                            var8 = enumParam102;
                        case BossRushStatueUnlock(enumParam103):
                            var8 = enumParam103;
                    }
                    this._itemData = dataItem.byId.get(var8);
                }
            } else {
                return false;
            }
            var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            if (var29.group != 4 && var29.group != 5 && var29.group != 6) {
                if (this._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = this.kind;
                    switch (kind3) {
                        case Weapon(enumParam104):
                            var8 = enumParam104;
                        case Active(enumParam105):
                            var8 = enumParam105;
                        case Talisman(enumParam106):
                            var8 = enumParam106;
                        case BagItem(enumParam107):
                            var8 = enumParam107;
                        case __D_Passive:
                            var8 = null;
                        case Consumable(enumParam108):
                            var8 = enumParam108;
                        case PreciousLoot(enumParam109):
                            var8 = enumParam109;
                        case Meta(enumParam110):
                            var8 = enumParam110;
                        case Perk(enumParam111):
                            var8 = enumParam111;
                        case Skin(enumParam112):
                            var8 = enumParam112;
                        case Head(enumParam113):
                            var8 = enumParam113;
                        case Aspect(enumParam114):
                            var8 = enumParam114;
                        case BossRushStatueUnlock(enumParam115):
                            var8 = enumParam115;
                    }
                    this._itemData = dataItem2.byId.get(var8);
                }
                var55 = this._itemData;
                var13 = var55.group == 0 || var55.group == 1 || var55.group == 2 || var55.group == 3;
            } else {
                var13 = true;
            }
            if (!var13) {
                if (this._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = this.kind;
                    switch (kind4) {
                        case Weapon(enumParam116):
                            var8 = enumParam116;
                        case Active(enumParam117):
                            var8 = enumParam117;
                        case Talisman(enumParam118):
                            var8 = enumParam118;
                        case BagItem(enumParam119):
                            var8 = enumParam119;
                        case __D_Passive:
                            var8 = null;
                        case Consumable(enumParam120):
                            var8 = enumParam120;
                        case PreciousLoot(enumParam121):
                            var8 = enumParam121;
                        case Meta(enumParam122):
                            var8 = enumParam122;
                        case Perk(enumParam123):
                            var8 = enumParam123;
                        case Skin(enumParam124):
                            var8 = enumParam124;
                        case Head(enumParam125):
                            var8 = enumParam125;
                        case Aspect(enumParam126):
                            var8 = enumParam126;
                        case BossRushStatueUnlock(enumParam127):
                            var8 = enumParam127;
                    }
                    this._itemData = dataItem3.byId.get(var8);
                }
            } else {
                return true;
            }
            return this._itemData.group == 7;
        }
        return true;
    }

    public function refillAmmo(): Void {
        var var13: Bool;
        var var11: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var19: Bool;
        var var24: Int;
        var var23: Int;
        var maxAmmo: Int = this.getMaxAmmo();
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var13 = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam65):
                    var11 = enumParam65;
                case Active(enumParam66):
                    var11 = enumParam66;
                case Talisman(enumParam67):
                    var11 = enumParam67;
                case BagItem(enumParam68):
                    var11 = enumParam68;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam69):
                    var11 = enumParam69;
                case PreciousLoot(enumParam70):
                    var11 = enumParam70;
                case Meta(enumParam71):
                    var11 = enumParam71;
                case Perk(enumParam72):
                    var11 = enumParam72;
                case Skin(enumParam73):
                    var11 = enumParam73;
                case Head(enumParam74):
                    var11 = enumParam74;
                case Aspect(enumParam75):
                    var11 = enumParam75;
                case BossRushStatueUnlock(enumParam76):
                    var11 = enumParam76;
            }
            var13 = var11 != null;
        }
        if (var13) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam77):
                        var11 = enumParam77;
                    case Active(enumParam78):
                        var11 = enumParam78;
                    case Talisman(enumParam79):
                        var11 = enumParam79;
                    case BagItem(enumParam80):
                        var11 = enumParam80;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam81):
                        var11 = enumParam81;
                    case PreciousLoot(enumParam82):
                        var11 = enumParam82;
                    case Meta(enumParam83):
                        var11 = enumParam83;
                    case Perk(enumParam84):
                        var11 = enumParam84;
                    case Skin(enumParam85):
                        var11 = enumParam85;
                    case Head(enumParam86):
                        var11 = enumParam86;
                    case Aspect(enumParam87):
                        var11 = enumParam87;
                    case BossRushStatueUnlock(enumParam88):
                        var11 = enumParam88;
                }
                this._itemData = dataItem.byId.get(var11);
            }
            var19 = this._itemData.commonProps.ammo != null;
        } else {
            var19 = false;
        }
        if (var19) {
            var maxAmmo2: Int = this.getMaxAmmo();
            if (maxAmmo < 0) {
                var24 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    var24 = maxAmmo2;
                } else {
                    var24 = maxAmmo;
                }
            }
            var23 = var24;
        } else {
            var23 = maxAmmo;
        }
        this.ammo = var23;
        HUD.ME.updateAmmo(this);
    }

    public function getMaxAmmo(): Int {
        var var11: Bool;
        var var9: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var17: Bool;
        var var21: en.Hero;
        var var105: en.Hero;
        var var115: Null<Int>;
        var var128: en.Hero;
        var var133: en.Hero;
        var var137: Int;
        var var147: Null<Int>;
        var var161: Null<Int>;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var11 = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam169):
                    var9 = enumParam169;
                case Active(enumParam170):
                    var9 = enumParam170;
                case Talisman(enumParam171):
                    var9 = enumParam171;
                case BagItem(enumParam172):
                    var9 = enumParam172;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam173):
                    var9 = enumParam173;
                case PreciousLoot(enumParam174):
                    var9 = enumParam174;
                case Meta(enumParam175):
                    var9 = enumParam175;
                case Perk(enumParam176):
                    var9 = enumParam176;
                case Skin(enumParam177):
                    var9 = enumParam177;
                case Head(enumParam178):
                    var9 = enumParam178;
                case Aspect(enumParam179):
                    var9 = enumParam179;
                case BossRushStatueUnlock(enumParam180):
                    var9 = enumParam180;
            }
            var11 = var9 != null;
        }
        if (var11) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam181):
                        var9 = enumParam181;
                    case Active(enumParam182):
                        var9 = enumParam182;
                    case Talisman(enumParam183):
                        var9 = enumParam183;
                    case BagItem(enumParam184):
                        var9 = enumParam184;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam185):
                        var9 = enumParam185;
                    case PreciousLoot(enumParam186):
                        var9 = enumParam186;
                    case Meta(enumParam187):
                        var9 = enumParam187;
                    case Perk(enumParam188):
                        var9 = enumParam188;
                    case Skin(enumParam189):
                        var9 = enumParam189;
                    case Head(enumParam190):
                        var9 = enumParam190;
                    case Aspect(enumParam191):
                        var9 = enumParam191;
                    case BossRushStatueUnlock(enumParam192):
                        var9 = enumParam192;
                }
                this._itemData = dataItem.byId.get(var9);
            }
            var17 = this._itemData.commonProps.ammo != null;
        } else {
            var17 = false;
        }
        if (!var17) {
            return 0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam193):
                    var9 = enumParam193;
                case Active(enumParam194):
                    var9 = enumParam194;
                case Talisman(enumParam195):
                    var9 = enumParam195;
                case BagItem(enumParam196):
                    var9 = enumParam196;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam197):
                    var9 = enumParam197;
                case PreciousLoot(enumParam198):
                    var9 = enumParam198;
                case Meta(enumParam199):
                    var9 = enumParam199;
                case Perk(enumParam200):
                    var9 = enumParam200;
                case Skin(enumParam201):
                    var9 = enumParam201;
                case Head(enumParam202):
                    var9 = enumParam202;
                case Aspect(enumParam203):
                    var9 = enumParam203;
                case BossRushStatueUnlock(enumParam204):
                    var9 = enumParam204;
            }
            this._itemData = dataItem2.byId.get(var9);
        }
        var commonPropsAmmo: Int = cast(this._itemData.commonProps.ammo, Int);
        if (this.hasTag("LimitedAmmo") && !this.hasTag("NoAmmoPerk") && !this.hasTag("VeryFewAmmo")) {
            if (pr.Game.ME != null) {
                var21 = pr.Game.ME.hero;
            } else {
                var21 = null;
            }
            if (var21 != null) {
                if (pr.Game.ME != null) {
                    var105 = pr.Game.ME.hero;
                } else {
                    var105 = null;
                }
                if (var105.inventory.hasItem("P_Ammo")) {
                    var115 = (cast Data.item.byId.get("P_Ammo") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.power;
                } else {
                    var115 = 1;
                }
            } else {
                var115 = 1;
            }
        } else {
            var115 = 1;
        }
        var var117: Int = commonPropsAmmo * cast(var115, Int);
        if (this.hasTag("LimitedAmmo") && !this.hasTag("NoAmmoPerk") && this.hasTag("VeryFewAmmo")) {
            if (pr.Game.ME != null) {
                var128 = pr.Game.ME.hero;
            } else {
                var128 = null;
            }
            if (var128 != null) {
                if (pr.Game.ME != null) {
                    var133 = pr.Game.ME.hero;
                } else {
                    var133 = null;
                }
                var137 = (var133.inventory.hasItem("P_Ammo") ? 1 : 0);
            } else {
                var137 = 0;
            }
        } else {
            var137 = 0;
        }
        var var138: Int = var117 + var137;
        if (this.hasAffix("ExtraAmmo")) {
            var147 = (cast Data.affix.byId.get("ExtraAmmo") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.power;
        } else {
            var147 = 0;
        }
        var var150: Int = var138 + cast(var147, Int);
        if (this.hasAffix("ExtraAmmoFew")) {
            var161 = (cast Data.affix.byId.get("ExtraAmmoFew") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.power;
        } else {
            var161 = 0;
        }
        var var27: Float = var150 + cast(var161, Int);
        return Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0)));
    }

    public function restoreAmmoOnReload(level_: pr.Level): Void {
        var var13: Bool;
        var var11: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var19: Bool;
        var var31: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var32: Bool;
        var var127: Int;
        var var128: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var13 = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam130):
                    var11 = enumParam130;
                case Active(enumParam131):
                    var11 = enumParam131;
                case Talisman(enumParam132):
                    var11 = enumParam132;
                case BagItem(enumParam133):
                    var11 = enumParam133;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam134):
                    var11 = enumParam134;
                case PreciousLoot(enumParam135):
                    var11 = enumParam135;
                case Meta(enumParam136):
                    var11 = enumParam136;
                case Perk(enumParam137):
                    var11 = enumParam137;
                case Skin(enumParam138):
                    var11 = enumParam138;
                case Head(enumParam139):
                    var11 = enumParam139;
                case Aspect(enumParam140):
                    var11 = enumParam140;
                case BossRushStatueUnlock(enumParam141):
                    var11 = enumParam141;
            }
            var13 = var11 != null;
        }
        if (var13) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam142):
                        var11 = enumParam142;
                    case Active(enumParam143):
                        var11 = enumParam143;
                    case Talisman(enumParam144):
                        var11 = enumParam144;
                    case BagItem(enumParam145):
                        var11 = enumParam145;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam146):
                        var11 = enumParam146;
                    case PreciousLoot(enumParam147):
                        var11 = enumParam147;
                    case Meta(enumParam148):
                        var11 = enumParam148;
                    case Perk(enumParam149):
                        var11 = enumParam149;
                    case Skin(enumParam150):
                        var11 = enumParam150;
                    case Head(enumParam151):
                        var11 = enumParam151;
                    case Aspect(enumParam152):
                        var11 = enumParam152;
                    case BossRushStatueUnlock(enumParam153):
                        var11 = enumParam153;
                }
                this._itemData = dataItem.byId.get(var11);
            }
            var19 = this._itemData.commonProps.ammo != null;
        } else {
            var19 = false;
        }
        if (!var19 || this.hasTag("ManualAmmoRefill")) {
            return;
        }
        var n: Int = this.getMaxAmmo();
        var var26: Array<en.loot.Ammo> = pr.Level.inlineL41(level_.entitiesByClass, 60619);
        for (e in var26) {
            if (e.item == this) {
                n--;
            }
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var31 = false;
        } else {
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(enumParam154):
                    var11 = enumParam154;
                case Active(enumParam155):
                    var11 = enumParam155;
                case Talisman(enumParam156):
                    var11 = enumParam156;
                case BagItem(enumParam157):
                    var11 = enumParam157;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam158):
                    var11 = enumParam158;
                case PreciousLoot(enumParam159):
                    var11 = enumParam159;
                case Meta(enumParam160):
                    var11 = enumParam160;
                case Perk(enumParam161):
                    var11 = enumParam161;
                case Skin(enumParam162):
                    var11 = enumParam162;
                case Head(enumParam163):
                    var11 = enumParam163;
                case Aspect(enumParam164):
                    var11 = enumParam164;
                case BossRushStatueUnlock(enumParam165):
                    var11 = enumParam165;
            }
            var31 = var11 != null;
        }
        if (var31) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam166):
                        var11 = enumParam166;
                    case Active(enumParam167):
                        var11 = enumParam167;
                    case Talisman(enumParam168):
                        var11 = enumParam168;
                    case BagItem(enumParam169):
                        var11 = enumParam169;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam170):
                        var11 = enumParam170;
                    case PreciousLoot(enumParam171):
                        var11 = enumParam171;
                    case Meta(enumParam172):
                        var11 = enumParam172;
                    case Perk(enumParam173):
                        var11 = enumParam173;
                    case Skin(enumParam174):
                        var11 = enumParam174;
                    case Head(enumParam175):
                        var11 = enumParam175;
                    case Aspect(enumParam176):
                        var11 = enumParam176;
                    case BossRushStatueUnlock(enumParam177):
                        var11 = enumParam177;
                }
                this._itemData = dataItem2.byId.get(var11);
            }
            var32 = this._itemData.commonProps.ammo != null;
        } else {
            var32 = false;
        }
        if (var32) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (n < 0) {
                var127 = 0;
            } else {
                if (maxAmmo < n) {
                    var127 = maxAmmo;
                } else {
                    var127 = n;
                }
            }
            var128 = var127;
        } else {
            var128 = n;
        }
        this.ammo = var128;
    }

    public function canBeSold(useMeta: Null<Bool> = true): Bool {
        var var9: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var14: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var15: Bool;
        var var16: Bool;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam103):
                    var9 = enumParam103;
                case Active(enumParam104):
                    var9 = enumParam104;
                case Talisman(enumParam105):
                    var9 = enumParam105;
                case BagItem(enumParam106):
                    var9 = enumParam106;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam107):
                    var9 = enumParam107;
                case PreciousLoot(enumParam108):
                    var9 = enumParam108;
                case Meta(enumParam109):
                    var9 = enumParam109;
                case Perk(enumParam110):
                    var9 = enumParam110;
                case Skin(enumParam111):
                    var9 = enumParam111;
                case Head(enumParam112):
                    var9 = enumParam112;
                case Aspect(enumParam113):
                    var9 = enumParam113;
                case BossRushStatueUnlock(enumParam114):
                    var9 = enumParam114;
            }
            this._itemData = dataItem.byId.get(var9);
        }
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var30.group != 4 && var30.group != 5 && var30.group != 6) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam115):
                        var9 = enumParam115;
                    case Active(enumParam116):
                        var9 = enumParam116;
                    case Talisman(enumParam117):
                        var9 = enumParam117;
                    case BagItem(enumParam118):
                        var9 = enumParam118;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam119):
                        var9 = enumParam119;
                    case PreciousLoot(enumParam120):
                        var9 = enumParam120;
                    case Meta(enumParam121):
                        var9 = enumParam121;
                    case Perk(enumParam122):
                        var9 = enumParam122;
                    case Skin(enumParam123):
                        var9 = enumParam123;
                    case Head(enumParam124):
                        var9 = enumParam124;
                    case Aspect(enumParam125):
                        var9 = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        var9 = enumParam126;
                }
                this._itemData = dataItem2.byId.get(var9);
            }
            var var56: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var14 = var56.group == 0 || var56.group == 1 || var56.group == 2 || var56.group == 3;
        } else {
            var14 = true;
        }
        if (!var14) {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam127):
                        var9 = enumParam127;
                    case Active(enumParam128):
                        var9 = enumParam128;
                    case Talisman(enumParam129):
                        var9 = enumParam129;
                    case BagItem(enumParam130):
                        var9 = enumParam130;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam131):
                        var9 = enumParam131;
                    case PreciousLoot(enumParam132):
                        var9 = enumParam132;
                    case Meta(enumParam133):
                        var9 = enumParam133;
                    case Perk(enumParam134):
                        var9 = enumParam134;
                    case Skin(enumParam135):
                        var9 = enumParam135;
                    case Head(enumParam136):
                        var9 = enumParam136;
                    case Aspect(enumParam137):
                        var9 = enumParam137;
                    case BossRushStatueUnlock(enumParam138):
                        var9 = enumParam138;
                }
                this._itemData = dataItem3.byId.get(var9);
            }
            var15 = this._itemData.group == 7;
        } else {
            var15 = true;
        }
        if (!var15 && !this.isSmallHealing() && !this.isLargeHealing()) {
            var kind5: tool.InventItemKind = this.kind;
            var16 = Type.enumIndex(kind5) == 5 && (Type.enumParameters(kind5)[0] : String) == "FlaskRefill";
        } else {
            var16 = true;
        }
        if (var16 && this.getSellValue(useMeta) > 0) {
            return !this.hasAffix("CantBeSold");
        }
        return false;
    }

    public function getSellValue(useMeta: Null<Bool> = true): Int {
        var recycleCount: Int;
        if (!cast(useMeta, Bool) || Main.ME == null || Main.ME.user == null) {
            return Const.prettifyPrice(this.getDefaultPriceWithAffixes() * cast((cast Data.item.byId.get("Recycling2") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct, Float));
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numRecycling >= 0) {
            recycleCount = pr.Game.ME.data.cgData.numRecycling;
        } else {
            recycleCount = Main.ME.user.itemMeta.getRecycleCount();
        }
        if (recycleCount > 0 && this.hasAffix("StartItem")) {
            return 1;
        }
        var defaultPriceWithAffixes: Float = this.getDefaultPriceWithAffixes();
        var var56: Null<Float> = switch (recycleCount) {
            case 2: (cast Data.item.byId.get("Recycling2") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct;
            case 1: (cast Data.item.byId.get("Recycling1") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct;
            default: cast 0;
        }
        return Const.prettifyPrice(defaultPriceWithAffixes * cast(var56, Float));
    }

    public function canReceiveAffixes(): Bool {
        var var7: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var12: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var13: Bool;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam90):
                    var7 = enumParam90;
                case Active(enumParam91):
                    var7 = enumParam91;
                case Talisman(enumParam92):
                    var7 = enumParam92;
                case BagItem(enumParam93):
                    var7 = enumParam93;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam94):
                    var7 = enumParam94;
                case PreciousLoot(enumParam95):
                    var7 = enumParam95;
                case Meta(enumParam96):
                    var7 = enumParam96;
                case Perk(enumParam97):
                    var7 = enumParam97;
                case Skin(enumParam98):
                    var7 = enumParam98;
                case Head(enumParam99):
                    var7 = enumParam99;
                case Aspect(enumParam100):
                    var7 = enumParam100;
                case BossRushStatueUnlock(enumParam101):
                    var7 = enumParam101;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var27.group != 4 && var27.group != 5 && var27.group != 6) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam102):
                        var7 = enumParam102;
                    case Active(enumParam103):
                        var7 = enumParam103;
                    case Talisman(enumParam104):
                        var7 = enumParam104;
                    case BagItem(enumParam105):
                        var7 = enumParam105;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam106):
                        var7 = enumParam106;
                    case PreciousLoot(enumParam107):
                        var7 = enumParam107;
                    case Meta(enumParam108):
                        var7 = enumParam108;
                    case Perk(enumParam109):
                        var7 = enumParam109;
                    case Skin(enumParam110):
                        var7 = enumParam110;
                    case Head(enumParam111):
                        var7 = enumParam111;
                    case Aspect(enumParam112):
                        var7 = enumParam112;
                    case BossRushStatueUnlock(enumParam113):
                        var7 = enumParam113;
                }
                this._itemData = dataItem2.byId.get(var7);
            }
            var var53: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var12 = var53.group == 0 || var53.group == 1 || var53.group == 2 || var53.group == 3;
        } else {
            var12 = true;
        }
        if (!var12) {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam114):
                        var7 = enumParam114;
                    case Active(enumParam115):
                        var7 = enumParam115;
                    case Talisman(enumParam116):
                        var7 = enumParam116;
                    case BagItem(enumParam117):
                        var7 = enumParam117;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam118):
                        var7 = enumParam118;
                    case PreciousLoot(enumParam119):
                        var7 = enumParam119;
                    case Meta(enumParam120):
                        var7 = enumParam120;
                    case Perk(enumParam121):
                        var7 = enumParam121;
                    case Skin(enumParam122):
                        var7 = enumParam122;
                    case Head(enumParam123):
                        var7 = enumParam123;
                    case Aspect(enumParam124):
                        var7 = enumParam124;
                    case BossRushStatueUnlock(enumParam125):
                        var7 = enumParam125;
                }
                this._itemData = dataItem3.byId.get(var7);
            }
            var13 = this._itemData.group == 7;
        } else {
            var13 = true;
        }
        if (var13) {
            return !this.hasTag("NoAffix");
        }
        return false;
    }

    public function canReceiveAffix(k: String): Bool {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var commonProps2: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
        var affixById: haxe.ds.StringMap<Dynamic>;
        var var20: String = "";
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var kind2: tool.InventItemKind;
        var aInfItemRestriction: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var107: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var167: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var194: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var203: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var256: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var284: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var294: Bool;
        var kind10: tool.InventItemKind;
        if (k != null && this.canReceiveAffixes()) {
            var aInf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get(k);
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
            for (k1 in this.affixes) {
                dataAffix = Data.affix;
                byId2 = dataAffix.byId;
                get2 = dataAffix.byId.get(k1);
                commonProps2 = get2.commonProps;
                if (cast(get2.commonProps.isDmgAffix, Bool)) {
                    countDamageAffixes++;
                }
                affixById = Data.affix.byId;
                var20 = k1;
                get3 = affixById.get(k1);
                for (fa in get3.forbiddenAffixes) {
                    if (fa.affix == aInf.id) {
                        return false;
                    }
                }
            }
            if (aInf.bonusItem != null) {
                for (i in aInf.bonusItem) {
                    kind2 = this.kind;
                    switch (kind2) {
                        case Weapon(enumParam348):
                            var20 = enumParam348;
                        case Active(enumParam349):
                            var20 = enumParam349;
                        case Talisman(enumParam350):
                            var20 = enumParam350;
                        case BagItem(enumParam351):
                            var20 = enumParam351;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam352):
                            var20 = enumParam352;
                        case PreciousLoot(enumParam353):
                            var20 = enumParam353;
                        case Meta(enumParam354):
                            var20 = enumParam354;
                        case Perk(enumParam355):
                            var20 = enumParam355;
                        case Skin(enumParam356):
                            var20 = enumParam356;
                        case Head(enumParam357):
                            var20 = enumParam357;
                        case Aspect(enumParam358):
                            var20 = enumParam358;
                        case BossRushStatueUnlock(enumParam359):
                            var20 = enumParam359;
                    }
                    if (i.item == var20) {
                        return true;
                    }
                }
            }
            if (aInf.itemRestriction != null) {
                aInfItemRestriction = cast(aInf.itemRestriction, Int);
                switch (aInfItemRestriction) {
                    case 0:
                        if (this._itemData == null) {
                            dataItem = Data.item;
                            kind3 = this.kind;
                            switch (kind3) {
                                case Weapon(enumParam360):
                                    var20 = enumParam360;
                                case Active(enumParam361):
                                    var20 = enumParam361;
                                case Talisman(enumParam362):
                                    var20 = enumParam362;
                                case BagItem(enumParam363):
                                    var20 = enumParam363;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam364):
                                    var20 = enumParam364;
                                case PreciousLoot(enumParam365):
                                    var20 = enumParam365;
                                case Meta(enumParam366):
                                    var20 = enumParam366;
                                case Perk(enumParam367):
                                    var20 = enumParam367;
                                case Skin(enumParam368):
                                    var20 = enumParam368;
                                case Head(enumParam369):
                                    var20 = enumParam369;
                                case Aspect(enumParam370):
                                    var20 = enumParam370;
                                case BossRushStatueUnlock(enumParam371):
                                    var20 = enumParam371;
                            }
                            this._itemData = dataItem.byId.get(var20);
                        }
                        var107 = this._itemData;
                        if (var107.group != 4 && var107.group != 5 && var107.group != 6) {
                            return false;
                        }
                    case 1:
                        if (this._itemData == null) {
                            dataItem2 = Data.item;
                            kind4 = this.kind;
                            switch (kind4) {
                                case Weapon(enumParam372):
                                    var20 = enumParam372;
                                case Active(enumParam373):
                                    var20 = enumParam373;
                                case Talisman(enumParam374):
                                    var20 = enumParam374;
                                case BagItem(enumParam375):
                                    var20 = enumParam375;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam376):
                                    var20 = enumParam376;
                                case PreciousLoot(enumParam377):
                                    var20 = enumParam377;
                                case Meta(enumParam378):
                                    var20 = enumParam378;
                                case Perk(enumParam379):
                                    var20 = enumParam379;
                                case Skin(enumParam380):
                                    var20 = enumParam380;
                                case Head(enumParam381):
                                    var20 = enumParam381;
                                case Aspect(enumParam382):
                                    var20 = enumParam382;
                                case BossRushStatueUnlock(enumParam383):
                                    var20 = enumParam383;
                            }
                            this._itemData = dataItem2.byId.get(var20);
                        }
                        var136 = this._itemData;
                        if (var136.group != 0 && var136.group != 1 && var136.group != 2 && var136.group != 3) {
                            return false;
                        }
                    case 2:
                        if (this._itemData == null) {
                            dataItem3 = Data.item;
                            kind5 = this.kind;
                            switch (kind5) {
                                case Weapon(enumParam384):
                                    var20 = enumParam384;
                                case Active(enumParam385):
                                    var20 = enumParam385;
                                case Talisman(enumParam386):
                                    var20 = enumParam386;
                                case BagItem(enumParam387):
                                    var20 = enumParam387;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam388):
                                    var20 = enumParam388;
                                case PreciousLoot(enumParam389):
                                    var20 = enumParam389;
                                case Meta(enumParam390):
                                    var20 = enumParam390;
                                case Perk(enumParam391):
                                    var20 = enumParam391;
                                case Skin(enumParam392):
                                    var20 = enumParam392;
                                case Head(enumParam393):
                                    var20 = enumParam393;
                                case Aspect(enumParam394):
                                    var20 = enumParam394;
                                case BossRushStatueUnlock(enumParam395):
                                    var20 = enumParam395;
                            }
                            this._itemData = dataItem3.byId.get(var20);
                        }
                        var167 = this._itemData;
                        if (var167.group != 4 && var167.group != 5 && var167.group != 6) {
                            if (this._itemData == null) {
                                dataItem4 = Data.item;
                                kind6 = this.kind;
                                switch (kind6) {
                                    case Weapon(enumParam396):
                                        var20 = enumParam396;
                                    case Active(enumParam397):
                                        var20 = enumParam397;
                                    case Talisman(enumParam398):
                                        var20 = enumParam398;
                                    case BagItem(enumParam399):
                                        var20 = enumParam399;
                                    case __D_Passive:
                                        var20 = null;
                                    case Consumable(enumParam400):
                                        var20 = enumParam400;
                                    case PreciousLoot(enumParam401):
                                        var20 = enumParam401;
                                    case Meta(enumParam402):
                                        var20 = enumParam402;
                                    case Perk(enumParam403):
                                        var20 = enumParam403;
                                    case Skin(enumParam404):
                                        var20 = enumParam404;
                                    case Head(enumParam405):
                                        var20 = enumParam405;
                                    case Aspect(enumParam406):
                                        var20 = enumParam406;
                                    case BossRushStatueUnlock(enumParam407):
                                        var20 = enumParam407;
                                }
                                this._itemData = dataItem4.byId.get(var20);
                            }
                            var194 = this._itemData;
                            var203 = !(var194.group == 0 || var194.group == 1 || var194.group == 2 || var194.group == 3);
                        } else {
                            var203 = false;
                        }
                        if (var203) {
                            return false;
                        }
                    case 3:
                        if (this._itemData == null) {
                            dataItem5 = Data.item;
                            kind7 = this.kind;
                            switch (kind7) {
                                case Weapon(enumParam408):
                                    var20 = enumParam408;
                                case Active(enumParam409):
                                    var20 = enumParam409;
                                case Talisman(enumParam410):
                                    var20 = enumParam410;
                                case BagItem(enumParam411):
                                    var20 = enumParam411;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam412):
                                    var20 = enumParam412;
                                case PreciousLoot(enumParam413):
                                    var20 = enumParam413;
                                case Meta(enumParam414):
                                    var20 = enumParam414;
                                case Perk(enumParam415):
                                    var20 = enumParam415;
                                case Skin(enumParam416):
                                    var20 = enumParam416;
                                case Head(enumParam417):
                                    var20 = enumParam417;
                                case Aspect(enumParam418):
                                    var20 = enumParam418;
                                case BossRushStatueUnlock(enumParam419):
                                    var20 = enumParam419;
                            }
                            this._itemData = dataItem5.byId.get(var20);
                        }
                        if (this._itemData.group != 7) {
                            return false;
                        }
                }
            }
            var var230: String = "Legendary";
            if (k == "Legendary") {
                if (!this.canBeSold(false)) {
                    return false;
                }
                if (this._itemData == null) {
                    dataItem6 = Data.item;
                    kind8 = this.kind;
                    switch (kind8) {
                        case Weapon(enumParam420):
                            var230 = enumParam420;
                        case Active(enumParam421):
                            var230 = enumParam421;
                        case Talisman(enumParam422):
                            var230 = enumParam422;
                        case BagItem(enumParam423):
                            var230 = enumParam423;
                        case __D_Passive:
                            var230 = null;
                        case Consumable(enumParam424):
                            var230 = enumParam424;
                        case PreciousLoot(enumParam425):
                            var230 = enumParam425;
                        case Meta(enumParam426):
                            var230 = enumParam426;
                        case Perk(enumParam427):
                            var230 = enumParam427;
                        case Skin(enumParam428):
                            var230 = enumParam428;
                        case Head(enumParam429):
                            var230 = enumParam429;
                        case Aspect(enumParam430):
                            var230 = enumParam430;
                        case BossRushStatueUnlock(enumParam431):
                            var230 = enumParam431;
                    }
                    this._itemData = dataItem6.byId.get(var230);
                }
                var256 = this._itemData;
                if (var256.group != 4 && var256.group != 5 && var256.group != 6) {
                    if (this._itemData == null) {
                        dataItem7 = Data.item;
                        kind9 = this.kind;
                        switch (kind9) {
                            case Weapon(enumParam432):
                                var230 = enumParam432;
                            case Active(enumParam433):
                                var230 = enumParam433;
                            case Talisman(enumParam434):
                                var230 = enumParam434;
                            case BagItem(enumParam435):
                                var230 = enumParam435;
                            case __D_Passive:
                                var230 = null;
                            case Consumable(enumParam436):
                                var230 = enumParam436;
                            case PreciousLoot(enumParam437):
                                var230 = enumParam437;
                            case Meta(enumParam438):
                                var230 = enumParam438;
                            case Perk(enumParam439):
                                var230 = enumParam439;
                            case Skin(enumParam440):
                                var230 = enumParam440;
                            case Head(enumParam441):
                                var230 = enumParam441;
                            case Aspect(enumParam442):
                                var230 = enumParam442;
                            case BossRushStatueUnlock(enumParam443):
                                var230 = enumParam443;
                        }
                        this._itemData = dataItem7.byId.get(var230);
                    }
                    var284 = this._itemData;
                    var294 = !(var284.group == 0 || var284.group == 1 || var284.group == 2 || var284.group == 3);
                } else {
                    var294 = false;
                }
                if (var294) {
                    return false;
                }
            }
            for (i in aInf.forbiddenItem) {
                kind10 = this.kind;
                switch (kind10) {
                    case Weapon(enumParam444):
                        var230 = enumParam444;
                    case Active(enumParam445):
                        var230 = enumParam445;
                    case Talisman(enumParam446):
                        var230 = enumParam446;
                    case BagItem(enumParam447):
                        var230 = enumParam447;
                    case __D_Passive:
                        var230 = null;
                    case Consumable(enumParam448):
                        var230 = enumParam448;
                    case PreciousLoot(enumParam449):
                        var230 = enumParam449;
                    case Meta(enumParam450):
                        var230 = enumParam450;
                    case Perk(enumParam451):
                        var230 = enumParam451;
                    case Skin(enumParam452):
                        var230 = enumParam452;
                    case Head(enumParam453):
                        var230 = enumParam453;
                    case Aspect(enumParam454):
                        var230 = enumParam454;
                    case BossRushStatueUnlock(enumParam455):
                        var230 = enumParam455;
                }
                if (i.item == var230) {
                    return false;
                }
            }
            var t: { var tag: String; } = null;
            for (t_it in aInf.forbiddenTags) {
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
        return false;
    }

    public function hasTag(k: String): Bool {
        var var8: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam37):
                    var8 = enumParam37;
                case Active(enumParam38):
                    var8 = enumParam38;
                case Talisman(enumParam39):
                    var8 = enumParam39;
                case BagItem(enumParam40):
                    var8 = enumParam40;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam41):
                    var8 = enumParam41;
                case PreciousLoot(enumParam42):
                    var8 = enumParam42;
                case Meta(enumParam43):
                    var8 = enumParam43;
                case Perk(enumParam44):
                    var8 = enumParam44;
                case Skin(enumParam45):
                    var8 = enumParam45;
                case Head(enumParam46):
                    var8 = enumParam46;
                case Aspect(enumParam47):
                    var8 = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    var8 = enumParam48;
            }
            this._itemData = dataItem.byId.get(var8);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (inf == null) {
            return false;
        }
        for (t in inf.tags) {
            if (t.tag == k) {
                return true;
            }
        }
        return false;
    }

    public function removeAllAffixes(k: String): Void {
        var var7: String;
        var var20: String;
        var i: Int = 0;
        while (i < this.affixes.length) {
            var7 = this.affixes[i];
            if (var7 == k) {
                this.affixes.splice(i, 1);
            } else {
                i++;
            }
        }
        i = 0;
        while (i < this.inactiveAffixes.length) {
            var20 = this.inactiveAffixes[i];
            if (var20 == k) {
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
        var var19: Bool;
        var var6: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var24: Bool;
        var var29: Bool;
        var kind4: tool.InventItemKind;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var30: Bool;
        var maxAmmo2: Int;
        var var32: Int;
        var var31: Int;
        if (k == null) {
            tool.log.LogUtils.logError('Illegal affix $k on ${Std.string(this)}', cast { fileName: "src/tool/InventItem.hx", lineNumber: 488, className: "tool.InventItem", methodName: "addAffix" });
            return this;
        }
        if (!ignoreChecks && !this.canReceiveAffix(k)) {
            tool.log.LogUtils.logWarning('Tried to add illegal affix $k on ${Std.string(this)}', cast { fileName: "src/tool/InventItem.hx", lineNumber: 493, className: "tool.InventItem", methodName: "addAffix" });
            return this;
        }
        this.affixes.push(k);
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var19 = false;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam182):
                    var6 = enumParam182;
                case Active(enumParam183):
                    var6 = enumParam183;
                case Talisman(enumParam184):
                    var6 = enumParam184;
                case BagItem(enumParam185):
                    var6 = enumParam185;
                case __D_Passive:
                    var6 = null;
                case Consumable(enumParam186):
                    var6 = enumParam186;
                case PreciousLoot(enumParam187):
                    var6 = enumParam187;
                case Meta(enumParam188):
                    var6 = enumParam188;
                case Perk(enumParam189):
                    var6 = enumParam189;
                case Skin(enumParam190):
                    var6 = enumParam190;
                case Head(enumParam191):
                    var6 = enumParam191;
                case Aspect(enumParam192):
                    var6 = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    var6 = enumParam193;
            }
            var19 = var6 != null;
        }
        if (var19) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam194):
                        var6 = enumParam194;
                    case Active(enumParam195):
                        var6 = enumParam195;
                    case Talisman(enumParam196):
                        var6 = enumParam196;
                    case BagItem(enumParam197):
                        var6 = enumParam197;
                    case __D_Passive:
                        var6 = null;
                    case Consumable(enumParam198):
                        var6 = enumParam198;
                    case PreciousLoot(enumParam199):
                        var6 = enumParam199;
                    case Meta(enumParam200):
                        var6 = enumParam200;
                    case Perk(enumParam201):
                        var6 = enumParam201;
                    case Skin(enumParam202):
                        var6 = enumParam202;
                    case Head(enumParam203):
                        var6 = enumParam203;
                    case Aspect(enumParam204):
                        var6 = enumParam204;
                    case BossRushStatueUnlock(enumParam205):
                        var6 = enumParam205;
                }
                this._itemData = dataItem.byId.get(var6);
            }
            var24 = this._itemData.commonProps.ammo != null;
        } else {
            var24 = false;
        }
        if (var24 && !this.hasTag("ManualAmmoRefill")) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var29 = false;
            } else {
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam206):
                        var6 = enumParam206;
                    case Active(enumParam207):
                        var6 = enumParam207;
                    case Talisman(enumParam208):
                        var6 = enumParam208;
                    case BagItem(enumParam209):
                        var6 = enumParam209;
                    case __D_Passive:
                        var6 = null;
                    case Consumable(enumParam210):
                        var6 = enumParam210;
                    case PreciousLoot(enumParam211):
                        var6 = enumParam211;
                    case Meta(enumParam212):
                        var6 = enumParam212;
                    case Perk(enumParam213):
                        var6 = enumParam213;
                    case Skin(enumParam214):
                        var6 = enumParam214;
                    case Head(enumParam215):
                        var6 = enumParam215;
                    case Aspect(enumParam216):
                        var6 = enumParam216;
                    case BossRushStatueUnlock(enumParam217):
                        var6 = enumParam217;
                }
                var29 = var6 != null;
            }
            if (var29) {
                if (this._itemData == null) {
                    dataItem2 = Data.item;
                    kind5 = this.kind;
                    switch (kind5) {
                        case Weapon(enumParam218):
                            var6 = enumParam218;
                        case Active(enumParam219):
                            var6 = enumParam219;
                        case Talisman(enumParam220):
                            var6 = enumParam220;
                        case BagItem(enumParam221):
                            var6 = enumParam221;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam222):
                            var6 = enumParam222;
                        case PreciousLoot(enumParam223):
                            var6 = enumParam223;
                        case Meta(enumParam224):
                            var6 = enumParam224;
                        case Perk(enumParam225):
                            var6 = enumParam225;
                        case Skin(enumParam226):
                            var6 = enumParam226;
                        case Head(enumParam227):
                            var6 = enumParam227;
                        case Aspect(enumParam228):
                            var6 = enumParam228;
                        case BossRushStatueUnlock(enumParam229):
                            var6 = enumParam229;
                    }
                    this._itemData = dataItem2.byId.get(var6);
                }
                var30 = this._itemData.commonProps.ammo != null;
            } else {
                var30 = false;
            }
            if (var30) {
                maxAmmo2 = this.getMaxAmmo();
                if (maxAmmo < 0) {
                    var32 = 0;
                } else {
                    if (maxAmmo2 < maxAmmo) {
                        var32 = maxAmmo2;
                    } else {
                        var32 = maxAmmo;
                    }
                }
                var31 = var32;
            } else {
                var31 = maxAmmo;
            }
            this.ammo = var31;
        }
        if (this.get_pairedItem() != null && cast((cast Data.affix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).commonProps.syncBetweenPairedItems, Bool)) {
            var pairedItem: tool.InventItem = this.get_pairedItem();
            var var161: Int = 0;
            var affixesLength: Int = pairedItem.affixes.length;
            for (var165 in 0...affixesLength) {
                if (pairedItem.affixes[var165] == k) {
                    var161++;
                }
            }
            var var170: Int = 0;
            var affixesLength2: Int = this.affixes.length;
            for (var174 in 0...affixesLength2) {
                if (this.affixes[var174] == k) {
                    var170++;
                }
            }
            var29 = var161 < var170;
        } else {
            var29 = false;
        }
        if (var29) {
            this.get_pairedItem().addAffix(k, ignoreChecks);
        }
        return this;
    }

    public function addInactiveAffix(k: String): Void {
        var var13: Bool;
        if (!this.hasAffix(k)) {
            var var6: Int = -1;
            var var7: Int = -1;
            for (var4 in this.inactiveAffixes) {
                var7++;
                if (var4 == k) {
                    var6 = var7;
                    break;
                }
            }
            var13 = var6 >= 0;
        } else {
            var13 = true;
        }
        if (var13) {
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
        var var5: String = "";
        if (!this.isHealing()) {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam21):
                    var5 = enumParam21;
                case Active(enumParam22):
                    var5 = enumParam22;
                case Talisman(enumParam23):
                    var5 = enumParam23;
                case BagItem(enumParam24):
                    var5 = enumParam24;
                case __D_Passive:
                    var5 = null;
                case Consumable(enumParam25):
                    var5 = enumParam25;
                case PreciousLoot(enumParam26):
                    var5 = enumParam26;
                case Meta(enumParam27):
                    var5 = enumParam27;
                case Perk(enumParam28):
                    var5 = enumParam28;
                case Skin(enumParam29):
                    var5 = enumParam29;
                case Head(enumParam30):
                    var5 = enumParam30;
                case Aspect(enumParam31):
                    var5 = enumParam31;
                case BossRushStatueUnlock(enumParam32):
                    var5 = enumParam32;
            }
        } else {
            return true;
        }
        return var5 == "FlaskRefill";
    }

    public function isSmallHealing(): Bool {
        return this.hasTag("SmallHealConsumable");
    }

    public function isLargeHealing(): Bool {
        return this.hasTag("LargeHealConsumable");
    }

    public function isWrongHealingKind(): Bool {
        var var2: Options;
        var smallHealingKind: String;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        var var12: Bool;
        var largeHealingKind: String;
        var kind3: tool.InventItemKind;
        if (this.isHealing()) {
            if (Main.ME == null) {
                var2 = null;
            } else {
                var2 = Main.ME.options;
            }
            if (var2 != null && Main.ME.options.get_foodKindEnum() != FoodKind.Random) {
                if (this.isSmallHealing()) {
                    smallHealingKind = level.LootGen.getSmallHealingKind();
                    kind2 = this.kind;
                    switch (kind2) {
                        case Weapon(enumParam52):
                            var11 = enumParam52;
                        case Active(enumParam53):
                            var11 = enumParam53;
                        case Talisman(enumParam54):
                            var11 = enumParam54;
                        case BagItem(enumParam55):
                            var11 = enumParam55;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam56):
                            var11 = enumParam56;
                        case PreciousLoot(enumParam57):
                            var11 = enumParam57;
                        case Meta(enumParam58):
                            var11 = enumParam58;
                        case Perk(enumParam59):
                            var11 = enumParam59;
                        case Skin(enumParam60):
                            var11 = enumParam60;
                        case Head(enumParam61):
                            var11 = enumParam61;
                        case Aspect(enumParam62):
                            var11 = enumParam62;
                        case BossRushStatueUnlock(enumParam63):
                            var11 = enumParam63;
                    }
                    var12 = smallHealingKind != var11;
                } else {
                    var12 = false;
                }
                if (!var12) {
                    if (this.isLargeHealing()) {
                        largeHealingKind = level.LootGen.getLargeHealingKind();
                        kind3 = this.kind;
                        switch (kind3) {
                            case Weapon(enumParam64):
                                var11 = enumParam64;
                            case Active(enumParam65):
                                var11 = enumParam65;
                            case Talisman(enumParam66):
                                var11 = enumParam66;
                            case BagItem(enumParam67):
                                var11 = enumParam67;
                            case __D_Passive:
                                var11 = null;
                            case Consumable(enumParam68):
                                var11 = enumParam68;
                            case PreciousLoot(enumParam69):
                                var11 = enumParam69;
                            case Meta(enumParam70):
                                var11 = enumParam70;
                            case Perk(enumParam71):
                                var11 = enumParam71;
                            case Skin(enumParam72):
                                var11 = enumParam72;
                            case Head(enumParam73):
                                var11 = enumParam73;
                            case Aspect(enumParam74):
                                var11 = enumParam74;
                            case BossRushStatueUnlock(enumParam75):
                                var11 = enumParam75;
                        }
                    } else {
                        return false;
                    }
                    return largeHealingKind != var11;
                }
                return true;
            }
        }
        return false;
    }

    public function toString(): String {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String = "";
        var var63: String;
        var var17: String = "";
        var var20: String = "";
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var22: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var23: Bool;
        var var204: String;
        var var196: Int;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var27: String = "";
        var var32: String = "(#" + this.permanentId + ") ";
        if (this.posID != -1) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind2 = this.kind;
                switch (kind2) {
                    case Weapon(enumParam218):
                        var12 = enumParam218;
                    case Active(enumParam219):
                        var12 = enumParam219;
                    case Talisman(enumParam220):
                        var12 = enumParam220;
                    case BagItem(enumParam221):
                        var12 = enumParam221;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam222):
                        var12 = enumParam222;
                    case PreciousLoot(enumParam223):
                        var12 = enumParam223;
                    case Meta(enumParam224):
                        var12 = enumParam224;
                    case Perk(enumParam225):
                        var12 = enumParam225;
                    case Skin(enumParam226):
                        var12 = enumParam226;
                    case Head(enumParam227):
                        var12 = enumParam227;
                    case Aspect(enumParam228):
                        var12 = enumParam228;
                    case BossRushStatueUnlock(enumParam229):
                        var12 = enumParam229;
                }
                this._itemData = dataItem.byId.get(var12);
            }
            var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var63 = (var49.group != 4 && var49.group != 5 && var49.group != 6 ? "Ski" : "Wea") + this.posID + "-";
        } else {
            var63 = "";
        }
        var var65: String = var32 + var63;
        var kind6: tool.InventItemKind = this.kind;
        switch (kind6) {
            case Weapon(enumParam206):
                var17 = enumParam206;
            case Active(enumParam207):
                var17 = enumParam207;
            case Talisman(enumParam208):
                var17 = enumParam208;
            case BagItem(enumParam209):
                var17 = enumParam209;
            case __D_Passive:
                var17 = "";
            case Consumable(enumParam210):
                var17 = enumParam210;
            case PreciousLoot(enumParam211):
                var17 = enumParam211;
            case Meta(enumParam212):
                var17 = enumParam212;
            case Perk(enumParam213):
                var17 = enumParam213;
            case Skin(enumParam214):
                var17 = enumParam214;
            case Head(enumParam215):
                var17 = enumParam215;
            case Aspect(enumParam216):
                var17 = enumParam216;
            case BossRushStatueUnlock(enumParam217):
                var17 = enumParam217;
        }
        var var81: String = var65 + var17;
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam230):
                    var20 = enumParam230;
                case Active(enumParam231):
                    var20 = enumParam231;
                case Talisman(enumParam232):
                    var20 = enumParam232;
                case BagItem(enumParam233):
                    var20 = enumParam233;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam234):
                    var20 = enumParam234;
                case PreciousLoot(enumParam235):
                    var20 = enumParam235;
                case Meta(enumParam236):
                    var20 = enumParam236;
                case Perk(enumParam237):
                    var20 = enumParam237;
                case Skin(enumParam238):
                    var20 = enumParam238;
                case Head(enumParam239):
                    var20 = enumParam239;
                case Aspect(enumParam240):
                    var20 = enumParam240;
                case BossRushStatueUnlock(enumParam241):
                    var20 = enumParam241;
            }
            this._itemData = dataItem2.byId.get(var20);
        }
        var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var101.group != 4 && var101.group != 5 && var101.group != 6) {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind7 = this.kind;
                switch (kind7) {
                    case Weapon(enumParam242):
                        var20 = enumParam242;
                    case Active(enumParam243):
                        var20 = enumParam243;
                    case Talisman(enumParam244):
                        var20 = enumParam244;
                    case BagItem(enumParam245):
                        var20 = enumParam245;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam246):
                        var20 = enumParam246;
                    case PreciousLoot(enumParam247):
                        var20 = enumParam247;
                    case Meta(enumParam248):
                        var20 = enumParam248;
                    case Perk(enumParam249):
                        var20 = enumParam249;
                    case Skin(enumParam250):
                        var20 = enumParam250;
                    case Head(enumParam251):
                        var20 = enumParam251;
                    case Aspect(enumParam252):
                        var20 = enumParam252;
                    case BossRushStatueUnlock(enumParam253):
                        var20 = enumParam253;
                }
                this._itemData = dataItem3.byId.get(var20);
            }
            var var128: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var22 = var128.group == 0 || var128.group == 1 || var128.group == 2 || var128.group == 3;
        } else {
            var22 = true;
        }
        if (!var22) {
            if (this._itemData == null) {
                dataItem4 = Data.item;
                kind8 = this.kind;
                switch (kind8) {
                    case Weapon(enumParam254):
                        var20 = enumParam254;
                    case Active(enumParam255):
                        var20 = enumParam255;
                    case Talisman(enumParam256):
                        var20 = enumParam256;
                    case BagItem(enumParam257):
                        var20 = enumParam257;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam258):
                        var20 = enumParam258;
                    case PreciousLoot(enumParam259):
                        var20 = enumParam259;
                    case Meta(enumParam260):
                        var20 = enumParam260;
                    case Perk(enumParam261):
                        var20 = enumParam261;
                    case Skin(enumParam262):
                        var20 = enumParam262;
                    case Head(enumParam263):
                        var20 = enumParam263;
                    case Aspect(enumParam264):
                        var20 = enumParam264;
                    case BossRushStatueUnlock(enumParam265):
                        var20 = enumParam265;
                }
                this._itemData = dataItem4.byId.get(var20);
            }
            var23 = this._itemData.group == 7;
        } else {
            var23 = true;
        }
        if (var23) {
            var20 = "-" + this.getNameSuffix();
        } else {
            var20 = "";
        }
        var var161: String = var81 + var20;
        if (this.affixes.length > 0) {
            var20 = "<" + this.affixes.join(",");
            var20 = var20 + ">";
        } else {
            var20 = "";
        }
        var var168: String = var161 + var20;
        var kind9: tool.InventItemKind = this.kind;
        switch (kind9) {
            case PreciousLoot(k):
                var kind4: tool.InventItemKind = this.kind;
                switch (kind4) {
                    case PreciousLoot(_):
                        if (this._itemData == null) {
                            dataItem5 = Data.item;
                            kind5 = this.kind;
                            switch (kind5) {
                                case Weapon(enumParam266):
                                    var27 = enumParam266;
                                case Active(enumParam267):
                                    var27 = enumParam267;
                                case Talisman(enumParam268):
                                    var27 = enumParam268;
                                case BagItem(enumParam269):
                                    var27 = enumParam269;
                                case __D_Passive:
                                    var27 = null;
                                case Consumable(enumParam270):
                                    var27 = enumParam270;
                                case PreciousLoot(enumParam271):
                                    var27 = enumParam271;
                                case Meta(enumParam272):
                                    var27 = enumParam272;
                                case Perk(enumParam273):
                                    var27 = enumParam273;
                                case Skin(enumParam274):
                                    var27 = enumParam274;
                                case Head(enumParam275):
                                    var27 = enumParam275;
                                case Aspect(enumParam276):
                                    var27 = enumParam276;
                                case BossRushStatueUnlock(enumParam277):
                                    var27 = enumParam277;
                            }
                            this._itemData = dataItem5.byId.get(var27);
                        }
                        var196 = Const.prettifyPrice(cast(this._itemData.props.power, Float));
                    default:
                        var196 = 0;
                }
                var204 = " val=" + var196 + " gold";
            default:
                var204 = "";
        }
        return var168 + var204;
    }

    public function getActiveCooldown(brutalityTier: Int, tacticTier: Int, survivalTier: Int): Float {
        var var10: String = "";
        var var18: en.Hero;
        var var75: en.Hero;
        var var79: Float;
        var var86: Float;
        var var94: en.Hero;
        var var99: en.Hero;
        var var108: Float;
        var var115: Float;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam117):
                    var10 = enumParam117;
                case Active(enumParam118):
                    var10 = enumParam118;
                case Talisman(enumParam119):
                    var10 = enumParam119;
                case BagItem(enumParam120):
                    var10 = enumParam120;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam121):
                    var10 = enumParam121;
                case PreciousLoot(enumParam122):
                    var10 = enumParam122;
                case Meta(enumParam123):
                    var10 = enumParam123;
                case Perk(enumParam124):
                    var10 = enumParam124;
                case Skin(enumParam125):
                    var10 = enumParam125;
                case Head(enumParam126):
                    var10 = enumParam126;
                case Aspect(enumParam127):
                    var10 = enumParam127;
                case BossRushStatueUnlock(enumParam128):
                    var10 = enumParam128;
            }
            this._itemData = dataItem.byId.get(var10);
        }
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var38.group != 0 && var38.group != 1 && var38.group != 2 && var38.group != 3) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam129):
                    var10 = enumParam129;
                case Active(enumParam130):
                    var10 = enumParam130;
                case Talisman(enumParam131):
                    var10 = enumParam131;
                case BagItem(enumParam132):
                    var10 = enumParam132;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam133):
                    var10 = enumParam133;
                case PreciousLoot(enumParam134):
                    var10 = enumParam134;
                case Meta(enumParam135):
                    var10 = enumParam135;
                case Perk(enumParam136):
                    var10 = enumParam136;
                case Skin(enumParam137):
                    var10 = enumParam137;
                case Head(enumParam138):
                    var10 = enumParam138;
                case Aspect(enumParam139):
                    var10 = enumParam139;
                case BossRushStatueUnlock(enumParam140):
                    var10 = enumParam140;
            }
            this._itemData = dataItem2.byId.get(var10);
        }
        var castCD2: Float = this._itemData.castCD;
        if (!this.isGroup(1)) {
            if (pr.Game.ME != null) {
                var18 = pr.Game.ME.hero;
            } else {
                var18 = null;
            }
            if (var18 != null) {
                if (pr.Game.ME != null) {
                    var75 = pr.Game.ME.hero;
                } else {
                    var75 = null;
                }
                if (var75.inventory.hasItem("P_Cooldown")) {
                    if ((cast 20) < tacticTier) {
                        var79 = 1.0;
                    } else {
                        var79 = Math.pow(tacticTier / (cast 20), 0.33);
                    }
                    var86 = 1.0 - 0.8 * var79;
                } else {
                    var86 = 1.0;
                }
            } else {
                var86 = 1.0;
            }
        } else {
            var86 = 1.0;
        }
        var var87: Float = castCD2 * var86;
        if (this.isGroup(1)) {
            if (pr.Game.ME != null) {
                var94 = pr.Game.ME.hero;
            } else {
                var94 = null;
            }
            if (var94 != null) {
                if (pr.Game.ME != null) {
                    var99 = pr.Game.ME.hero;
                } else {
                    var99 = null;
                }
                if (var99.inventory.hasItem("P_CooldownGrenade")) {
                    if ((cast 20) < brutalityTier) {
                        var108 = 1.0;
                    } else {
                        var108 = Math.pow(brutalityTier / (cast 20), 0.33);
                    }
                    var115 = 1.0 - 0.8 * var108;
                } else {
                    var115 = 1.0;
                }
            } else {
                var115 = 1.0;
            }
        } else {
            var115 = 1.0;
        }
        return var87 * var115;
    }

    public function getHeartsCost(): Int {
        var var7: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    var7 = enumParam59;
                case Active(enumParam60):
                    var7 = enumParam60;
                case Talisman(enumParam61):
                    var7 = enumParam61;
                case BagItem(enumParam62):
                    var7 = enumParam62;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam63):
                    var7 = enumParam63;
                case PreciousLoot(enumParam64):
                    var7 = enumParam64;
                case Meta(enumParam65):
                    var7 = enumParam65;
                case Perk(enumParam66):
                    var7 = enumParam66;
                case Skin(enumParam67):
                    var7 = enumParam67;
                case Head(enumParam68):
                    var7 = enumParam68;
                case Aspect(enumParam69):
                    var7 = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    var7 = enumParam70;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var27.group != 0 && var27.group != 1 && var27.group != 2 && var27.group != 3) {
            return 0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    var7 = enumParam71;
                case Active(enumParam72):
                    var7 = enumParam72;
                case Talisman(enumParam73):
                    var7 = enumParam73;
                case BagItem(enumParam74):
                    var7 = enumParam74;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam75):
                    var7 = enumParam75;
                case PreciousLoot(enumParam76):
                    var7 = enumParam76;
                case Meta(enumParam77):
                    var7 = enumParam77;
                case Perk(enumParam78):
                    var7 = enumParam78;
                case Skin(enumParam79):
                    var7 = enumParam79;
                case Head(enumParam80):
                    var7 = enumParam80;
                case Aspect(enumParam81):
                    var7 = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    var7 = enumParam82;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        return Std.int(this._itemData.castCD / 3.0);
    }

    public function getGameplayDesc(extraTier: Null<Int> = 0): String {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var12: String = "";
        var var11: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var13: String = "";
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var kind2: tool.InventItemKind = this.kind;
        switch (kind2) {
            case Weapon(_):
                var langT: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem = Data.item;
                    kind3 = this.kind;
                    switch (kind3) {
                        case Weapon(enumParam366):
                            var12 = enumParam366;
                        case Active(enumParam367):
                            var12 = enumParam367;
                        case Talisman(enumParam368):
                            var12 = enumParam368;
                        case BagItem(enumParam369):
                            var12 = enumParam369;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam370):
                            var12 = enumParam370;
                        case PreciousLoot(enumParam371):
                            var12 = enumParam371;
                        case Meta(enumParam372):
                            var12 = enumParam372;
                        case Perk(enumParam373):
                            var12 = enumParam373;
                        case Skin(enumParam374):
                            var12 = enumParam374;
                        case Head(enumParam375):
                            var12 = enumParam375;
                        case Aspect(enumParam376):
                            var12 = enumParam376;
                        case BossRushStatueUnlock(enumParam377):
                            var12 = enumParam377;
                    }
                    this._itemData = dataItem.byId.get(var12);
                }
                var12 = langT.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = this.kind;
                    switch (kind4) {
                        case Weapon(enumParam378):
                            var13 = enumParam378;
                        case Active(enumParam379):
                            var13 = enumParam379;
                        case Talisman(enumParam380):
                            var13 = enumParam380;
                        case BagItem(enumParam381):
                            var13 = enumParam381;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam382):
                            var13 = enumParam382;
                        case PreciousLoot(enumParam383):
                            var13 = enumParam383;
                        case Meta(enumParam384):
                            var13 = enumParam384;
                        case Perk(enumParam385):
                            var13 = enumParam385;
                        case Skin(enumParam386):
                            var13 = enumParam386;
                        case Head(enumParam387):
                            var13 = enumParam387;
                        case Aspect(enumParam388):
                            var13 = enumParam388;
                        case BossRushStatueUnlock(enumParam389):
                            var13 = enumParam389;
                    }
                    this._itemData = dataItem2.byId.get(var13);
                }
                var12 = langT2.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem3 = Data.item;
                    kind5 = this.kind;
                    switch (kind5) {
                        case Weapon(enumParam390):
                            var13 = enumParam390;
                        case Active(enumParam391):
                            var13 = enumParam391;
                        case Talisman(enumParam392):
                            var13 = enumParam392;
                        case BagItem(enumParam393):
                            var13 = enumParam393;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam394):
                            var13 = enumParam394;
                        case PreciousLoot(enumParam395):
                            var13 = enumParam395;
                        case Meta(enumParam396):
                            var13 = enumParam396;
                        case Perk(enumParam397):
                            var13 = enumParam397;
                        case Skin(enumParam398):
                            var13 = enumParam398;
                        case Head(enumParam399):
                            var13 = enumParam399;
                        case Aspect(enumParam400):
                            var13 = enumParam400;
                        case BossRushStatueUnlock(enumParam401):
                            var13 = enumParam401;
                    }
                    this._itemData = dataItem3.byId.get(var13);
                }
                var12 = langT3.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem4 = Data.item;
                    kind6 = this.kind;
                    switch (kind6) {
                        case Weapon(enumParam402):
                            var13 = enumParam402;
                        case Active(enumParam403):
                            var13 = enumParam403;
                        case Talisman(enumParam404):
                            var13 = enumParam404;
                        case BagItem(enumParam405):
                            var13 = enumParam405;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam406):
                            var13 = enumParam406;
                        case PreciousLoot(enumParam407):
                            var13 = enumParam407;
                        case Meta(enumParam408):
                            var13 = enumParam408;
                        case Perk(enumParam409):
                            var13 = enumParam409;
                        case Skin(enumParam410):
                            var13 = enumParam410;
                        case Head(enumParam411):
                            var13 = enumParam411;
                        case Aspect(enumParam412):
                            var13 = enumParam412;
                        case BossRushStatueUnlock(enumParam413):
                            var13 = enumParam413;
                    }
                    this._itemData = dataItem4.byId.get(var13);
                }
                var12 = langT4.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case __D_Passive:
                var11 = null;
            case Consumable(_):
                var langT5: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem5 = Data.item;
                    kind7 = this.kind;
                    switch (kind7) {
                        case Weapon(enumParam414):
                            var13 = enumParam414;
                        case Active(enumParam415):
                            var13 = enumParam415;
                        case Talisman(enumParam416):
                            var13 = enumParam416;
                        case BagItem(enumParam417):
                            var13 = enumParam417;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam418):
                            var13 = enumParam418;
                        case PreciousLoot(enumParam419):
                            var13 = enumParam419;
                        case Meta(enumParam420):
                            var13 = enumParam420;
                        case Perk(enumParam421):
                            var13 = enumParam421;
                        case Skin(enumParam422):
                            var13 = enumParam422;
                        case Head(enumParam423):
                            var13 = enumParam423;
                        case Aspect(enumParam424):
                            var13 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            var13 = enumParam425;
                    }
                    this._itemData = dataItem5.byId.get(var13);
                }
                var12 = langT5.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem6 = Data.item;
                    kind8 = this.kind;
                    switch (kind8) {
                        case Weapon(enumParam426):
                            var13 = enumParam426;
                        case Active(enumParam427):
                            var13 = enumParam427;
                        case Talisman(enumParam428):
                            var13 = enumParam428;
                        case BagItem(enumParam429):
                            var13 = enumParam429;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam430):
                            var13 = enumParam430;
                        case PreciousLoot(enumParam431):
                            var13 = enumParam431;
                        case Meta(enumParam432):
                            var13 = enumParam432;
                        case Perk(enumParam433):
                            var13 = enumParam433;
                        case Skin(enumParam434):
                            var13 = enumParam434;
                        case Head(enumParam435):
                            var13 = enumParam435;
                        case Aspect(enumParam436):
                            var13 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            var13 = enumParam437;
                    }
                    this._itemData = dataItem6.byId.get(var13);
                }
                var12 = langT6.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem7 = Data.item;
                    kind9 = this.kind;
                    switch (kind9) {
                        case Weapon(enumParam438):
                            var13 = enumParam438;
                        case Active(enumParam439):
                            var13 = enumParam439;
                        case Talisman(enumParam440):
                            var13 = enumParam440;
                        case BagItem(enumParam441):
                            var13 = enumParam441;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam442):
                            var13 = enumParam442;
                        case PreciousLoot(enumParam443):
                            var13 = enumParam443;
                        case Meta(enumParam444):
                            var13 = enumParam444;
                        case Perk(enumParam445):
                            var13 = enumParam445;
                        case Skin(enumParam446):
                            var13 = enumParam446;
                        case Head(enumParam447):
                            var13 = enumParam447;
                        case Aspect(enumParam448):
                            var13 = enumParam448;
                        case BossRushStatueUnlock(enumParam449):
                            var13 = enumParam449;
                    }
                    this._itemData = dataItem7.byId.get(var13);
                }
                var12 = langT7.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem8 = Data.item;
                    kind10 = this.kind;
                    switch (kind10) {
                        case Weapon(enumParam450):
                            var13 = enumParam450;
                        case Active(enumParam451):
                            var13 = enumParam451;
                        case Talisman(enumParam452):
                            var13 = enumParam452;
                        case BagItem(enumParam453):
                            var13 = enumParam453;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam454):
                            var13 = enumParam454;
                        case PreciousLoot(enumParam455):
                            var13 = enumParam455;
                        case Meta(enumParam456):
                            var13 = enumParam456;
                        case Perk(enumParam457):
                            var13 = enumParam457;
                        case Skin(enumParam458):
                            var13 = enumParam458;
                        case Head(enumParam459):
                            var13 = enumParam459;
                        case Aspect(enumParam460):
                            var13 = enumParam460;
                        case BossRushStatueUnlock(enumParam461):
                            var13 = enumParam461;
                    }
                    this._itemData = dataItem8.byId.get(var13);
                }
                var12 = langT8.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem9 = Data.item;
                    kind11 = this.kind;
                    switch (kind11) {
                        case Weapon(enumParam462):
                            var13 = enumParam462;
                        case Active(enumParam463):
                            var13 = enumParam463;
                        case Talisman(enumParam464):
                            var13 = enumParam464;
                        case BagItem(enumParam465):
                            var13 = enumParam465;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam466):
                            var13 = enumParam466;
                        case PreciousLoot(enumParam467):
                            var13 = enumParam467;
                        case Meta(enumParam468):
                            var13 = enumParam468;
                        case Perk(enumParam469):
                            var13 = enumParam469;
                        case Skin(enumParam470):
                            var13 = enumParam470;
                        case Head(enumParam471):
                            var13 = enumParam471;
                        case Aspect(enumParam472):
                            var13 = enumParam472;
                        case BossRushStatueUnlock(enumParam473):
                            var13 = enumParam473;
                    }
                    this._itemData = dataItem9.byId.get(var13);
                }
                var12 = langT9.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem10 = Data.item;
                    kind12 = this.kind;
                    switch (kind12) {
                        case Weapon(enumParam474):
                            var13 = enumParam474;
                        case Active(enumParam475):
                            var13 = enumParam475;
                        case Talisman(enumParam476):
                            var13 = enumParam476;
                        case BagItem(enumParam477):
                            var13 = enumParam477;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam478):
                            var13 = enumParam478;
                        case PreciousLoot(enumParam479):
                            var13 = enumParam479;
                        case Meta(enumParam480):
                            var13 = enumParam480;
                        case Perk(enumParam481):
                            var13 = enumParam481;
                        case Skin(enumParam482):
                            var13 = enumParam482;
                        case Head(enumParam483):
                            var13 = enumParam483;
                        case Aspect(enumParam484):
                            var13 = enumParam484;
                        case BossRushStatueUnlock(enumParam485):
                            var13 = enumParam485;
                    }
                    this._itemData = dataItem10.byId.get(var13);
                }
                var12 = langT10.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem11 = Data.item;
                    kind13 = this.kind;
                    switch (kind13) {
                        case Weapon(enumParam486):
                            var13 = enumParam486;
                        case Active(enumParam487):
                            var13 = enumParam487;
                        case Talisman(enumParam488):
                            var13 = enumParam488;
                        case BagItem(enumParam489):
                            var13 = enumParam489;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam490):
                            var13 = enumParam490;
                        case PreciousLoot(enumParam491):
                            var13 = enumParam491;
                        case Meta(enumParam492):
                            var13 = enumParam492;
                        case Perk(enumParam493):
                            var13 = enumParam493;
                        case Skin(enumParam494):
                            var13 = enumParam494;
                        case Head(enumParam495):
                            var13 = enumParam495;
                        case Aspect(enumParam496):
                            var13 = enumParam496;
                        case BossRushStatueUnlock(enumParam497):
                            var13 = enumParam497;
                    }
                    this._itemData = dataItem11.byId.get(var13);
                }
                var12 = langT11.get(this._itemData.gameplayDesc, null);
                var11 = var12;
            case BossRushStatueUnlock(_):
                var11 = null;
        }
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            switch (kind14) {
                case Weapon(enumParam498):
                    var12 = enumParam498;
                case Active(enumParam499):
                    var12 = enumParam499;
                case Talisman(enumParam500):
                    var12 = enumParam500;
                case BagItem(enumParam501):
                    var12 = enumParam501;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam502):
                    var12 = enumParam502;
                case PreciousLoot(enumParam503):
                    var12 = enumParam503;
                case Meta(enumParam504):
                    var12 = enumParam504;
                case Perk(enumParam505):
                    var12 = enumParam505;
                case Skin(enumParam506):
                    var12 = enumParam506;
                case Head(enumParam507):
                    var12 = enumParam507;
                case Aspect(enumParam508):
                    var12 = enumParam508;
                case BossRushStatueUnlock(enumParam509):
                    var12 = enumParam509;
            }
            this._itemData = dataItem12.byId.get(var12);
        }
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this._itemData.props;
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            switch (kind15) {
                case Weapon(enumParam510):
                    var12 = enumParam510;
                case Active(enumParam511):
                    var12 = enumParam511;
                case Talisman(enumParam512):
                    var12 = enumParam512;
                case BagItem(enumParam513):
                    var12 = enumParam513;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam514):
                    var12 = enumParam514;
                case PreciousLoot(enumParam515):
                    var12 = enumParam515;
                case Meta(enumParam516):
                    var12 = enumParam516;
                case Perk(enumParam517):
                    var12 = enumParam517;
                case Skin(enumParam518):
                    var12 = enumParam518;
                case Head(enumParam519):
                    var12 = enumParam519;
                case Aspect(enumParam520):
                    var12 = enumParam520;
                case BossRushStatueUnlock(enumParam521):
                    var12 = enumParam521;
            }
            this._itemData = dataItem13.byId.get(var12);
        }
        var desc: String = this._replaceVars(var11, [props2, this._itemData.commonProps], null, extraTier);
        return (desc != null ? desc : "");
    }

    public function getAmbiantDesc(): String {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var11: String = "";
        var var10: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var12: String = "";
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var kind2: tool.InventItemKind = this.kind;
        switch (kind2) {
            case Weapon(_):
                var langT: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem = Data.item;
                    kind3 = this.kind;
                    switch (kind3) {
                        case Weapon(enumParam389):
                            var11 = enumParam389;
                        case Active(enumParam390):
                            var11 = enumParam390;
                        case Talisman(enumParam391):
                            var11 = enumParam391;
                        case BagItem(enumParam392):
                            var11 = enumParam392;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam393):
                            var11 = enumParam393;
                        case PreciousLoot(enumParam394):
                            var11 = enumParam394;
                        case Meta(enumParam395):
                            var11 = enumParam395;
                        case Perk(enumParam396):
                            var11 = enumParam396;
                        case Skin(enumParam397):
                            var11 = enumParam397;
                        case Head(enumParam398):
                            var11 = enumParam398;
                        case Aspect(enumParam399):
                            var11 = enumParam399;
                        case BossRushStatueUnlock(enumParam400):
                            var11 = enumParam400;
                    }
                    this._itemData = dataItem.byId.get(var11);
                }
                var11 = langT.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Active(_):
                var langT2: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = this.kind;
                    switch (kind4) {
                        case Weapon(enumParam401):
                            var12 = enumParam401;
                        case Active(enumParam402):
                            var12 = enumParam402;
                        case Talisman(enumParam403):
                            var12 = enumParam403;
                        case BagItem(enumParam404):
                            var12 = enumParam404;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam405):
                            var12 = enumParam405;
                        case PreciousLoot(enumParam406):
                            var12 = enumParam406;
                        case Meta(enumParam407):
                            var12 = enumParam407;
                        case Perk(enumParam408):
                            var12 = enumParam408;
                        case Skin(enumParam409):
                            var12 = enumParam409;
                        case Head(enumParam410):
                            var12 = enumParam410;
                        case Aspect(enumParam411):
                            var12 = enumParam411;
                        case BossRushStatueUnlock(enumParam412):
                            var12 = enumParam412;
                    }
                    this._itemData = dataItem2.byId.get(var12);
                }
                var11 = langT2.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Talisman(_):
                var langT3: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem3 = Data.item;
                    kind5 = this.kind;
                    switch (kind5) {
                        case Weapon(enumParam413):
                            var12 = enumParam413;
                        case Active(enumParam414):
                            var12 = enumParam414;
                        case Talisman(enumParam415):
                            var12 = enumParam415;
                        case BagItem(enumParam416):
                            var12 = enumParam416;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam417):
                            var12 = enumParam417;
                        case PreciousLoot(enumParam418):
                            var12 = enumParam418;
                        case Meta(enumParam419):
                            var12 = enumParam419;
                        case Perk(enumParam420):
                            var12 = enumParam420;
                        case Skin(enumParam421):
                            var12 = enumParam421;
                        case Head(enumParam422):
                            var12 = enumParam422;
                        case Aspect(enumParam423):
                            var12 = enumParam423;
                        case BossRushStatueUnlock(enumParam424):
                            var12 = enumParam424;
                    }
                    this._itemData = dataItem3.byId.get(var12);
                }
                var11 = langT3.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case BagItem(_):
                var langT4: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem4 = Data.item;
                    kind6 = this.kind;
                    switch (kind6) {
                        case Weapon(enumParam425):
                            var12 = enumParam425;
                        case Active(enumParam426):
                            var12 = enumParam426;
                        case Talisman(enumParam427):
                            var12 = enumParam427;
                        case BagItem(enumParam428):
                            var12 = enumParam428;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam429):
                            var12 = enumParam429;
                        case PreciousLoot(enumParam430):
                            var12 = enumParam430;
                        case Meta(enumParam431):
                            var12 = enumParam431;
                        case Perk(enumParam432):
                            var12 = enumParam432;
                        case Skin(enumParam433):
                            var12 = enumParam433;
                        case Head(enumParam434):
                            var12 = enumParam434;
                        case Aspect(enumParam435):
                            var12 = enumParam435;
                        case BossRushStatueUnlock(enumParam436):
                            var12 = enumParam436;
                    }
                    this._itemData = dataItem4.byId.get(var12);
                }
                var11 = langT4.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case __D_Passive:
                var10 = null;
            case Consumable(_):
                var langT5: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem5 = Data.item;
                    kind7 = this.kind;
                    switch (kind7) {
                        case Weapon(enumParam437):
                            var12 = enumParam437;
                        case Active(enumParam438):
                            var12 = enumParam438;
                        case Talisman(enumParam439):
                            var12 = enumParam439;
                        case BagItem(enumParam440):
                            var12 = enumParam440;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam441):
                            var12 = enumParam441;
                        case PreciousLoot(enumParam442):
                            var12 = enumParam442;
                        case Meta(enumParam443):
                            var12 = enumParam443;
                        case Perk(enumParam444):
                            var12 = enumParam444;
                        case Skin(enumParam445):
                            var12 = enumParam445;
                        case Head(enumParam446):
                            var12 = enumParam446;
                        case Aspect(enumParam447):
                            var12 = enumParam447;
                        case BossRushStatueUnlock(enumParam448):
                            var12 = enumParam448;
                    }
                    this._itemData = dataItem5.byId.get(var12);
                }
                var11 = langT5.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case PreciousLoot(_):
                var langT6: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem6 = Data.item;
                    kind8 = this.kind;
                    switch (kind8) {
                        case Weapon(enumParam449):
                            var12 = enumParam449;
                        case Active(enumParam450):
                            var12 = enumParam450;
                        case Talisman(enumParam451):
                            var12 = enumParam451;
                        case BagItem(enumParam452):
                            var12 = enumParam452;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam453):
                            var12 = enumParam453;
                        case PreciousLoot(enumParam454):
                            var12 = enumParam454;
                        case Meta(enumParam455):
                            var12 = enumParam455;
                        case Perk(enumParam456):
                            var12 = enumParam456;
                        case Skin(enumParam457):
                            var12 = enumParam457;
                        case Head(enumParam458):
                            var12 = enumParam458;
                        case Aspect(enumParam459):
                            var12 = enumParam459;
                        case BossRushStatueUnlock(enumParam460):
                            var12 = enumParam460;
                    }
                    this._itemData = dataItem6.byId.get(var12);
                }
                var11 = langT6.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Meta(_):
                var langT7: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem7 = Data.item;
                    kind9 = this.kind;
                    switch (kind9) {
                        case Weapon(enumParam461):
                            var12 = enumParam461;
                        case Active(enumParam462):
                            var12 = enumParam462;
                        case Talisman(enumParam463):
                            var12 = enumParam463;
                        case BagItem(enumParam464):
                            var12 = enumParam464;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam465):
                            var12 = enumParam465;
                        case PreciousLoot(enumParam466):
                            var12 = enumParam466;
                        case Meta(enumParam467):
                            var12 = enumParam467;
                        case Perk(enumParam468):
                            var12 = enumParam468;
                        case Skin(enumParam469):
                            var12 = enumParam469;
                        case Head(enumParam470):
                            var12 = enumParam470;
                        case Aspect(enumParam471):
                            var12 = enumParam471;
                        case BossRushStatueUnlock(enumParam472):
                            var12 = enumParam472;
                    }
                    this._itemData = dataItem7.byId.get(var12);
                }
                var11 = langT7.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Perk(_):
                var langT8: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem8 = Data.item;
                    kind10 = this.kind;
                    switch (kind10) {
                        case Weapon(enumParam473):
                            var12 = enumParam473;
                        case Active(enumParam474):
                            var12 = enumParam474;
                        case Talisman(enumParam475):
                            var12 = enumParam475;
                        case BagItem(enumParam476):
                            var12 = enumParam476;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam477):
                            var12 = enumParam477;
                        case PreciousLoot(enumParam478):
                            var12 = enumParam478;
                        case Meta(enumParam479):
                            var12 = enumParam479;
                        case Perk(enumParam480):
                            var12 = enumParam480;
                        case Skin(enumParam481):
                            var12 = enumParam481;
                        case Head(enumParam482):
                            var12 = enumParam482;
                        case Aspect(enumParam483):
                            var12 = enumParam483;
                        case BossRushStatueUnlock(enumParam484):
                            var12 = enumParam484;
                    }
                    this._itemData = dataItem8.byId.get(var12);
                }
                var11 = langT8.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Skin(_):
                var langT9: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem9 = Data.item;
                    kind11 = this.kind;
                    switch (kind11) {
                        case Weapon(enumParam485):
                            var12 = enumParam485;
                        case Active(enumParam486):
                            var12 = enumParam486;
                        case Talisman(enumParam487):
                            var12 = enumParam487;
                        case BagItem(enumParam488):
                            var12 = enumParam488;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam489):
                            var12 = enumParam489;
                        case PreciousLoot(enumParam490):
                            var12 = enumParam490;
                        case Meta(enumParam491):
                            var12 = enumParam491;
                        case Perk(enumParam492):
                            var12 = enumParam492;
                        case Skin(enumParam493):
                            var12 = enumParam493;
                        case Head(enumParam494):
                            var12 = enumParam494;
                        case Aspect(enumParam495):
                            var12 = enumParam495;
                        case BossRushStatueUnlock(enumParam496):
                            var12 = enumParam496;
                    }
                    this._itemData = dataItem9.byId.get(var12);
                }
                var11 = langT9.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Head(_):
                var langT10: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem10 = Data.item;
                    kind12 = this.kind;
                    switch (kind12) {
                        case Weapon(enumParam497):
                            var12 = enumParam497;
                        case Active(enumParam498):
                            var12 = enumParam498;
                        case Talisman(enumParam499):
                            var12 = enumParam499;
                        case BagItem(enumParam500):
                            var12 = enumParam500;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam501):
                            var12 = enumParam501;
                        case PreciousLoot(enumParam502):
                            var12 = enumParam502;
                        case Meta(enumParam503):
                            var12 = enumParam503;
                        case Perk(enumParam504):
                            var12 = enumParam504;
                        case Skin(enumParam505):
                            var12 = enumParam505;
                        case Head(enumParam506):
                            var12 = enumParam506;
                        case Aspect(enumParam507):
                            var12 = enumParam507;
                        case BossRushStatueUnlock(enumParam508):
                            var12 = enumParam508;
                    }
                    this._itemData = dataItem10.byId.get(var12);
                }
                var11 = langT10.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case Aspect(_):
                var langT11: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem11 = Data.item;
                    kind13 = this.kind;
                    switch (kind13) {
                        case Weapon(enumParam509):
                            var12 = enumParam509;
                        case Active(enumParam510):
                            var12 = enumParam510;
                        case Talisman(enumParam511):
                            var12 = enumParam511;
                        case BagItem(enumParam512):
                            var12 = enumParam512;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam513):
                            var12 = enumParam513;
                        case PreciousLoot(enumParam514):
                            var12 = enumParam514;
                        case Meta(enumParam515):
                            var12 = enumParam515;
                        case Perk(enumParam516):
                            var12 = enumParam516;
                        case Skin(enumParam517):
                            var12 = enumParam517;
                        case Head(enumParam518):
                            var12 = enumParam518;
                        case Aspect(enumParam519):
                            var12 = enumParam519;
                        case BossRushStatueUnlock(enumParam520):
                            var12 = enumParam520;
                    }
                    this._itemData = dataItem11.byId.get(var12);
                }
                var11 = langT11.get(this._itemData.ambiantDesc, null);
                var10 = var11;
            case BossRushStatueUnlock(_):
                var langT12: GetText = Lang.t;
                if (this._itemData == null) {
                    dataItem12 = Data.item;
                    kind14 = this.kind;
                    switch (kind14) {
                        case Weapon(enumParam521):
                            var12 = enumParam521;
                        case Active(enumParam522):
                            var12 = enumParam522;
                        case Talisman(enumParam523):
                            var12 = enumParam523;
                        case BagItem(enumParam524):
                            var12 = enumParam524;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam525):
                            var12 = enumParam525;
                        case PreciousLoot(enumParam526):
                            var12 = enumParam526;
                        case Meta(enumParam527):
                            var12 = enumParam527;
                        case Perk(enumParam528):
                            var12 = enumParam528;
                        case Skin(enumParam529):
                            var12 = enumParam529;
                        case Head(enumParam530):
                            var12 = enumParam530;
                        case Aspect(enumParam531):
                            var12 = enumParam531;
                        case BossRushStatueUnlock(enumParam532):
                            var12 = enumParam532;
                    }
                    this._itemData = dataItem12.byId.get(var12);
                }
                var11 = langT12.get(this._itemData.ambiantDesc, null);
                var10 = var11;
        }
        if (this._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind15: tool.InventItemKind = this.kind;
            switch (kind15) {
                case Weapon(enumParam533):
                    var11 = enumParam533;
                case Active(enumParam534):
                    var11 = enumParam534;
                case Talisman(enumParam535):
                    var11 = enumParam535;
                case BagItem(enumParam536):
                    var11 = enumParam536;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam537):
                    var11 = enumParam537;
                case PreciousLoot(enumParam538):
                    var11 = enumParam538;
                case Meta(enumParam539):
                    var11 = enumParam539;
                case Perk(enumParam540):
                    var11 = enumParam540;
                case Skin(enumParam541):
                    var11 = enumParam541;
                case Head(enumParam542):
                    var11 = enumParam542;
                case Aspect(enumParam543):
                    var11 = enumParam543;
                case BossRushStatueUnlock(enumParam544):
                    var11 = enumParam544;
            }
            this._itemData = dataItem13.byId.get(var11);
        }
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this._itemData.props;
        if (this._itemData == null) {
            var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind16: tool.InventItemKind = this.kind;
            switch (kind16) {
                case Weapon(enumParam545):
                    var11 = enumParam545;
                case Active(enumParam546):
                    var11 = enumParam546;
                case Talisman(enumParam547):
                    var11 = enumParam547;
                case BagItem(enumParam548):
                    var11 = enumParam548;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam549):
                    var11 = enumParam549;
                case PreciousLoot(enumParam550):
                    var11 = enumParam550;
                case Meta(enumParam551):
                    var11 = enumParam551;
                case Perk(enumParam552):
                    var11 = enumParam552;
                case Skin(enumParam553):
                    var11 = enumParam553;
                case Head(enumParam554):
                    var11 = enumParam554;
                case Aspect(enumParam555):
                    var11 = enumParam555;
                case BossRushStatueUnlock(enumParam556):
                    var11 = enumParam556;
            }
            this._itemData = dataItem14.byId.get(var11);
        }
        return this._replaceVars(var10, [props2, this._itemData.commonProps], null, null);
    }

    public function getAffixDesc(k: String): String {
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get(k);
        return this._replaceVars(Lang.t.get(inf.desc, null), [inf.props], true, null);
    }

    public function _replaceVars(str: String, props: Array<Dynamic>, isAffix: Null<Bool> = false, extraTier: Null<Int> = 0): String {
        var hero: en.Hero;
        var var21: String = "";
        var var84: Int;
        var var27: Int;
        var var90: Int;
        var k: String;
        var var95: Int;
        var partProp: Dynamic;
        var var97: Int;
        var length2: Int;
        var p: Dynamic;
        var field2: Dynamic;
        var var114: Float;
        var infCommonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var infCommonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsActcdr: Float;
        var var121: Int;
        var var122: Float;
        var infCommonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var var126: Float;
        var var127: Float;
        var v: Float;
        var var3614: Float;
        var var128: Int;
        var charAt2: String;
        var var134: Float;
        var typeof2: Type.ValueType;
        var var158: String;
        var var159: Int;
        var substr2: String;
        var var163: String;
        var parseInt2: Null<Int>;
        var var165: Int;
        var var50: Array<Float>;
        var length3: Int;
        var var139: Int;
        var var143: Int;
        var var145: Float;
        var var149: Int;
        var var151: Float;
        var infCommonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var var170: Float;
        var typeof3: Type.ValueType;
        var var201: String;
        var var202: Int;
        var substr3: String;
        var var206: String;
        var parseInt3: Null<Int>;
        var var208: Int;
        var var178: Array<Float>;
        var length4: Int;
        var var181: Int;
        var var186: Int;
        var var188: Float;
        var var192: Int;
        var var194: Float;
        var var209: Dynamic;
        var infCommonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap: Float;
        var var216: Float;
        var damageBonus: Float;
        var var3613: Float;
        var var221: Int;
        var charAt3: String;
        var var223: String;
        var kind4: tool.InventItemKind;
        var var240: String;
        var var241: String;
        var kind3: tool.InventItemKind;
        var var53: String = "";
        var var389: String;
        var var391: String;
        var kind5: tool.InventItemKind;
        var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var field3: Dynamic;
        var var412: Float;
        var prct: Float;
        var typeof4: Type.ValueType;
        var var443: String;
        var var444: Int;
        var substr4: String;
        var var448: String;
        var parseInt4: Null<Int>;
        var var450: Int;
        var var420: Array<Float>;
        var length5: Int;
        var var423: Int;
        var var428: Int;
        var var430: Float;
        var var434: Int;
        var var436: Float;
        var heroMaxLife: Int;
        var var452: Float;
        var var453: Float;
        var var456: Int;
        var var457: Float;
        var var459: Int;
        var v1: Float;
        var var463: Int;
        var var464: Float;
        var var466: Int;
        var var468: Float;
        var var472: Int;
        var var473: Float;
        var var475: Int;
        var var479: Int;
        var var480: Float;
        var var482: Int;
        var v2: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var field4: Dynamic;
        var var488: Float;
        var typeof5: Type.ValueType;
        var var519: String;
        var var520: Int;
        var substr5: String;
        var var524: String;
        var parseInt5: Null<Int>;
        var var526: Int;
        var var496: Array<Float>;
        var length6: Int;
        var var499: Int;
        var var504: Int;
        var var506: Float;
        var var510: Int;
        var var512: Float;
        var heroMaxLife2: Int;
        var var528: Float;
        var var529: Float;
        var var533: Int;
        var var534: Float;
        var var536: Int;
        var var540: Int;
        var var541: Float;
        var var543: Int;
        var var545: Float;
        var var549: Int;
        var var550: Float;
        var var552: Int;
        var var556: Int;
        var var557: Float;
        var var559: Int;
        var infCommonProps6: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsCustomScaling: Float;
        var var565: Int;
        var var566: Float;
        var var568: Float;
        var infCommonProps7: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap2: Float;
        var var573: Float;
        var scale: Float;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var field5: Dynamic;
        var var577: Float;
        var typeof6: Type.ValueType;
        var var607: String;
        var var608: Int;
        var substr6: String;
        var var612: String;
        var parseInt6: Null<Int>;
        var var614: Int;
        var var585: Array<Float>;
        var length7: Int;
        var var588: Int;
        var var593: Int;
        var var595: Float;
        var var599: Int;
        var var57: Float;
        var var615: Float;
        var var616: Int;
        var var617: Int;
        var var618: Float;
        var var619: Int;
        var var3611: Float;
        var var622: Float;
        var typeof7: Type.ValueType;
        var var653: String;
        var var654: Int;
        var substr7: String;
        var var658: String;
        var parseInt7: Null<Int>;
        var var660: Int;
        var var630: Array<Float>;
        var length8: Int;
        var var633: Int;
        var var638: Int;
        var var640: Float;
        var var644: Int;
        var var646: Float;
        var infCommonProps8: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsCustomScaling2: Float;
        var var665: Int;
        var var666: Float;
        var infCommonProps9: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap3: Float;
        var var678: Float;
        var var3710: Float;
        var var680: Float;
        var typeof8: Type.ValueType;
        var var711: String;
        var var712: Int;
        var substr8: String;
        var var716: String;
        var parseInt8: Null<Int>;
        var var718: Int;
        var var688: Array<Float>;
        var length9: Int;
        var var691: Int;
        var var696: Int;
        var var698: Float;
        var var702: Int;
        var var704: Float;
        var infCommonProps10: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsCustomScaling3: Float;
        var var723: Int;
        var var724: Float;
        var var726: Float;
        var infCommonProps11: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap4: Float;
        var var731: Float;
        var typeof9: Type.ValueType;
        var var767: String;
        var var768: Int;
        var substr9: String;
        var var772: String;
        var parseInt9: Null<Int>;
        var var774: Int;
        var var775: Float;
        var var743: Array<Float>;
        var length10: Int;
        var var746: Int;
        var var748: Float;
        var var752: Int;
        var var754: Float;
        var var758: Int;
        var var760: Float;
        var resolve2: Dynamic;
        var var60: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var value02: Dynamic;
        var var783: String;
        var var785: String;
        var kind6: tool.InventItemKind;
        var var804: Float;
        var typeof10: Type.ValueType;
        var var835: String;
        var var836: Int;
        var substr10: String;
        var var840: String;
        var parseInt10: Null<Int>;
        var var842: Int;
        var var812: Array<Float>;
        var length11: Int;
        var var815: Int;
        var var820: Int;
        var var822: Float;
        var var826: Int;
        var var828: Float;
        var infCommonProps12: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsCustomScaling4: Float;
        var var847: Int;
        var var848: Float;
        var infCommonProps13: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap5: Float;
        var var860: Float;
        var var3610: Float;
        var infProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsLimit: Float;
        var infProps5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsCount: Int;
        var var868: Float;
        var infProps6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsFrict: Float;
        var var873: Int;
        var var874: Float;
        var var875: Float;
        var var876: Float;
        var var877: Float;
        var var881: Int;
        var var882: Float;
        var var883: Int;
        var max: Int;
        var var887: Int;
        var var888: Float;
        var var890: Int;
        var var891: Int;
        var var894: String;
        var var896: String;
        var kind7: tool.InventItemKind;
        var var914: Float;
        var typeof11: Type.ValueType;
        var var945: String;
        var var946: Int;
        var substr11: String;
        var var950: String;
        var parseInt11: Null<Int>;
        var var952: Int;
        var var922: Array<Float>;
        var length12: Int;
        var var925: Int;
        var var930: Int;
        var var932: Float;
        var var936: Int;
        var var938: Float;
        var infCommonProps14: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsCustomScaling5: Float;
        var var957: Int;
        var var958: Float;
        var var960: Float;
        var var963: Float;
        var typeof12: Type.ValueType;
        var var999: String;
        var var1000: Int;
        var substr12: String;
        var var1004: String;
        var parseInt12: Null<Int>;
        var var1006: Int;
        var var1007: Float;
        var var975: Array<Float>;
        var length13: Int;
        var var978: Int;
        var var980: Float;
        var var984: Int;
        var var986: Float;
        var var990: Int;
        var var992: Float;
        var infCommonProps15: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var commonPropsScaledValueCap6: Float;
        var var3612: Float;
        var var1011: Int;
        var charAt4: String;
        var prettifyPrice2: Int;
        var var1016: Float;
        var var3615: Float;
        var var36: Float;
        var var101: Int;
        var var37: Float;
        var var102: Int;
        var var103: Float;
        var var106: Float;
        var var111: Int;
        var var112: Float;
        var var1017: Bool;
        var var1023: String;
        var indexOf2: Int;
        var indexOf3: Int;
        var indexOf4: Int;
        var var1033: Bool;
        var var24: en.Hero;
        var var1039: Bool;
        var var1044: en.Hero;
        var var1048: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var1049: haxe.ds.StringMap<Dynamic>;
        var var1051: Dynamic;
        var var41: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1052: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var1053: Null<Float>;
        var var1054: Float;
        var var3616: Float;
        var var3617: Float;
        var var1057: tool.InventItemKind;
        var var1076: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var1077: Null<Float>;
        var var1078: Float;
        var var3618: Float;
        var var3619: Float;
        var var3623: Float;
        var var3620: Float;
        var var3621: Float;
        var var3622: Float;
        var var3627: Float;
        var var3624: Float;
        var var3625: Float;
        var var3626: Float;
        var infCommonProps16: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var var1087: Int;
        var var1088: Float;
        var var1090: Int;
        var var1095: Int;
        var var1096: Float;
        var var1098: Int;
        var var3628: Float;
        var var1103: Int;
        var var1112: Float;
        var var1114: Float;
        var var1115: Float;
        var var1116: Float;
        var var1130: Float;
        var var64: hl.Ref<Int>;
        var var1131: hl.Bytes;
        var var1133: String;
        if (str == null || str.indexOf("::", null) < 0 || props == null) {
            return str;
        }
        var parts: Array<String> = str.split("::");
        var i: Int = 0;
        var out: String = "";
        if (pr.Game.ME != null) {
            hero = pr.Game.ME.hero;
        } else {
            hero = null;
        }
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam1041):
                    var21 = enumParam1041;
                case Active(enumParam1042):
                    var21 = enumParam1042;
                case Talisman(enumParam1043):
                    var21 = enumParam1043;
                case BagItem(enumParam1044):
                    var21 = enumParam1044;
                case __D_Passive:
                    var21 = null;
                case Consumable(enumParam1045):
                    var21 = enumParam1045;
                case PreciousLoot(enumParam1046):
                    var21 = enumParam1046;
                case Meta(enumParam1047):
                    var21 = enumParam1047;
                case Perk(enumParam1048):
                    var21 = enumParam1048;
                case Skin(enumParam1049):
                    var21 = enumParam1049;
                case Head(enumParam1050):
                    var21 = enumParam1050;
                case Aspect(enumParam1051):
                    var21 = enumParam1051;
                case BossRushStatueUnlock(enumParam1052):
                    var21 = enumParam1052;
            }
            this._itemData = dataItem.byId.get(var21);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (hero == null) {
            var84 = tool.InventItem.DEFAULT_TIER_IF_NULL;
        } else {
            var84 = hero.getRelevantTierFor(this);
        }
        var t: Int = var84 + cast(extraTier, Int);
        for (e in parts) {
            var27 = i % 2;
            if (var27 == 0) {
                var21 = out + e;
                out = var21;
                i++;
            } else {
                var90 = 0;
                var21 = e.charAt(0);
                if (var21 != "+" && e.charAt(0) != "*" && e.charAt(0) != "$") {
                    k = e;
                } else {
                    var95 = 1;
                    k = e.substr(1, null);
                }
                partProp = Math.NaN;
                var97 = 0;
                while (true) {
                    length2 = props.length;
                    if (var97 >= length2) {
                        break;
                    }
                    p = props[var97];
                    var97++;
                    if (Reflect.hasField(p, k)) {
                        field2 = Reflect.field(p, k);
                        partProp = field2;
                        break;
                    }
                }
                if (e != "cdr" && e != "cdrg") {
                    if (e == "actcdr") {
                        if (inf.commonProps.scaledValueCap == null) {
                            var114 = 999.0;
                        } else {
                            infCommonProps = inf.commonProps;
                            var114 = cast(inf.commonProps.scaledValueCap, Float);
                        }
                        infCommonProps2 = inf.commonProps;
                        commonPropsActcdr = cast(inf.commonProps.actcdr, Float);
                        var121 = t - 1;
                        var122 = var121;
                        infCommonProps3 = inf.commonProps;
                        var126 = commonPropsActcdr + var122 * cast(inf.commonProps.actcdrIncPerTier, Float);
                        if (var126 < var114) {
                            var127 = var126;
                        } else {
                            var127 = var114;
                        }
                        v = var127;
                        var3614 = v;
                    } else {
                        var128 = 0;
                        charAt2 = e.charAt(0);
                        if (charAt2 == "+") {
                            if (inf.commonProps.customScaling != null && !cast(isAffix, Bool)) {
                                if (partProp == null) {
                                    var134 = 0.0;
                                } else {
                                    typeof2 = Type.typeof(partProp);
                                    switch (typeof2) {
                                        case TInt, TFloat:
                                            var134 = cast(partProp, Float);
                                        case TBool:
                                            var134 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                        case TClass(var47):
                                            if (var47 != hl.types.ArrayBase) {
                                                if (var47 != String) {
                                                    var134 = 0.0;
                                                } else {
                                                    if (partProp == null) {
                                                        var158 = null;
                                                    } else {
                                                        var158 = Std.string(partProp);
                                                    }
                                                    var159 = 1;
                                                    substr2 = var158.substr(1, 999);
                                                    var163 = "0x" + substr2;
                                                    parseInt2 = Std.parseInt(var163);
                                                    var165 = cast(parseInt2, Int);
                                                    var134 = var165;
                                                }
                                            } else {
                                                var50 = partProp;
                                                length3 = var50.length;
                                                if (length3 == 1) {
                                                    var139 = 0;
                                                    var134 = var50[0];
                                                } else {
                                                    var143 = 0;
                                                    var145 = var50[0];
                                                    var149 = 1;
                                                    var151 = var50[1];
                                                    var134 = (var145 + var151) * 0.5;
                                                }
                                            }
                                        default:
                                            var134 = 0.0;
                                    }
                                }
                                infCommonProps4 = inf.commonProps;
                                v = Const.scaleValueToTier(var134, t, cast(inf.commonProps.customScaling, Float));
                            } else {
                                if (partProp == null) {
                                    var170 = 0.0;
                                } else {
                                    typeof3 = Type.typeof(partProp);
                                    switch (typeof3) {
                                        case TInt, TFloat:
                                            var170 = cast(partProp, Float);
                                        case TBool:
                                            var170 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                        case TClass(var175):
                                            if (var175 != hl.types.ArrayBase) {
                                                if (var175 != String) {
                                                    var170 = 0.0;
                                                } else {
                                                    if (partProp == null) {
                                                        var201 = null;
                                                    } else {
                                                        var201 = Std.string(partProp);
                                                    }
                                                    var202 = 1;
                                                    substr3 = var201.substr(1, 999);
                                                    var206 = "0x" + substr3;
                                                    parseInt3 = Std.parseInt(var206);
                                                    var208 = cast(parseInt3, Int);
                                                    var170 = var208;
                                                }
                                            } else {
                                                var178 = partProp;
                                                length4 = var178.length;
                                                if (length4 == 1) {
                                                    var181 = 0;
                                                    var170 = var178[0];
                                                } else {
                                                    var186 = 0;
                                                    var188 = var178[0];
                                                    var192 = 1;
                                                    var194 = var178[1];
                                                    var170 = (var188 + var194) * 0.5;
                                                }
                                            }
                                        default:
                                            var170 = 0.0;
                                    }
                                }
                                var209 = var170;
                                v = Const.scaleHeroValueToTier(var209, t);
                            }
                            if (inf.commonProps.scaledValueCap != null && !cast(isAffix, Bool)) {
                                infCommonProps5 = inf.commonProps;
                                commonPropsScaledValueCap = cast(inf.commonProps.scaledValueCap, Float);
                                if (v >= commonPropsScaledValueCap) {
                                    v = commonPropsScaledValueCap;
                                }
                            }
                            var216 = v;
                            damageBonus = this.getDamageBonus();
                            v = var216 * (1.0 + damageBonus);
                            var3613 = v;
                        } else {
                            var221 = 0;
                            charAt3 = e.charAt(0);
                            var223 = "*";
                            if (charAt3 == "*") {
                                kind4 = this.kind;
                                switch (kind4) {
                                    case Weapon(enumParam1053):
                                        var223 = enumParam1053;
                                    case Active(enumParam1054):
                                        var223 = enumParam1054;
                                    case Talisman(enumParam1055):
                                        var223 = enumParam1055;
                                    case BagItem(enumParam1056):
                                        var223 = enumParam1056;
                                    case __D_Passive:
                                        var223 = null;
                                    case Consumable(enumParam1057):
                                        var223 = enumParam1057;
                                    case PreciousLoot(enumParam1058):
                                        var223 = enumParam1058;
                                    case Meta(enumParam1059):
                                        var223 = enumParam1059;
                                    case Perk(enumParam1060):
                                        var223 = enumParam1060;
                                    case Skin(enumParam1061):
                                        var223 = enumParam1061;
                                    case Head(enumParam1062):
                                        var223 = enumParam1062;
                                    case Aspect(enumParam1063):
                                        var223 = enumParam1063;
                                    case BossRushStatueUnlock(enumParam1064):
                                        var223 = enumParam1064;
                                }
                                if (var223 == null) {
                                    var240 = "Missing specific scaling method for field " + k;
                                    var241 = var240 + " in ";
                                    kind3 = this.kind;
                                    switch (kind3) {
                                        case Weapon(enumParam1065):
                                            var53 = enumParam1065;
                                        case Active(enumParam1066):
                                            var53 = enumParam1066;
                                        case Talisman(enumParam1067):
                                            var53 = enumParam1067;
                                        case BagItem(enumParam1068):
                                            var53 = enumParam1068;
                                        case __D_Passive:
                                            var53 = null;
                                        case Consumable(enumParam1069):
                                            var53 = enumParam1069;
                                        case PreciousLoot(enumParam1070):
                                            var53 = enumParam1070;
                                        case Meta(enumParam1071):
                                            var53 = enumParam1071;
                                        case Perk(enumParam1072):
                                            var53 = enumParam1072;
                                        case Skin(enumParam1073):
                                            var53 = enumParam1073;
                                        case Head(enumParam1074):
                                            var53 = enumParam1074;
                                        case Aspect(enumParam1075):
                                            var53 = enumParam1075;
                                        case BossRushStatueUnlock(enumParam1076):
                                            var53 = enumParam1076;
                                    }
                                    throw var241 + var53;
                                }
                                switch (var223) {
                                    case "DiverseDeckJuggernaut":
                                        v = 0.0;
                                        if (k == "count") {
                                            infProps = inf.props;
                                            field3 = Reflect.field(inf.props, "prct3");
                                            if (field3 == null) {
                                                var412 = 0.0;
                                                prct = 0.0;
                                            } else {
                                                typeof4 = Type.typeof(field3);
                                                switch (typeof4) {
                                                    case TInt, TFloat:
                                                        var412 = cast(field3, Float);
                                                        prct = var412;
                                                    case TBool:
                                                        var412 = (cast(field3, Bool) == true ? 1.0 : 0.0);
                                                        prct = var412;
                                                    case TClass(var417):
                                                        if (var417 != hl.types.ArrayBase) {
                                                            if (var417 != String) {
                                                                var412 = 0.0;
                                                                prct = 0.0;
                                                            } else {
                                                                if (field3 == null) {
                                                                    var443 = null;
                                                                } else {
                                                                    var443 = Std.string(field3);
                                                                }
                                                                var444 = 1;
                                                                substr4 = var443.substr(1, 999);
                                                                var448 = "0x" + substr4;
                                                                parseInt4 = Std.parseInt(var448);
                                                                var450 = cast(parseInt4, Int);
                                                                var412 = var450;
                                                                prct = var412;
                                                            }
                                                        } else {
                                                            var420 = field3;
                                                            length5 = var420.length;
                                                            if (length5 == 1) {
                                                                var423 = 0;
                                                                var412 = var420[0];
                                                            } else {
                                                                var428 = 0;
                                                                var430 = var420[0];
                                                                var434 = 1;
                                                                var436 = var420[1];
                                                                var412 = (var430 + var436) * 0.5;
                                                            }
                                                            prct = var412;
                                                        }
                                                    default:
                                                        var412 = 0.0;
                                                        prct = 0.0;
                                                }
                                            }
                                            if (hero != null) {
                                                heroMaxLife = hero.maxLife;
                                                var452 = heroMaxLife;
                                                var453 = var412 * var452;
                                                if (var453 > 0.0) {
                                                    var456 = Std.int(var453 + 0.5);
                                                    var457 = var456;
                                                    var459 = (var457 < var453 ? var456 + 1 : var456);
                                                    v1 = var459;
                                                } else {
                                                    if (var453 < 0.0) {
                                                        var463 = Std.int(var453 - 0.5);
                                                        var464 = var463;
                                                        var466 = (var464 < var453 ? var463 + 1 : var463);
                                                        v1 = var466;
                                                    } else {
                                                        v1 = 0.0;
                                                    }
                                                }
                                            } else {
                                                var468 = 100.0 * prct;
                                                if (100.0 * prct > 0.0) {
                                                    var472 = Std.int(var468 + 0.5);
                                                    var473 = var472;
                                                    var475 = (var473 < var468 ? var472 + 1 : var472);
                                                    v1 = var475;
                                                } else {
                                                    if (var468 < 0.0) {
                                                        var479 = Std.int(var468 - 0.5);
                                                        var480 = var479;
                                                        var482 = (var480 < var468 ? var479 + 1 : var479);
                                                        v1 = var482;
                                                    } else {
                                                        v1 = 0.0;
                                                    }
                                                }
                                            }
                                            v2 = v1;
                                        } else {
                                            if (k == "life") {
                                                infProps2 = inf.props;
                                                field4 = Reflect.field(inf.props, "prct2");
                                                if (field4 == null) {
                                                    var488 = 0.0;
                                                    prct = 0.0;
                                                } else {
                                                    typeof5 = Type.typeof(field4);
                                                    switch (typeof5) {
                                                        case TInt, TFloat:
                                                            var488 = cast(field4, Float);
                                                            prct = var488;
                                                        case TBool:
                                                            var488 = (cast(field4, Bool) == true ? 1.0 : 0.0);
                                                            prct = var488;
                                                        case TClass(var493):
                                                            if (var493 != hl.types.ArrayBase) {
                                                                if (var493 != String) {
                                                                    var488 = 0.0;
                                                                    prct = 0.0;
                                                                } else {
                                                                    if (field4 == null) {
                                                                        var519 = null;
                                                                    } else {
                                                                        var519 = Std.string(field4);
                                                                    }
                                                                    var520 = 1;
                                                                    substr5 = var519.substr(1, 999);
                                                                    var524 = "0x" + substr5;
                                                                    parseInt5 = Std.parseInt(var524);
                                                                    var526 = cast(parseInt5, Int);
                                                                    var488 = var526;
                                                                    prct = var488;
                                                                }
                                                            } else {
                                                                var496 = field4;
                                                                length6 = var496.length;
                                                                if (length6 == 1) {
                                                                    var499 = 0;
                                                                    var488 = var496[0];
                                                                } else {
                                                                    var504 = 0;
                                                                    var506 = var496[0];
                                                                    var510 = 1;
                                                                    var512 = var496[1];
                                                                    var488 = (var506 + var512) * 0.5;
                                                                }
                                                                prct = var488;
                                                            }
                                                        default:
                                                            var488 = 0.0;
                                                            prct = 0.0;
                                                    }
                                                }
                                                if (hero != null) {
                                                    heroMaxLife2 = hero.maxLife;
                                                    var528 = heroMaxLife2;
                                                    var529 = var488 * var528;
                                                    if (var529 > 0.0) {
                                                        var533 = Std.int(var529 + 0.5);
                                                        var534 = var533;
                                                        var536 = (var534 < var529 ? var533 + 1 : var533);
                                                        v1 = var536;
                                                    } else {
                                                        if (var529 < 0.0) {
                                                            var540 = Std.int(var529 - 0.5);
                                                            var541 = var540;
                                                            var543 = (var541 < var529 ? var540 + 1 : var540);
                                                            v1 = var543;
                                                        } else {
                                                            v1 = 0.0;
                                                        }
                                                    }
                                                } else {
                                                    var545 = 100.0 * prct;
                                                    if (100.0 * prct > 0.0) {
                                                        var549 = Std.int(var545 + 0.5);
                                                        var550 = var549;
                                                        var552 = (var550 < var545 ? var549 + 1 : var549);
                                                        v1 = var552;
                                                    } else {
                                                        if (var545 < 0.0) {
                                                            var556 = Std.int(var545 - 0.5);
                                                            var557 = var556;
                                                            var559 = (var557 < var545 ? var556 + 1 : var556);
                                                            v1 = var559;
                                                        } else {
                                                            v1 = 0.0;
                                                        }
                                                    }
                                                }
                                                v2 = v1;
                                            } else {
                                                infCommonProps6 = inf.commonProps;
                                                commonPropsCustomScaling = cast(inf.commonProps.customScaling, Float);
                                                var565 = t - 1;
                                                var566 = var565;
                                                var568 = 1.0 + commonPropsCustomScaling * var566;
                                                infCommonProps7 = inf.commonProps;
                                                commonPropsScaledValueCap2 = cast(inf.commonProps.scaledValueCap, Float);
                                                if (var568 < 0.0) {
                                                    var573 = 0.0;
                                                } else {
                                                    if (commonPropsScaledValueCap2 < var568) {
                                                        var573 = commonPropsScaledValueCap2;
                                                    } else {
                                                        var573 = var568;
                                                    }
                                                }
                                                scale = var573;
                                                infProps3 = inf.props;
                                                field5 = Reflect.field(inf.props, k);
                                                if (field5 == null) {
                                                    var577 = 0.0;
                                                } else {
                                                    typeof6 = Type.typeof(field5);
                                                    switch (typeof6) {
                                                        case TInt, TFloat:
                                                            var577 = cast(field5, Float);
                                                        case TBool:
                                                            var577 = (cast(field5, Bool) == true ? 1.0 : 0.0);
                                                        case TClass(var582):
                                                            if (var582 != hl.types.ArrayBase) {
                                                                if (var582 != String) {
                                                                    var577 = 0.0;
                                                                } else {
                                                                    if (field5 == null) {
                                                                        var607 = null;
                                                                    } else {
                                                                        var607 = Std.string(field5);
                                                                    }
                                                                    var608 = 1;
                                                                    substr6 = var607.substr(1, 999);
                                                                    var612 = "0x" + substr6;
                                                                    parseInt6 = Std.parseInt(var612);
                                                                    var614 = cast(parseInt6, Int);
                                                                    var577 = var614;
                                                                }
                                                            } else {
                                                                var585 = field5;
                                                                length7 = var585.length;
                                                                if (length7 == 1) {
                                                                    var588 = 0;
                                                                    var577 = var585[0];
                                                                } else {
                                                                    var593 = 0;
                                                                    var595 = var585[0];
                                                                    var599 = 1;
                                                                    var57 = var585[1];
                                                                    var577 = (var595 + var57) * 0.5;
                                                                }
                                                            }
                                                        default:
                                                            var577 = 0.0;
                                                    }
                                                }
                                                var615 = var577 * scale;
                                                if (var615 >= 0.0) {
                                                    var616 = Std.int(var615);
                                                    v1 = var616;
                                                } else {
                                                    var617 = Std.int(var615);
                                                    var618 = var617;
                                                    var619 = (var615 == var618 ? var617 : var617 - 1);
                                                    v1 = var619;
                                                }
                                                v2 = v1;
                                            }
                                        }
                                        var3611 = v2;
                                    case "ExtraHeal", "P_AttackSpeed_Combo", "P_Backpack_Melee", "P_Backpack_Ranged", "P_Backpack_Shield", "P_DeployedDmg", "P_DmgKill", "P_DmgNearRanged", "P_DmgRevenge", "P_Food", "P_Hot", "P_NoMobAround":
                                        if (partProp == null) {
                                            var622 = 0.0;
                                        } else {
                                            typeof7 = Type.typeof(partProp);
                                            switch (typeof7) {
                                                case TInt, TFloat:
                                                    var622 = cast(partProp, Float);
                                                case TBool:
                                                    var622 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                case TClass(var627):
                                                    if (var627 != hl.types.ArrayBase) {
                                                        if (var627 != String) {
                                                            var622 = 0.0;
                                                        } else {
                                                            if (partProp == null) {
                                                                var653 = null;
                                                            } else {
                                                                var653 = Std.string(partProp);
                                                            }
                                                            var654 = 1;
                                                            substr7 = var653.substr(1, 999);
                                                            var658 = "0x" + substr7;
                                                            parseInt7 = Std.parseInt(var658);
                                                            var660 = cast(parseInt7, Int);
                                                            var622 = var660;
                                                        }
                                                    } else {
                                                        var630 = partProp;
                                                        length8 = var630.length;
                                                        if (length8 == 1) {
                                                            var633 = 0;
                                                            var622 = var630[0];
                                                        } else {
                                                            var638 = 0;
                                                            var640 = var630[0];
                                                            var644 = 1;
                                                            var646 = var630[1];
                                                            var622 = (var640 + var646) * 0.5;
                                                        }
                                                    }
                                                default:
                                                    var622 = 0.0;
                                            }
                                        }
                                        infCommonProps8 = inf.commonProps;
                                        commonPropsCustomScaling2 = cast(inf.commonProps.customScaling, Float);
                                        var665 = t - 1;
                                        var666 = var665;
                                        var622 += commonPropsCustomScaling2 * var666;
                                        if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                                            infCommonProps9 = inf.commonProps;
                                            commonPropsScaledValueCap3 = cast(inf.commonProps.scaledValueCap, Float);
                                            if (var622 < 0.0) {
                                                var678 = 0.0;
                                            } else {
                                                if (commonPropsScaledValueCap3 < var622) {
                                                    var678 = commonPropsScaledValueCap3;
                                                } else {
                                                    var678 = var622;
                                                }
                                            }
                                            v = var678;
                                            var3710 = v;
                                        } else {
                                            var3710 = var622;
                                        }
                                        v = var3710;
                                        var3611 = v;
                                    case "LeechBuff":
                                        if (partProp == null) {
                                            var680 = 0.0;
                                        } else {
                                            typeof8 = Type.typeof(partProp);
                                            switch (typeof8) {
                                                case TInt, TFloat:
                                                    var680 = cast(partProp, Float);
                                                case TBool:
                                                    var680 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                case TClass(var685):
                                                    if (var685 != hl.types.ArrayBase) {
                                                        if (var685 != String) {
                                                            var680 = 0.0;
                                                        } else {
                                                            if (partProp == null) {
                                                                var711 = null;
                                                            } else {
                                                                var711 = Std.string(partProp);
                                                            }
                                                            var712 = 1;
                                                            substr8 = var711.substr(1, 999);
                                                            var716 = "0x" + substr8;
                                                            parseInt8 = Std.parseInt(var716);
                                                            var718 = cast(parseInt8, Int);
                                                            var680 = var718;
                                                        }
                                                    } else {
                                                        var688 = partProp;
                                                        length9 = var688.length;
                                                        if (length9 == 1) {
                                                            var691 = 0;
                                                            var680 = var688[0];
                                                        } else {
                                                            var696 = 0;
                                                            var698 = var688[0];
                                                            var702 = 1;
                                                            var704 = var688[1];
                                                            var680 = (var698 + var704) * 0.5;
                                                        }
                                                    }
                                                default:
                                                    var680 = 0.0;
                                            }
                                        }
                                        infCommonProps10 = inf.commonProps;
                                        commonPropsCustomScaling3 = cast(inf.commonProps.customScaling, Float);
                                        var723 = t - 1;
                                        var724 = var723;
                                        var726 = var680 - commonPropsCustomScaling3 * var724;
                                        infCommonProps11 = inf.commonProps;
                                        commonPropsScaledValueCap4 = cast(inf.commonProps.scaledValueCap, Float);
                                        if (partProp == null) {
                                            var731 = 0.0;
                                        } else {
                                            typeof9 = Type.typeof(partProp);
                                            switch (typeof9) {
                                                case TInt, TFloat:
                                                    var731 = cast(partProp, Float);
                                                case TBool:
                                                    var731 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                case TClass(var739):
                                                    if (var739 != hl.types.ArrayBase) {
                                                        if (var739 != String) {
                                                            var731 = 0.0;
                                                        } else {
                                                            if (partProp == null) {
                                                                var767 = null;
                                                            } else {
                                                                var767 = Std.string(partProp);
                                                            }
                                                            var768 = 1;
                                                            substr9 = var767.substr(1, 999);
                                                            var772 = "0x" + substr9;
                                                            parseInt9 = Std.parseInt(var772);
                                                            var774 = cast(parseInt9, Int);
                                                            var775 = var774;
                                                            var731 = var775;
                                                        }
                                                    } else {
                                                        var743 = partProp;
                                                        length10 = var743.length;
                                                        if (length10 == 1) {
                                                            var746 = 0;
                                                            var748 = var743[0];
                                                        } else {
                                                            var752 = 0;
                                                            var754 = var743[0];
                                                            var758 = 1;
                                                            var760 = var743[1];
                                                            var748 = (var754 + var760) * 0.5;
                                                        }
                                                        var731 = var748;
                                                    }
                                                default:
                                                    var731 = 0.0;
                                            }
                                        }
                                        if (var726 < commonPropsScaledValueCap4) {
                                            v = commonPropsScaledValueCap4;
                                        } else {
                                            if (var731 < var726) {
                                                v = var731;
                                            } else {
                                                v = var726;
                                            }
                                        }
                                        v1 = v;
                                        var3611 = v;
                                    case "Lightning", "LightningWhip", "MagnetGrenade", "ThunderShield", "Wings":
                                        if (k == "ShockAffectDuration") {
                                            resolve2 = Data.truelle.resolve(k, null);
                                            var60 = resolve2;
                                            value02 = var60.value0;
                                            v = cast(var60.value0, Float);
                                        } else {
                                            var783 = "Missing specific scaling method for field " + k;
                                            var785 = var783 + " in ";
                                            kind6 = this.kind;
                                            switch (kind6) {
                                                case Weapon(enumParam1089):
                                                    var53 = enumParam1089;
                                                case Active(enumParam1090):
                                                    var53 = enumParam1090;
                                                case Talisman(enumParam1091):
                                                    var53 = enumParam1091;
                                                case BagItem(enumParam1092):
                                                    var53 = enumParam1092;
                                                case __D_Passive:
                                                    var53 = null;
                                                case Consumable(enumParam1093):
                                                    var53 = enumParam1093;
                                                case PreciousLoot(enumParam1094):
                                                    var53 = enumParam1094;
                                                case Meta(enumParam1095):
                                                    var53 = enumParam1095;
                                                case Perk(enumParam1096):
                                                    var53 = enumParam1096;
                                                case Skin(enumParam1097):
                                                    var53 = enumParam1097;
                                                case Head(enumParam1098):
                                                    var53 = enumParam1098;
                                                case Aspect(enumParam1099):
                                                    var53 = enumParam1099;
                                                case BossRushStatueUnlock(enumParam1100):
                                                    var53 = enumParam1100;
                                            }
                                            throw var785 + var53;
                                        }
                                        var3611 = v;
                                    case "P_CorruptedHealing":
                                        if (k == "prct") {
                                            if (partProp == null) {
                                                var804 = 0.0;
                                            } else {
                                                typeof10 = Type.typeof(partProp);
                                                switch (typeof10) {
                                                    case TInt, TFloat:
                                                        var804 = cast(partProp, Float);
                                                    case TBool:
                                                        var804 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                    case TClass(var809):
                                                        if (var809 != hl.types.ArrayBase) {
                                                            if (var809 != String) {
                                                                var804 = 0.0;
                                                            } else {
                                                                if (partProp == null) {
                                                                    var835 = null;
                                                                } else {
                                                                    var835 = Std.string(partProp);
                                                                }
                                                                var836 = 1;
                                                                substr10 = var835.substr(1, 999);
                                                                var840 = "0x" + substr10;
                                                                parseInt10 = Std.parseInt(var840);
                                                                var842 = cast(parseInt10, Int);
                                                                var804 = var842;
                                                            }
                                                        } else {
                                                            var812 = partProp;
                                                            length11 = var812.length;
                                                            if (length11 == 1) {
                                                                var815 = 0;
                                                                var804 = var812[0];
                                                            } else {
                                                                var820 = 0;
                                                                var822 = var812[0];
                                                                var826 = 1;
                                                                var828 = var812[1];
                                                                var804 = (var822 + var828) * 0.5;
                                                            }
                                                        }
                                                    default:
                                                        var804 = 0.0;
                                                }
                                            }
                                            infCommonProps12 = inf.commonProps;
                                            commonPropsCustomScaling4 = cast(inf.commonProps.customScaling, Float);
                                            var847 = t - 1;
                                            var848 = var847;
                                            v = var804 + commonPropsCustomScaling4 * var848;
                                            if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                                                infCommonProps13 = inf.commonProps;
                                                commonPropsScaledValueCap5 = cast(inf.commonProps.scaledValueCap, Float);
                                                if (v < 0.0) {
                                                    var860 = 0.0;
                                                } else {
                                                    if (commonPropsScaledValueCap5 < v) {
                                                        var860 = commonPropsScaledValueCap5;
                                                    } else {
                                                        var860 = v;
                                                    }
                                                }
                                                v = var860;
                                            }
                                            v1 = v;
                                            var3610 = v;
                                        } else {
                                            if (k == "count") {
                                                infProps4 = inf.props;
                                                propsLimit = cast(inf.props.limit, Float);
                                                infProps5 = inf.props;
                                                propsCount = cast(inf.props.count, Int);
                                                var868 = propsCount;
                                                infProps6 = inf.props;
                                                propsFrict = cast(inf.props.frict, Float);
                                                var873 = t - 1;
                                                var874 = var873;
                                                var875 = Math.pow(propsFrict, var874);
                                                var876 = var868 * var875;
                                                if (var876 < propsLimit) {
                                                    var877 = propsLimit;
                                                } else {
                                                    var877 = var876;
                                                }
                                                if (var877 > 0.0) {
                                                    var881 = Std.int(var877 + 0.5);
                                                    var882 = var881;
                                                    var883 = (var882 < var877 ? var881 + 1 : var881);
                                                    max = var883;
                                                } else {
                                                    if (var877 < 0.0) {
                                                        var887 = Std.int(var877 - 0.5);
                                                        var888 = var887;
                                                        var890 = (var888 < var877 ? var887 + 1 : var887);
                                                        max = var890;
                                                    } else {
                                                        var891 = 0;
                                                        max = 0;
                                                    }
                                                }
                                                v = max;
                                            } else {
                                                var894 = "Missing specific scaling method for field " + k;
                                                var896 = var894 + " in ";
                                                kind7 = this.kind;
                                                switch (kind7) {
                                                    case Weapon(enumParam1101):
                                                        var53 = enumParam1101;
                                                    case Active(enumParam1102):
                                                        var53 = enumParam1102;
                                                    case Talisman(enumParam1103):
                                                        var53 = enumParam1103;
                                                    case BagItem(enumParam1104):
                                                        var53 = enumParam1104;
                                                    case __D_Passive:
                                                        var53 = null;
                                                    case Consumable(enumParam1105):
                                                        var53 = enumParam1105;
                                                    case PreciousLoot(enumParam1106):
                                                        var53 = enumParam1106;
                                                    case Meta(enumParam1107):
                                                        var53 = enumParam1107;
                                                    case Perk(enumParam1108):
                                                        var53 = enumParam1108;
                                                    case Skin(enumParam1109):
                                                        var53 = enumParam1109;
                                                    case Head(enumParam1110):
                                                        var53 = enumParam1110;
                                                    case Aspect(enumParam1111):
                                                        var53 = enumParam1111;
                                                    case BossRushStatueUnlock(enumParam1112):
                                                        var53 = enumParam1112;
                                                }
                                                throw var896 + var53;
                                            }
                                            var3610 = v;
                                        }
                                        var3611 = var3610;
                                    case "Hook", "SmokeBomb":
                                        if (partProp == null) {
                                            var914 = 0.0;
                                        } else {
                                            typeof11 = Type.typeof(partProp);
                                            switch (typeof11) {
                                                case TInt, TFloat:
                                                    var914 = cast(partProp, Float);
                                                case TBool:
                                                    var914 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                case TClass(var919):
                                                    if (var919 != hl.types.ArrayBase) {
                                                        if (var919 != String) {
                                                            var914 = 0.0;
                                                        } else {
                                                            if (partProp == null) {
                                                                var945 = null;
                                                            } else {
                                                                var945 = Std.string(partProp);
                                                            }
                                                            var946 = 1;
                                                            substr11 = var945.substr(1, 999);
                                                            var950 = "0x" + substr11;
                                                            parseInt11 = Std.parseInt(var950);
                                                            var952 = cast(parseInt11, Int);
                                                            var914 = var952;
                                                        }
                                                    } else {
                                                        var922 = partProp;
                                                        length12 = var922.length;
                                                        if (length12 == 1) {
                                                            var925 = 0;
                                                            var914 = var922[0];
                                                        } else {
                                                            var930 = 0;
                                                            var932 = var922[0];
                                                            var936 = 1;
                                                            var938 = var922[1];
                                                            var914 = (var932 + var938) * 0.5;
                                                        }
                                                    }
                                                default:
                                                    var914 = 0.0;
                                            }
                                        }
                                        infCommonProps14 = inf.commonProps;
                                        commonPropsCustomScaling5 = cast(inf.commonProps.customScaling, Float);
                                        var957 = t - 1;
                                        var958 = var957;
                                        var960 = var914 + commonPropsCustomScaling5 * var958;
                                        if (partProp == null) {
                                            var963 = 0.0;
                                        } else {
                                            typeof12 = Type.typeof(partProp);
                                            switch (typeof12) {
                                                case TInt, TFloat:
                                                    var963 = cast(partProp, Float);
                                                case TBool:
                                                    var963 = (cast(partProp, Bool) == true ? 1.0 : 0.0);
                                                case TClass(var971):
                                                    if (var971 != hl.types.ArrayBase) {
                                                        if (var971 != String) {
                                                            var963 = 0.0;
                                                        } else {
                                                            if (partProp == null) {
                                                                var999 = null;
                                                            } else {
                                                                var999 = Std.string(partProp);
                                                            }
                                                            var1000 = 1;
                                                            substr12 = var999.substr(1, 999);
                                                            var1004 = "0x" + substr12;
                                                            parseInt12 = Std.parseInt(var1004);
                                                            var1006 = cast(parseInt12, Int);
                                                            var1007 = var1006;
                                                            var963 = var1007;
                                                        }
                                                    } else {
                                                        var975 = partProp;
                                                        length13 = var975.length;
                                                        if (length13 == 1) {
                                                            var978 = 0;
                                                            var980 = var975[0];
                                                        } else {
                                                            var984 = 0;
                                                            var986 = var975[0];
                                                            var990 = 1;
                                                            var992 = var975[1];
                                                            var980 = (var986 + var992) * 0.5;
                                                        }
                                                        var963 = var980;
                                                    }
                                                default:
                                                    var963 = 0.0;
                                            }
                                        }
                                        infCommonProps15 = inf.commonProps;
                                        commonPropsScaledValueCap6 = cast(inf.commonProps.scaledValueCap, Float);
                                        if (var960 < var963) {
                                            v = var963;
                                        } else {
                                            if (commonPropsScaledValueCap6 < var960) {
                                                v = commonPropsScaledValueCap6;
                                            } else {
                                                v = var960;
                                            }
                                        }
                                        v1 = v;
                                        var3611 = v;
                                    default:
                                        var389 = "Missing specific scaling method for field " + k;
                                        var391 = var389 + " in ";
                                        kind5 = this.kind;
                                        switch (kind5) {
                                            case Weapon(enumParam1077):
                                                var53 = enumParam1077;
                                            case Active(enumParam1078):
                                                var53 = enumParam1078;
                                            case Talisman(enumParam1079):
                                                var53 = enumParam1079;
                                            case BagItem(enumParam1080):
                                                var53 = enumParam1080;
                                            case __D_Passive:
                                                var53 = null;
                                            case Consumable(enumParam1081):
                                                var53 = enumParam1081;
                                            case PreciousLoot(enumParam1082):
                                                var53 = enumParam1082;
                                            case Meta(enumParam1083):
                                                var53 = enumParam1083;
                                            case Perk(enumParam1084):
                                                var53 = enumParam1084;
                                            case Skin(enumParam1085):
                                                var53 = enumParam1085;
                                            case Head(enumParam1086):
                                                var53 = enumParam1086;
                                            case Aspect(enumParam1087):
                                                var53 = enumParam1087;
                                            case BossRushStatueUnlock(enumParam1088):
                                                var53 = enumParam1088;
                                        }
                                        throw var391 + var53;
                                }
                                var3612 = var3611;
                            } else {
                                var1011 = 0;
                                charAt4 = e.charAt(0);
                                if (charAt4 == "$") {
                                    prettifyPrice2 = Const.prettifyPrice(cast(partProp, Float));
                                    var1016 = prettifyPrice2;
                                } else {
                                    var1016 = cast(partProp, Float);
                                }
                                v = var1016;
                                var3612 = v;
                            }
                            var3613 = var3612;
                        }
                        var3614 = var3613;
                    }
                    var3615 = var3614;
                } else {
                    var36 = t;
                    var101 = 20;
                    var37 = 20;
                    if (var37 < var36) {
                        var36 = 1.0;
                    } else {
                        var36 = t;
                        var102 = 20;
                        var103 = 20;
                        var36 /= var103;
                        var36 = Math.pow(var36, 0.33);
                    }
                    var106 = 0.8 * var36 * 100.0;
                    var111 = Std.int((var106 > 0.0 ? var106 + 0.5 : (var106 < 0.0 ? var106 - 0.5 : 0.0)));
                    var112 = var111;
                    v = var112;
                    var3615 = v;
                }
                var1017 = Math.isNaN(var3615);
                if (var1017) {
                    out = out + "?" + e + "?";
                } else {
                    var1023 = "prct";
                    indexOf2 = e.indexOf("prct", null);
                    if (indexOf2 != 0) {
                        var1023 = "+prct";
                        indexOf3 = e.indexOf("+prct", null);
                        if (indexOf3 != 0) {
                            var1023 = "*prct";
                            indexOf4 = e.indexOf("*prct", null);
                            if (indexOf4 == 0) {
                                var1033 = cast(isAffix, Bool);
                                if (!var1033 && this.isHealing()) {
                                    if (pr.Game.ME != null) {
                                        var24 = pr.Game.ME.hero;
                                    } else {
                                        var24 = null;
                                    }
                                    if (var24 == null) {
                                        var1039 = false;
                                    } else {
                                        if (pr.Game.ME != null) {
                                            var1044 = pr.Game.ME.hero;
                                        } else {
                                            var1044 = null;
                                        }
                                        var1039 = var1044.inventory.hasItem("P_Food");
                                    }
                                    if (var1039) {
                                        var1048 = Data.item;
                                        var1049 = var1048.byId;
                                        var1051 = var1049.get("P_Food");
                                        var41 = var1051;
                                        var1052 = var41.props;
                                        var1053 = var1052.prct2;
                                        var1054 = cast(var1053, Float);
                                        v = var3615 * (1.0 + var1054);
                                        var3616 = v;
                                    } else {
                                        var3616 = var3615;
                                    }
                                    var3617 = var3616;
                                } else {
                                    var3617 = var3615;
                                }
                                var1057 = this.kind;
                                switch (var1057) {
                                    case Weapon(enumParam1113):
                                        var1023 = enumParam1113;
                                    case Active(enumParam1114):
                                        var1023 = enumParam1114;
                                    case Talisman(enumParam1115):
                                        var1023 = enumParam1115;
                                    case BagItem(enumParam1116):
                                        var1023 = enumParam1116;
                                    case __D_Passive:
                                        var1023 = null;
                                    case Consumable(enumParam1117):
                                        var1023 = enumParam1117;
                                    case PreciousLoot(enumParam1118):
                                        var1023 = enumParam1118;
                                    case Meta(enumParam1119):
                                        var1023 = enumParam1119;
                                    case Perk(enumParam1120):
                                        var1023 = enumParam1120;
                                    case Skin(enumParam1121):
                                        var1023 = enumParam1121;
                                    case Head(enumParam1122):
                                        var1023 = enumParam1122;
                                    case Aspect(enumParam1123):
                                        var1023 = enumParam1123;
                                    case BossRushStatueUnlock(enumParam1124):
                                        var1023 = enumParam1124;
                                }
                                if (var1023 == "SpeedRunner" && cast(inf.props.prct2, Float) < var3617) {
                                    var1076 = inf.props;
                                    var1077 = var1076.prct2;
                                    var1078 = cast(var1077, Float);
                                    v = var1078;
                                    var3618 = v;
                                } else {
                                    var3618 = var3617;
                                }
                                v = var3618 * 100.0;
                                var3619 = v;
                            } else {
                                var3619 = var3615;
                            }
                            var3623 = var3619;
                        } else {
                            var1033 = cast(isAffix, Bool);
                            if (!var1033 && this.isHealing()) {
                                if (pr.Game.ME != null) {
                                    var24 = pr.Game.ME.hero;
                                } else {
                                    var24 = null;
                                }
                                if (var24 == null) {
                                    var1039 = false;
                                } else {
                                    if (pr.Game.ME != null) {
                                        var1044 = pr.Game.ME.hero;
                                    } else {
                                        var1044 = null;
                                    }
                                    var1039 = var1044.inventory.hasItem("P_Food");
                                }
                                if (var1039) {
                                    var1048 = Data.item;
                                    var1049 = var1048.byId;
                                    var1051 = var1049.get("P_Food");
                                    var41 = var1051;
                                    var1052 = var41.props;
                                    var1053 = var1052.prct2;
                                    var1054 = cast(var1053, Float);
                                    v = var3615 * (1.0 + var1054);
                                    var3620 = v;
                                } else {
                                    var3620 = var3615;
                                }
                                var3621 = var3620;
                            } else {
                                var3621 = var3615;
                            }
                            var1057 = this.kind;
                            switch (var1057) {
                                case Weapon(enumParam1125):
                                    var1023 = enumParam1125;
                                case Active(enumParam1126):
                                    var1023 = enumParam1126;
                                case Talisman(enumParam1127):
                                    var1023 = enumParam1127;
                                case BagItem(enumParam1128):
                                    var1023 = enumParam1128;
                                case __D_Passive:
                                    var1023 = null;
                                case Consumable(enumParam1129):
                                    var1023 = enumParam1129;
                                case PreciousLoot(enumParam1130):
                                    var1023 = enumParam1130;
                                case Meta(enumParam1131):
                                    var1023 = enumParam1131;
                                case Perk(enumParam1132):
                                    var1023 = enumParam1132;
                                case Skin(enumParam1133):
                                    var1023 = enumParam1133;
                                case Head(enumParam1134):
                                    var1023 = enumParam1134;
                                case Aspect(enumParam1135):
                                    var1023 = enumParam1135;
                                case BossRushStatueUnlock(enumParam1136):
                                    var1023 = enumParam1136;
                            }
                            if (var1023 == "SpeedRunner" && cast(inf.props.prct2, Float) < var3621) {
                                var1076 = inf.props;
                                var1077 = var1076.prct2;
                                var1078 = cast(var1077, Float);
                                v = var1078;
                                var3622 = v;
                            } else {
                                var3622 = var3621;
                            }
                            v = var3622 * 100.0;
                            var3623 = v;
                        }
                        var3627 = var3623;
                    } else {
                        var1033 = cast(isAffix, Bool);
                        if (!var1033 && this.isHealing()) {
                            if (pr.Game.ME != null) {
                                var24 = pr.Game.ME.hero;
                            } else {
                                var24 = null;
                            }
                            if (var24 == null) {
                                var1039 = false;
                            } else {
                                if (pr.Game.ME != null) {
                                    var1044 = pr.Game.ME.hero;
                                } else {
                                    var1044 = null;
                                }
                                var1039 = var1044.inventory.hasItem("P_Food");
                            }
                            if (var1039) {
                                var1048 = Data.item;
                                var1049 = var1048.byId;
                                var1051 = var1049.get("P_Food");
                                var41 = var1051;
                                var1052 = var41.props;
                                var1053 = var1052.prct2;
                                var1054 = cast(var1053, Float);
                                v = var3615 * (1.0 + var1054);
                                var3624 = v;
                            } else {
                                var3624 = var3615;
                            }
                            var3625 = var3624;
                        } else {
                            var3625 = var3615;
                        }
                        var1057 = this.kind;
                        switch (var1057) {
                            case Weapon(enumParam1137):
                                var1023 = enumParam1137;
                            case Active(enumParam1138):
                                var1023 = enumParam1138;
                            case Talisman(enumParam1139):
                                var1023 = enumParam1139;
                            case BagItem(enumParam1140):
                                var1023 = enumParam1140;
                            case __D_Passive:
                                var1023 = null;
                            case Consumable(enumParam1141):
                                var1023 = enumParam1141;
                            case PreciousLoot(enumParam1142):
                                var1023 = enumParam1142;
                            case Meta(enumParam1143):
                                var1023 = enumParam1143;
                            case Perk(enumParam1144):
                                var1023 = enumParam1144;
                            case Skin(enumParam1145):
                                var1023 = enumParam1145;
                            case Head(enumParam1146):
                                var1023 = enumParam1146;
                            case Aspect(enumParam1147):
                                var1023 = enumParam1147;
                            case BossRushStatueUnlock(enumParam1148):
                                var1023 = enumParam1148;
                        }
                        if (var1023 == "SpeedRunner" && cast(inf.props.prct2, Float) < var3625) {
                            var1076 = inf.props;
                            var1077 = var1076.prct2;
                            var1078 = cast(var1077, Float);
                            v = var1078;
                            var3626 = v;
                        } else {
                            var3626 = var3625;
                        }
                        v = var3626 * 100.0;
                        var3627 = v;
                    }
                    infCommonProps16 = inf.commonProps;
                    if (inf.commonProps.ceilToolTipValues == true) {
                        if (var3627 > 0.0) {
                            var1087 = Std.int(var3627 + 0.5);
                            var1088 = var1087;
                            var1090 = (var1088 < var3627 ? var1087 + 1 : var1087);
                            v = var1090;
                        } else {
                            if (var3627 < 0.0) {
                                var1095 = Std.int(var3627 - 0.5);
                                var1096 = var1095;
                                var1098 = (var1096 < var3627 ? var1095 + 1 : var1095);
                                v = var1098;
                            } else {
                                v = 0.0;
                            }
                        }
                        var3628 = v;
                    } else {
                        var3628 = var3627;
                    }
                    if (var3628 < 10.0) {
                        var1103 = (var3628 < 1.0 ? 2 : 1);
                        if (var1103 <= 0) {
                            var1112 = Std.int((var3628 > 0.0 ? var3628 + 0.5 : (var3628 < 0.0 ? var3628 - 0.5 : 0.0)));
                        } else {
                            var1114 = var1103;
                            var1115 = Math.pow(10.0, var1114);
                            var1116 = var3628 * var1115;
                            var1112 = Std.int((var3628 * var1115 > 0.0 ? var1116 + 0.5 : (var1116 < 0.0 ? var1116 - 0.5 : 0.0))) / var1115;
                        }
                    } else {
                        var1103 = Std.int((var3628 > 0.0 ? var3628 + 0.5 : (var3628 < 0.0 ? var3628 - 0.5 : 0.0)));
                        var1130 = var1103;
                        var1112 = var1130;
                    }
                    var64 = new hl.Ref(var1103);
                    var1131 = Native.n19131_ftos(var1112, var64);
                    var1133 = out + (@:privateAccess String.__alloc__(var1131, var1103));
                    out = var1133;
                }
                i++;
            }
        }
        return Std.string(out);
    }

    public function getNameSuffix(): String {
        return (Lang.roman(this.getRawItemLevel()) : LocaleString).add(Lang.getItemUpgradeSuffix(this.getUpgradeLevel(), this.hasAffix("Legendary")));
    }

    public function getHtmlName(mainTier: String, neutral: Bool = false): String {
        var onlyName: String;
        var var13: String;
        var var12: String = "";
        var onlyName2: String;
        var var103: String;
        var onlyName3: String;
        var var111: String;
        var onlyName4: String;
        var var119: String;
        var onlyName5: String;
        var var128: String;
        var onlyName6: String;
        var var136: String;
        var onlyName7: String;
        var var144: String;
        var onlyName8: String;
        var var152: String;
        var onlyName9: String;
        var var160: String;
        var onlyName10: String;
        var var168: String;
        var onlyName11: String;
        var var176: String;
        var onlyName12: String;
        var var184: String;
        var onlyName13: String;
        var var202: String;
        var onlyName14: String;
        var var210: String;
        var onlyName15: String;
        var var218: String;
        var onlyName16: String;
        var var226: String;
        var onlyName17: String;
        var var235: String;
        var onlyName18: String;
        var var243: String;
        var onlyName19: String;
        var var251: String;
        var onlyName20: String;
        var var259: String;
        var onlyName21: String;
        var var267: String;
        var onlyName22: String;
        var var275: String;
        var onlyName23: String;
        var var283: String;
        var onlyName24: String;
        var var291: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var10: String = "";
        var var45: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var onlyName25: String;
        var var351: String;
        var onlyName26: String;
        var var359: String;
        var onlyName27: String;
        var var367: String;
        var onlyName28: String;
        var var375: String;
        var onlyName29: String;
        var var384: String;
        var onlyName30: String;
        var var392: String;
        var onlyName31: String;
        var var400: String;
        var onlyName32: String;
        var var408: String;
        var onlyName33: String;
        var var416: String;
        var onlyName34: String;
        var var424: String;
        var onlyName35: String;
        var var432: String;
        var onlyName36: String;
        var var440: String;
        var langT4: GetText;
        var kind7: tool.InventItemKind;
        var onlyName37: String;
        var var458: String;
        var onlyName38: String;
        var var466: String;
        var onlyName39: String;
        var var474: String;
        var onlyName40: String;
        var var482: String;
        var onlyName41: String;
        var var491: String;
        var onlyName42: String;
        var var499: String;
        var onlyName43: String;
        var var507: String;
        var onlyName44: String;
        var var515: String;
        var onlyName45: String;
        var var523: String;
        var onlyName46: String;
        var var531: String;
        var onlyName47: String;
        var var539: String;
        var onlyName48: String;
        var var547: String;
        var langT5: GetText;
        var kind8: tool.InventItemKind;
        var onlyName49: String;
        var var565: String;
        var onlyName50: String;
        var var573: String;
        var onlyName51: String;
        var var581: String;
        var onlyName52: String;
        var var589: String;
        var onlyName53: String;
        var var598: String;
        var onlyName54: String;
        var var606: String;
        var onlyName55: String;
        var var614: String;
        var onlyName56: String;
        var var622: String;
        var onlyName57: String;
        var var630: String;
        var onlyName58: String;
        var var638: String;
        var onlyName59: String;
        var var646: String;
        var onlyName60: String;
        var var654: String;
        var onlyName61: String;
        var var669: String;
        var onlyName62: String;
        var var677: String;
        var onlyName63: String;
        var var685: String;
        var onlyName64: String;
        var var693: String;
        var onlyName65: String;
        var var702: String;
        var onlyName66: String;
        var var710: String;
        var onlyName67: String;
        var var718: String;
        var onlyName68: String;
        var var726: String;
        var onlyName69: String;
        var var734: String;
        var onlyName70: String;
        var var742: String;
        var onlyName71: String;
        var var750: String;
        var onlyName72: String;
        var var758: String;
        if (this.hasAffix("Legendary")) {
            var langT: GetText = Lang.t;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(_):
                    onlyName = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var13 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var13 = "";
                    }
                    var12 = (onlyName : LocaleString).add(var13);
                case Active(_):
                    onlyName2 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var103 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var103 = "";
                    }
                    var12 = (onlyName2 : LocaleString).add(var103);
                case Talisman(_):
                    onlyName3 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var111 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var111 = "";
                    }
                    var12 = (onlyName3 : LocaleString).add(var111);
                case BagItem(_):
                    onlyName4 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var119 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var119 = "";
                    }
                    var12 = (onlyName4 : LocaleString).add(var119);
                case __D_Passive:
                    var12 = "";
                case Consumable(_):
                    onlyName5 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var128 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var128 = "";
                    }
                    var12 = (onlyName5 : LocaleString).add(var128);
                case PreciousLoot(_):
                    onlyName6 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var136 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var136 = "";
                    }
                    var12 = (onlyName6 : LocaleString).add(var136);
                case Meta(_):
                    onlyName7 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var144 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var144 = "";
                    }
                    var12 = (onlyName7 : LocaleString).add(var144);
                case Perk(_):
                    onlyName8 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var152 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var152 = "";
                    }
                    var12 = (onlyName8 : LocaleString).add(var152);
                case Skin(_):
                    onlyName9 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var160 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var160 = "";
                    }
                    var12 = (onlyName9 : LocaleString).add(var160);
                case Head(_):
                    onlyName10 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var168 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var168 = "";
                    }
                    var12 = (onlyName10 : LocaleString).add(var168);
                case Aspect(_):
                    onlyName11 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var176 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var176 = "";
                    }
                    var12 = (onlyName11 : LocaleString).add(var176);
                case BossRushStatueUnlock(_):
                    onlyName12 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var184 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var184 = "";
                    }
                    var12 = (onlyName12 : LocaleString).add(var184);
            }
            return langT.untranslated("{" + var12 + "@LE}");
        }
        if (this.hasAffix("Colorless")) {
            var langT2: GetText = Lang.t;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(_):
                    onlyName13 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var202 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var202 = "";
                    }
                    var12 = (onlyName13 : LocaleString).add(var202);
                case Active(_):
                    onlyName14 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var210 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var210 = "";
                    }
                    var12 = (onlyName14 : LocaleString).add(var210);
                case Talisman(_):
                    onlyName15 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var218 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var218 = "";
                    }
                    var12 = (onlyName15 : LocaleString).add(var218);
                case BagItem(_):
                    onlyName16 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var226 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var226 = "";
                    }
                    var12 = (onlyName16 : LocaleString).add(var226);
                case __D_Passive:
                    var12 = "";
                case Consumable(_):
                    onlyName17 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var235 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var235 = "";
                    }
                    var12 = (onlyName17 : LocaleString).add(var235);
                case PreciousLoot(_):
                    onlyName18 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var243 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var243 = "";
                    }
                    var12 = (onlyName18 : LocaleString).add(var243);
                case Meta(_):
                    onlyName19 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var251 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var251 = "";
                    }
                    var12 = (onlyName19 : LocaleString).add(var251);
                case Perk(_):
                    onlyName20 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var259 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var259 = "";
                    }
                    var12 = (onlyName20 : LocaleString).add(var259);
                case Skin(_):
                    onlyName21 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var267 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var267 = "";
                    }
                    var12 = (onlyName21 : LocaleString).add(var267);
                case Head(_):
                    onlyName22 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var275 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var275 = "";
                    }
                    var12 = (onlyName22 : LocaleString).add(var275);
                case Aspect(_):
                    onlyName23 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var283 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var283 = "";
                    }
                    var12 = (onlyName23 : LocaleString).add(var283);
                case BossRushStatueUnlock(_):
                    onlyName24 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var291 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var291 = "";
                    }
                    var12 = (onlyName24 : LocaleString).add(var291);
            }
            return langT2.untranslated("{" + var12 + "@CL}");
        }
        if (mainTier == null) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(var301):
                        var12 = var301;
                        var10 = var301;
                    case Active(var302):
                        var12 = var302;
                        var10 = var302;
                    case Talisman(var303):
                        var12 = var303;
                        var10 = var303;
                    case BagItem(var304):
                        var12 = var304;
                        var10 = var304;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(var306):
                        var12 = var306;
                        var10 = var306;
                    case PreciousLoot(var307):
                        var12 = var307;
                        var10 = var307;
                    case Meta(var308):
                        var12 = var308;
                        var10 = var308;
                    case Perk(var309):
                        var12 = var309;
                        var10 = var309;
                    case Skin(var310):
                        var12 = var310;
                        var10 = var310;
                    case Head(var311):
                        var12 = var311;
                        var10 = var311;
                    case Aspect(var312):
                        var12 = var312;
                        var10 = var312;
                    case BossRushStatueUnlock(var313):
                        var12 = var313;
                        var10 = var313;
                }
                this._itemData = dataItem.byId.get(var10);
            }
            var45 = this._itemData.tier1 != null;
        } else {
            var45 = false;
        }
        if (var45) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam762):
                        var10 = enumParam762;
                    case Active(enumParam763):
                        var10 = enumParam763;
                    case Talisman(enumParam764):
                        var10 = enumParam764;
                    case BagItem(enumParam765):
                        var10 = enumParam765;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam766):
                        var10 = enumParam766;
                    case PreciousLoot(enumParam767):
                        var10 = enumParam767;
                    case Meta(enumParam768):
                        var10 = enumParam768;
                    case Perk(enumParam769):
                        var10 = enumParam769;
                    case Skin(enumParam770):
                        var10 = enumParam770;
                    case Head(enumParam771):
                        var10 = enumParam771;
                    case Aspect(enumParam772):
                        var10 = enumParam772;
                    case BossRushStatueUnlock(enumParam773):
                        var10 = enumParam773;
                }
                this._itemData = dataItem2.byId.get(var10);
            }
            return this.getHtmlName(this._itemData.tier1);
        }
        if (mainTier == "Brutality") {
            var langT3: GetText = Lang.t;
            var kind6: tool.InventItemKind = this.kind;
            switch (kind6) {
                case Weapon(_):
                    onlyName25 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var351 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var351 = "";
                    }
                    var12 = (onlyName25 : LocaleString).add(var351);
                case Active(_):
                    onlyName26 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var359 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var359 = "";
                    }
                    var12 = (onlyName26 : LocaleString).add(var359);
                case Talisman(_):
                    onlyName27 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var367 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var367 = "";
                    }
                    var12 = (onlyName27 : LocaleString).add(var367);
                case BagItem(_):
                    onlyName28 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var375 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var375 = "";
                    }
                    var12 = (onlyName28 : LocaleString).add(var375);
                case __D_Passive:
                    var12 = "";
                case Consumable(_):
                    onlyName29 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var384 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var384 = "";
                    }
                    var12 = (onlyName29 : LocaleString).add(var384);
                case PreciousLoot(_):
                    onlyName30 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var392 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var392 = "";
                    }
                    var12 = (onlyName30 : LocaleString).add(var392);
                case Meta(_):
                    onlyName31 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var400 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var400 = "";
                    }
                    var12 = (onlyName31 : LocaleString).add(var400);
                case Perk(_):
                    onlyName32 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var408 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var408 = "";
                    }
                    var12 = (onlyName32 : LocaleString).add(var408);
                case Skin(_):
                    onlyName33 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var416 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var416 = "";
                    }
                    var12 = (onlyName33 : LocaleString).add(var416);
                case Head(_):
                    onlyName34 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var424 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var424 = "";
                    }
                    var12 = (onlyName34 : LocaleString).add(var424);
                case Aspect(_):
                    onlyName35 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var432 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var432 = "";
                    }
                    var12 = (onlyName35 : LocaleString).add(var432);
                case BossRushStatueUnlock(_):
                    onlyName36 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var440 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var440 = "";
                    }
                    var12 = (onlyName36 : LocaleString).add(var440);
            }
            return langT3.untranslated("{" + var12 + "@BR}");
        }
        if (mainTier == "Tactic") {
            langT4 = Lang.t;
            kind7 = this.kind;
            switch (kind7) {
                case Weapon(_):
                    onlyName37 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var458 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var458 = "";
                    }
                    var12 = (onlyName37 : LocaleString).add(var458);
                case Active(_):
                    onlyName38 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var466 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var466 = "";
                    }
                    var12 = (onlyName38 : LocaleString).add(var466);
                case Talisman(_):
                    onlyName39 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var474 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var474 = "";
                    }
                    var12 = (onlyName39 : LocaleString).add(var474);
                case BagItem(_):
                    onlyName40 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var482 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var482 = "";
                    }
                    var12 = (onlyName40 : LocaleString).add(var482);
                case __D_Passive:
                    var12 = "";
                case Consumable(_):
                    onlyName41 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var491 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var491 = "";
                    }
                    var12 = (onlyName41 : LocaleString).add(var491);
                case PreciousLoot(_):
                    onlyName42 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var499 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var499 = "";
                    }
                    var12 = (onlyName42 : LocaleString).add(var499);
                case Meta(_):
                    onlyName43 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var507 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var507 = "";
                    }
                    var12 = (onlyName43 : LocaleString).add(var507);
                case Perk(_):
                    onlyName44 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var515 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var515 = "";
                    }
                    var12 = (onlyName44 : LocaleString).add(var515);
                case Skin(_):
                    onlyName45 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var523 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var523 = "";
                    }
                    var12 = (onlyName45 : LocaleString).add(var523);
                case Head(_):
                    onlyName46 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var531 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var531 = "";
                    }
                    var12 = (onlyName46 : LocaleString).add(var531);
                case Aspect(_):
                    onlyName47 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var539 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var539 = "";
                    }
                    var12 = (onlyName47 : LocaleString).add(var539);
                case BossRushStatueUnlock(_):
                    onlyName48 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var547 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var547 = "";
                    }
                    var12 = (onlyName48 : LocaleString).add(var547);
            }
            return langT4.untranslated("{" + var12 + "@TA}");
        }
        if (mainTier == "Survival") {
            langT5 = Lang.t;
            kind8 = this.kind;
            switch (kind8) {
                case Weapon(_):
                    onlyName49 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var565 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var565 = "";
                    }
                    var12 = (onlyName49 : LocaleString).add(var565);
                case Active(_):
                    onlyName50 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var573 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var573 = "";
                    }
                    var12 = (onlyName50 : LocaleString).add(var573);
                case Talisman(_):
                    onlyName51 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var581 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var581 = "";
                    }
                    var12 = (onlyName51 : LocaleString).add(var581);
                case BagItem(_):
                    onlyName52 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var589 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var589 = "";
                    }
                    var12 = (onlyName52 : LocaleString).add(var589);
                case __D_Passive:
                    var12 = "";
                case Consumable(_):
                    onlyName53 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var598 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var598 = "";
                    }
                    var12 = (onlyName53 : LocaleString).add(var598);
                case PreciousLoot(_):
                    onlyName54 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var606 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var606 = "";
                    }
                    var12 = (onlyName54 : LocaleString).add(var606);
                case Meta(_):
                    onlyName55 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var614 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var614 = "";
                    }
                    var12 = (onlyName55 : LocaleString).add(var614);
                case Perk(_):
                    onlyName56 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var622 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var622 = "";
                    }
                    var12 = (onlyName56 : LocaleString).add(var622);
                case Skin(_):
                    onlyName57 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var630 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var630 = "";
                    }
                    var12 = (onlyName57 : LocaleString).add(var630);
                case Head(_):
                    onlyName58 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var638 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var638 = "";
                    }
                    var12 = (onlyName58 : LocaleString).add(var638);
                case Aspect(_):
                    onlyName59 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var646 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var646 = "";
                    }
                    var12 = (onlyName59 : LocaleString).add(var646);
                case BossRushStatueUnlock(_):
                    onlyName60 = this.getOnlyName(neutral);
                    if (this.hasLevels()) {
                        var654 = (" " : LocaleString).add(this.getNameSuffix());
                    } else {
                        var654 = "";
                    }
                    var12 = (onlyName60 : LocaleString).add(var654);
            }
            return langT5.untranslated("{" + var12 + "@SU}");
        }
        var kind9: tool.InventItemKind = this.kind;
        switch (kind9) {
            case Weapon(_):
                onlyName61 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var669 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var669 = "";
                }
                return (onlyName61 : LocaleString).add(var669);
            case Active(_):
                onlyName62 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var677 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var677 = "";
                }
                return (onlyName62 : LocaleString).add(var677);
            case Talisman(_):
                onlyName63 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var685 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var685 = "";
                }
                return (onlyName63 : LocaleString).add(var685);
            case BagItem(_):
                onlyName64 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var693 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var693 = "";
                }
                return (onlyName64 : LocaleString).add(var693);
            case __D_Passive:
                return "";
            case Consumable(_):
                onlyName65 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var702 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var702 = "";
                }
                return (onlyName65 : LocaleString).add(var702);
            case PreciousLoot(_):
                onlyName66 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var710 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var710 = "";
                }
                return (onlyName66 : LocaleString).add(var710);
            case Meta(_):
                onlyName67 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var718 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var718 = "";
                }
                return (onlyName67 : LocaleString).add(var718);
            case Perk(_):
                onlyName68 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var726 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var726 = "";
                }
                return (onlyName68 : LocaleString).add(var726);
            case Skin(_):
                onlyName69 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var734 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var734 = "";
                }
                return (onlyName69 : LocaleString).add(var734);
            case Head(_):
                onlyName70 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var742 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var742 = "";
                }
                return (onlyName70 : LocaleString).add(var742);
            case Aspect(_):
                onlyName71 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var750 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var750 = "";
                }
                return (onlyName71 : LocaleString).add(var750);
            case BossRushStatueUnlock(_):
                onlyName72 = this.getOnlyName(neutral);
                if (this.hasLevels()) {
                    var758 = (" " : LocaleString).add(this.getNameSuffix());
                } else {
                    var758 = "";
                }
                return (onlyName72 : LocaleString).add(var758);
            default:
                return null;
        }
    }

    public function getOnlyName(neutral: Bool = false): String {
        var var10: String = "";
        var var9: String = "";
        var langT: GetText;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var langT2: GetText;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var langT3: GetText;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var langT4: GetText;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var langT5: GetText;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var langT6: GetText;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind19: tool.InventItemKind;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind20: tool.InventItemKind;
        var langT7: GetText;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind22: tool.InventItemKind;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind23: tool.InventItemKind;
        var langT8: GetText;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind26: tool.InventItemKind;
        var langT9: GetText;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind28: tool.InventItemKind;
        var dataItem18: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind29: tool.InventItemKind;
        var langT10: GetText;
        var dataItem19: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind31: tool.InventItemKind;
        var dataItem20: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind32: tool.InventItemKind;
        var langT11: GetText;
        var dataItem21: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind34: tool.InventItemKind;
        var dataItem22: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind35: tool.InventItemKind;
        var langT12: GetText;
        var dataItem23: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind37: tool.InventItemKind;
        var dataItem24: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind38: tool.InventItemKind;
        var kind2: tool.InventItemKind = this.kind;
        switch (kind2) {
            case Weapon(_):
                var kind3: tool.InventItemKind = this.kind;
                switch (kind3) {
                    case Weapon(var8):
                        var10 = var8;
                        var9 = var8;
                    case Active(var19):
                        var10 = var19;
                        var9 = var19;
                    case Talisman(var20):
                        var10 = var20;
                        var9 = var20;
                    case BagItem(var21):
                        var10 = var21;
                        var9 = var21;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var23):
                        var10 = var23;
                        var9 = var23;
                    case PreciousLoot(var24):
                        var10 = var24;
                        var9 = var24;
                    case Meta(var25):
                        var10 = var25;
                        var9 = var25;
                    case Perk(var26):
                        var10 = var26;
                        var9 = var26;
                    case Skin(var27):
                        var10 = var27;
                        var9 = var27;
                    case Head(var28):
                        var10 = var28;
                        var9 = var28;
                    case Aspect(var29):
                        var10 = var29;
                        var9 = var29;
                    case BossRushStatueUnlock(var30):
                        var10 = var30;
                        var9 = var30;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT = Lang.t;
                        if (this._itemData == null) {
                            dataItem = Data.item;
                            kind4 = this.kind;
                            switch (kind4) {
                                case Weapon(enumParam836):
                                    var10 = enumParam836;
                                case Active(enumParam837):
                                    var10 = enumParam837;
                                case Talisman(enumParam838):
                                    var10 = enumParam838;
                                case BagItem(enumParam839):
                                    var10 = enumParam839;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam840):
                                    var10 = enumParam840;
                                case PreciousLoot(enumParam841):
                                    var10 = enumParam841;
                                case Meta(enumParam842):
                                    var10 = enumParam842;
                                case Perk(enumParam843):
                                    var10 = enumParam843;
                                case Skin(enumParam844):
                                    var10 = enumParam844;
                                case Head(enumParam845):
                                    var10 = enumParam845;
                                case Aspect(enumParam846):
                                    var10 = enumParam846;
                                case BossRushStatueUnlock(enumParam847):
                                    var10 = enumParam847;
                            }
                            this._itemData = dataItem.byId.get(var10);
                        }
                        return langT.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem2 = Data.item;
                        kind5 = this.kind;
                        switch (kind5) {
                            case Weapon(enumParam848):
                                var10 = enumParam848;
                            case Active(enumParam849):
                                var10 = enumParam849;
                            case Talisman(enumParam850):
                                var10 = enumParam850;
                            case BagItem(enumParam851):
                                var10 = enumParam851;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam852):
                                var10 = enumParam852;
                            case PreciousLoot(enumParam853):
                                var10 = enumParam853;
                            case Meta(enumParam854):
                                var10 = enumParam854;
                            case Perk(enumParam855):
                                var10 = enumParam855;
                            case Skin(enumParam856):
                                var10 = enumParam856;
                            case Head(enumParam857):
                                var10 = enumParam857;
                            case Aspect(enumParam858):
                                var10 = enumParam858;
                            case BossRushStatueUnlock(enumParam859):
                                var10 = enumParam859;
                        }
                        this._itemData = dataItem2.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Active(_):
                var kind6: tool.InventItemKind = this.kind;
                switch (kind6) {
                    case Weapon(var79):
                        var10 = var79;
                        var9 = var79;
                    case Active(var80):
                        var10 = var80;
                        var9 = var80;
                    case Talisman(var81):
                        var10 = var81;
                        var9 = var81;
                    case BagItem(var82):
                        var10 = var82;
                        var9 = var82;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var84):
                        var10 = var84;
                        var9 = var84;
                    case PreciousLoot(var85):
                        var10 = var85;
                        var9 = var85;
                    case Meta(var86):
                        var10 = var86;
                        var9 = var86;
                    case Perk(var87):
                        var10 = var87;
                        var9 = var87;
                    case Skin(var88):
                        var10 = var88;
                        var9 = var88;
                    case Head(var89):
                        var10 = var89;
                        var9 = var89;
                    case Aspect(var90):
                        var10 = var90;
                        var9 = var90;
                    case BossRushStatueUnlock(var91):
                        var10 = var91;
                        var9 = var91;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT2 = Lang.t;
                        if (this._itemData == null) {
                            dataItem3 = Data.item;
                            kind7 = this.kind;
                            switch (kind7) {
                                case Weapon(enumParam860):
                                    var10 = enumParam860;
                                case Active(enumParam861):
                                    var10 = enumParam861;
                                case Talisman(enumParam862):
                                    var10 = enumParam862;
                                case BagItem(enumParam863):
                                    var10 = enumParam863;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam864):
                                    var10 = enumParam864;
                                case PreciousLoot(enumParam865):
                                    var10 = enumParam865;
                                case Meta(enumParam866):
                                    var10 = enumParam866;
                                case Perk(enumParam867):
                                    var10 = enumParam867;
                                case Skin(enumParam868):
                                    var10 = enumParam868;
                                case Head(enumParam869):
                                    var10 = enumParam869;
                                case Aspect(enumParam870):
                                    var10 = enumParam870;
                                case BossRushStatueUnlock(enumParam871):
                                    var10 = enumParam871;
                            }
                            this._itemData = dataItem3.byId.get(var10);
                        }
                        return langT2.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem4 = Data.item;
                        kind8 = this.kind;
                        switch (kind8) {
                            case Weapon(enumParam872):
                                var10 = enumParam872;
                            case Active(enumParam873):
                                var10 = enumParam873;
                            case Talisman(enumParam874):
                                var10 = enumParam874;
                            case BagItem(enumParam875):
                                var10 = enumParam875;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam876):
                                var10 = enumParam876;
                            case PreciousLoot(enumParam877):
                                var10 = enumParam877;
                            case Meta(enumParam878):
                                var10 = enumParam878;
                            case Perk(enumParam879):
                                var10 = enumParam879;
                            case Skin(enumParam880):
                                var10 = enumParam880;
                            case Head(enumParam881):
                                var10 = enumParam881;
                            case Aspect(enumParam882):
                                var10 = enumParam882;
                            case BossRushStatueUnlock(enumParam883):
                                var10 = enumParam883;
                        }
                        this._itemData = dataItem4.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Talisman(_):
                var kind9: tool.InventItemKind = this.kind;
                switch (kind9) {
                    case Weapon(var148):
                        var10 = var148;
                        var9 = var148;
                    case Active(var149):
                        var10 = var149;
                        var9 = var149;
                    case Talisman(var150):
                        var10 = var150;
                        var9 = var150;
                    case BagItem(var151):
                        var10 = var151;
                        var9 = var151;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var153):
                        var10 = var153;
                        var9 = var153;
                    case PreciousLoot(var154):
                        var10 = var154;
                        var9 = var154;
                    case Meta(var155):
                        var10 = var155;
                        var9 = var155;
                    case Perk(var156):
                        var10 = var156;
                        var9 = var156;
                    case Skin(var157):
                        var10 = var157;
                        var9 = var157;
                    case Head(var158):
                        var10 = var158;
                        var9 = var158;
                    case Aspect(var159):
                        var10 = var159;
                        var9 = var159;
                    case BossRushStatueUnlock(var160):
                        var10 = var160;
                        var9 = var160;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT3 = Lang.t;
                        if (this._itemData == null) {
                            dataItem5 = Data.item;
                            kind10 = this.kind;
                            switch (kind10) {
                                case Weapon(enumParam884):
                                    var10 = enumParam884;
                                case Active(enumParam885):
                                    var10 = enumParam885;
                                case Talisman(enumParam886):
                                    var10 = enumParam886;
                                case BagItem(enumParam887):
                                    var10 = enumParam887;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam888):
                                    var10 = enumParam888;
                                case PreciousLoot(enumParam889):
                                    var10 = enumParam889;
                                case Meta(enumParam890):
                                    var10 = enumParam890;
                                case Perk(enumParam891):
                                    var10 = enumParam891;
                                case Skin(enumParam892):
                                    var10 = enumParam892;
                                case Head(enumParam893):
                                    var10 = enumParam893;
                                case Aspect(enumParam894):
                                    var10 = enumParam894;
                                case BossRushStatueUnlock(enumParam895):
                                    var10 = enumParam895;
                            }
                            this._itemData = dataItem5.byId.get(var10);
                        }
                        return langT3.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem6 = Data.item;
                        kind11 = this.kind;
                        switch (kind11) {
                            case Weapon(enumParam896):
                                var10 = enumParam896;
                            case Active(enumParam897):
                                var10 = enumParam897;
                            case Talisman(enumParam898):
                                var10 = enumParam898;
                            case BagItem(enumParam899):
                                var10 = enumParam899;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam900):
                                var10 = enumParam900;
                            case PreciousLoot(enumParam901):
                                var10 = enumParam901;
                            case Meta(enumParam902):
                                var10 = enumParam902;
                            case Perk(enumParam903):
                                var10 = enumParam903;
                            case Skin(enumParam904):
                                var10 = enumParam904;
                            case Head(enumParam905):
                                var10 = enumParam905;
                            case Aspect(enumParam906):
                                var10 = enumParam906;
                            case BossRushStatueUnlock(enumParam907):
                                var10 = enumParam907;
                        }
                        this._itemData = dataItem6.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case BagItem(_):
                var kind12: tool.InventItemKind = this.kind;
                switch (kind12) {
                    case Weapon(var217):
                        var10 = var217;
                        var9 = var217;
                    case Active(var218):
                        var10 = var218;
                        var9 = var218;
                    case Talisman(var219):
                        var10 = var219;
                        var9 = var219;
                    case BagItem(var220):
                        var10 = var220;
                        var9 = var220;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var222):
                        var10 = var222;
                        var9 = var222;
                    case PreciousLoot(var223):
                        var10 = var223;
                        var9 = var223;
                    case Meta(var224):
                        var10 = var224;
                        var9 = var224;
                    case Perk(var225):
                        var10 = var225;
                        var9 = var225;
                    case Skin(var226):
                        var10 = var226;
                        var9 = var226;
                    case Head(var227):
                        var10 = var227;
                        var9 = var227;
                    case Aspect(var228):
                        var10 = var228;
                        var9 = var228;
                    case BossRushStatueUnlock(var229):
                        var10 = var229;
                        var9 = var229;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT4 = Lang.t;
                        if (this._itemData == null) {
                            dataItem7 = Data.item;
                            kind13 = this.kind;
                            switch (kind13) {
                                case Weapon(enumParam908):
                                    var10 = enumParam908;
                                case Active(enumParam909):
                                    var10 = enumParam909;
                                case Talisman(enumParam910):
                                    var10 = enumParam910;
                                case BagItem(enumParam911):
                                    var10 = enumParam911;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam912):
                                    var10 = enumParam912;
                                case PreciousLoot(enumParam913):
                                    var10 = enumParam913;
                                case Meta(enumParam914):
                                    var10 = enumParam914;
                                case Perk(enumParam915):
                                    var10 = enumParam915;
                                case Skin(enumParam916):
                                    var10 = enumParam916;
                                case Head(enumParam917):
                                    var10 = enumParam917;
                                case Aspect(enumParam918):
                                    var10 = enumParam918;
                                case BossRushStatueUnlock(enumParam919):
                                    var10 = enumParam919;
                            }
                            this._itemData = dataItem7.byId.get(var10);
                        }
                        return langT4.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem8 = Data.item;
                        kind14 = this.kind;
                        switch (kind14) {
                            case Weapon(enumParam920):
                                var10 = enumParam920;
                            case Active(enumParam921):
                                var10 = enumParam921;
                            case Talisman(enumParam922):
                                var10 = enumParam922;
                            case BagItem(enumParam923):
                                var10 = enumParam923;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam924):
                                var10 = enumParam924;
                            case PreciousLoot(enumParam925):
                                var10 = enumParam925;
                            case Meta(enumParam926):
                                var10 = enumParam926;
                            case Perk(enumParam927):
                                var10 = enumParam927;
                            case Skin(enumParam928):
                                var10 = enumParam928;
                            case Head(enumParam929):
                                var10 = enumParam929;
                            case Aspect(enumParam930):
                                var10 = enumParam930;
                            case BossRushStatueUnlock(enumParam931):
                                var10 = enumParam931;
                        }
                        this._itemData = dataItem8.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case __D_Passive:
                return "";
            case Consumable(_):
                var kind15: tool.InventItemKind = this.kind;
                switch (kind15) {
                    case Weapon(var287):
                        var10 = var287;
                        var9 = var287;
                    case Active(var288):
                        var10 = var288;
                        var9 = var288;
                    case Talisman(var289):
                        var10 = var289;
                        var9 = var289;
                    case BagItem(var290):
                        var10 = var290;
                        var9 = var290;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var292):
                        var10 = var292;
                        var9 = var292;
                    case PreciousLoot(var293):
                        var10 = var293;
                        var9 = var293;
                    case Meta(var294):
                        var10 = var294;
                        var9 = var294;
                    case Perk(var295):
                        var10 = var295;
                        var9 = var295;
                    case Skin(var296):
                        var10 = var296;
                        var9 = var296;
                    case Head(var297):
                        var10 = var297;
                        var9 = var297;
                    case Aspect(var298):
                        var10 = var298;
                        var9 = var298;
                    case BossRushStatueUnlock(var299):
                        var10 = var299;
                        var9 = var299;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT5 = Lang.t;
                        if (this._itemData == null) {
                            dataItem9 = Data.item;
                            kind16 = this.kind;
                            switch (kind16) {
                                case Weapon(enumParam932):
                                    var10 = enumParam932;
                                case Active(enumParam933):
                                    var10 = enumParam933;
                                case Talisman(enumParam934):
                                    var10 = enumParam934;
                                case BagItem(enumParam935):
                                    var10 = enumParam935;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam936):
                                    var10 = enumParam936;
                                case PreciousLoot(enumParam937):
                                    var10 = enumParam937;
                                case Meta(enumParam938):
                                    var10 = enumParam938;
                                case Perk(enumParam939):
                                    var10 = enumParam939;
                                case Skin(enumParam940):
                                    var10 = enumParam940;
                                case Head(enumParam941):
                                    var10 = enumParam941;
                                case Aspect(enumParam942):
                                    var10 = enumParam942;
                                case BossRushStatueUnlock(enumParam943):
                                    var10 = enumParam943;
                            }
                            this._itemData = dataItem9.byId.get(var10);
                        }
                        return langT5.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem10 = Data.item;
                        kind17 = this.kind;
                        switch (kind17) {
                            case Weapon(enumParam944):
                                var10 = enumParam944;
                            case Active(enumParam945):
                                var10 = enumParam945;
                            case Talisman(enumParam946):
                                var10 = enumParam946;
                            case BagItem(enumParam947):
                                var10 = enumParam947;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam948):
                                var10 = enumParam948;
                            case PreciousLoot(enumParam949):
                                var10 = enumParam949;
                            case Meta(enumParam950):
                                var10 = enumParam950;
                            case Perk(enumParam951):
                                var10 = enumParam951;
                            case Skin(enumParam952):
                                var10 = enumParam952;
                            case Head(enumParam953):
                                var10 = enumParam953;
                            case Aspect(enumParam954):
                                var10 = enumParam954;
                            case BossRushStatueUnlock(enumParam955):
                                var10 = enumParam955;
                        }
                        this._itemData = dataItem10.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case PreciousLoot(_):
                var kind18: tool.InventItemKind = this.kind;
                switch (kind18) {
                    case Weapon(var356):
                        var10 = var356;
                        var9 = var356;
                    case Active(var357):
                        var10 = var357;
                        var9 = var357;
                    case Talisman(var358):
                        var10 = var358;
                        var9 = var358;
                    case BagItem(var359):
                        var10 = var359;
                        var9 = var359;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var361):
                        var10 = var361;
                        var9 = var361;
                    case PreciousLoot(var362):
                        var10 = var362;
                        var9 = var362;
                    case Meta(var363):
                        var10 = var363;
                        var9 = var363;
                    case Perk(var364):
                        var10 = var364;
                        var9 = var364;
                    case Skin(var365):
                        var10 = var365;
                        var9 = var365;
                    case Head(var366):
                        var10 = var366;
                        var9 = var366;
                    case Aspect(var367):
                        var10 = var367;
                        var9 = var367;
                    case BossRushStatueUnlock(var368):
                        var10 = var368;
                        var9 = var368;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT6 = Lang.t;
                        if (this._itemData == null) {
                            dataItem11 = Data.item;
                            kind19 = this.kind;
                            switch (kind19) {
                                case Weapon(enumParam956):
                                    var10 = enumParam956;
                                case Active(enumParam957):
                                    var10 = enumParam957;
                                case Talisman(enumParam958):
                                    var10 = enumParam958;
                                case BagItem(enumParam959):
                                    var10 = enumParam959;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam960):
                                    var10 = enumParam960;
                                case PreciousLoot(enumParam961):
                                    var10 = enumParam961;
                                case Meta(enumParam962):
                                    var10 = enumParam962;
                                case Perk(enumParam963):
                                    var10 = enumParam963;
                                case Skin(enumParam964):
                                    var10 = enumParam964;
                                case Head(enumParam965):
                                    var10 = enumParam965;
                                case Aspect(enumParam966):
                                    var10 = enumParam966;
                                case BossRushStatueUnlock(enumParam967):
                                    var10 = enumParam967;
                            }
                            this._itemData = dataItem11.byId.get(var10);
                        }
                        return langT6.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem12 = Data.item;
                        kind20 = this.kind;
                        switch (kind20) {
                            case Weapon(enumParam968):
                                var10 = enumParam968;
                            case Active(enumParam969):
                                var10 = enumParam969;
                            case Talisman(enumParam970):
                                var10 = enumParam970;
                            case BagItem(enumParam971):
                                var10 = enumParam971;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam972):
                                var10 = enumParam972;
                            case PreciousLoot(enumParam973):
                                var10 = enumParam973;
                            case Meta(enumParam974):
                                var10 = enumParam974;
                            case Perk(enumParam975):
                                var10 = enumParam975;
                            case Skin(enumParam976):
                                var10 = enumParam976;
                            case Head(enumParam977):
                                var10 = enumParam977;
                            case Aspect(enumParam978):
                                var10 = enumParam978;
                            case BossRushStatueUnlock(enumParam979):
                                var10 = enumParam979;
                        }
                        this._itemData = dataItem12.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Meta(_):
                var kind21: tool.InventItemKind = this.kind;
                switch (kind21) {
                    case Weapon(var425):
                        var10 = var425;
                        var9 = var425;
                    case Active(var426):
                        var10 = var426;
                        var9 = var426;
                    case Talisman(var427):
                        var10 = var427;
                        var9 = var427;
                    case BagItem(var428):
                        var10 = var428;
                        var9 = var428;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var430):
                        var10 = var430;
                        var9 = var430;
                    case PreciousLoot(var431):
                        var10 = var431;
                        var9 = var431;
                    case Meta(var432):
                        var10 = var432;
                        var9 = var432;
                    case Perk(var433):
                        var10 = var433;
                        var9 = var433;
                    case Skin(var434):
                        var10 = var434;
                        var9 = var434;
                    case Head(var435):
                        var10 = var435;
                        var9 = var435;
                    case Aspect(var436):
                        var10 = var436;
                        var9 = var436;
                    case BossRushStatueUnlock(var437):
                        var10 = var437;
                        var9 = var437;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT7 = Lang.t;
                        if (this._itemData == null) {
                            dataItem13 = Data.item;
                            kind22 = this.kind;
                            switch (kind22) {
                                case Weapon(enumParam980):
                                    var10 = enumParam980;
                                case Active(enumParam981):
                                    var10 = enumParam981;
                                case Talisman(enumParam982):
                                    var10 = enumParam982;
                                case BagItem(enumParam983):
                                    var10 = enumParam983;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam984):
                                    var10 = enumParam984;
                                case PreciousLoot(enumParam985):
                                    var10 = enumParam985;
                                case Meta(enumParam986):
                                    var10 = enumParam986;
                                case Perk(enumParam987):
                                    var10 = enumParam987;
                                case Skin(enumParam988):
                                    var10 = enumParam988;
                                case Head(enumParam989):
                                    var10 = enumParam989;
                                case Aspect(enumParam990):
                                    var10 = enumParam990;
                                case BossRushStatueUnlock(enumParam991):
                                    var10 = enumParam991;
                            }
                            this._itemData = dataItem13.byId.get(var10);
                        }
                        return langT7.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem14 = Data.item;
                        kind23 = this.kind;
                        switch (kind23) {
                            case Weapon(enumParam992):
                                var10 = enumParam992;
                            case Active(enumParam993):
                                var10 = enumParam993;
                            case Talisman(enumParam994):
                                var10 = enumParam994;
                            case BagItem(enumParam995):
                                var10 = enumParam995;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam996):
                                var10 = enumParam996;
                            case PreciousLoot(enumParam997):
                                var10 = enumParam997;
                            case Meta(enumParam998):
                                var10 = enumParam998;
                            case Perk(enumParam999):
                                var10 = enumParam999;
                            case Skin(enumParam1000):
                                var10 = enumParam1000;
                            case Head(enumParam1001):
                                var10 = enumParam1001;
                            case Aspect(enumParam1002):
                                var10 = enumParam1002;
                            case BossRushStatueUnlock(enumParam1003):
                                var10 = enumParam1003;
                        }
                        this._itemData = dataItem14.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Perk(_):
                var kind24: tool.InventItemKind = this.kind;
                switch (kind24) {
                    case Weapon(var494):
                        var10 = var494;
                        var9 = var494;
                    case Active(var495):
                        var10 = var495;
                        var9 = var495;
                    case Talisman(var496):
                        var10 = var496;
                        var9 = var496;
                    case BagItem(var497):
                        var10 = var497;
                        var9 = var497;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var499):
                        var10 = var499;
                        var9 = var499;
                    case PreciousLoot(var500):
                        var10 = var500;
                        var9 = var500;
                    case Meta(var501):
                        var10 = var501;
                        var9 = var501;
                    case Perk(var502):
                        var10 = var502;
                        var9 = var502;
                    case Skin(var503):
                        var10 = var503;
                        var9 = var503;
                    case Head(var504):
                        var10 = var504;
                        var9 = var504;
                    case Aspect(var505):
                        var10 = var505;
                        var9 = var505;
                    case BossRushStatueUnlock(var506):
                        var10 = var506;
                        var9 = var506;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT8 = Lang.t;
                        if (this._itemData == null) {
                            dataItem15 = Data.item;
                            kind25 = this.kind;
                            switch (kind25) {
                                case Weapon(enumParam1004):
                                    var10 = enumParam1004;
                                case Active(enumParam1005):
                                    var10 = enumParam1005;
                                case Talisman(enumParam1006):
                                    var10 = enumParam1006;
                                case BagItem(enumParam1007):
                                    var10 = enumParam1007;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam1008):
                                    var10 = enumParam1008;
                                case PreciousLoot(enumParam1009):
                                    var10 = enumParam1009;
                                case Meta(enumParam1010):
                                    var10 = enumParam1010;
                                case Perk(enumParam1011):
                                    var10 = enumParam1011;
                                case Skin(enumParam1012):
                                    var10 = enumParam1012;
                                case Head(enumParam1013):
                                    var10 = enumParam1013;
                                case Aspect(enumParam1014):
                                    var10 = enumParam1014;
                                case BossRushStatueUnlock(enumParam1015):
                                    var10 = enumParam1015;
                            }
                            this._itemData = dataItem15.byId.get(var10);
                        }
                        return langT8.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem16 = Data.item;
                        kind26 = this.kind;
                        switch (kind26) {
                            case Weapon(enumParam1016):
                                var10 = enumParam1016;
                            case Active(enumParam1017):
                                var10 = enumParam1017;
                            case Talisman(enumParam1018):
                                var10 = enumParam1018;
                            case BagItem(enumParam1019):
                                var10 = enumParam1019;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1020):
                                var10 = enumParam1020;
                            case PreciousLoot(enumParam1021):
                                var10 = enumParam1021;
                            case Meta(enumParam1022):
                                var10 = enumParam1022;
                            case Perk(enumParam1023):
                                var10 = enumParam1023;
                            case Skin(enumParam1024):
                                var10 = enumParam1024;
                            case Head(enumParam1025):
                                var10 = enumParam1025;
                            case Aspect(enumParam1026):
                                var10 = enumParam1026;
                            case BossRushStatueUnlock(enumParam1027):
                                var10 = enumParam1027;
                        }
                        this._itemData = dataItem16.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Skin(_):
                var kind27: tool.InventItemKind = this.kind;
                switch (kind27) {
                    case Weapon(var563):
                        var10 = var563;
                        var9 = var563;
                    case Active(var564):
                        var10 = var564;
                        var9 = var564;
                    case Talisman(var565):
                        var10 = var565;
                        var9 = var565;
                    case BagItem(var566):
                        var10 = var566;
                        var9 = var566;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var568):
                        var10 = var568;
                        var9 = var568;
                    case PreciousLoot(var569):
                        var10 = var569;
                        var9 = var569;
                    case Meta(var570):
                        var10 = var570;
                        var9 = var570;
                    case Perk(var571):
                        var10 = var571;
                        var9 = var571;
                    case Skin(var572):
                        var10 = var572;
                        var9 = var572;
                    case Head(var573):
                        var10 = var573;
                        var9 = var573;
                    case Aspect(var574):
                        var10 = var574;
                        var9 = var574;
                    case BossRushStatueUnlock(var575):
                        var10 = var575;
                        var9 = var575;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT9 = Lang.t;
                        if (this._itemData == null) {
                            dataItem17 = Data.item;
                            kind28 = this.kind;
                            switch (kind28) {
                                case Weapon(enumParam1028):
                                    var10 = enumParam1028;
                                case Active(enumParam1029):
                                    var10 = enumParam1029;
                                case Talisman(enumParam1030):
                                    var10 = enumParam1030;
                                case BagItem(enumParam1031):
                                    var10 = enumParam1031;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam1032):
                                    var10 = enumParam1032;
                                case PreciousLoot(enumParam1033):
                                    var10 = enumParam1033;
                                case Meta(enumParam1034):
                                    var10 = enumParam1034;
                                case Perk(enumParam1035):
                                    var10 = enumParam1035;
                                case Skin(enumParam1036):
                                    var10 = enumParam1036;
                                case Head(enumParam1037):
                                    var10 = enumParam1037;
                                case Aspect(enumParam1038):
                                    var10 = enumParam1038;
                                case BossRushStatueUnlock(enumParam1039):
                                    var10 = enumParam1039;
                            }
                            this._itemData = dataItem17.byId.get(var10);
                        }
                        return langT9.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem18 = Data.item;
                        kind29 = this.kind;
                        switch (kind29) {
                            case Weapon(enumParam1040):
                                var10 = enumParam1040;
                            case Active(enumParam1041):
                                var10 = enumParam1041;
                            case Talisman(enumParam1042):
                                var10 = enumParam1042;
                            case BagItem(enumParam1043):
                                var10 = enumParam1043;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1044):
                                var10 = enumParam1044;
                            case PreciousLoot(enumParam1045):
                                var10 = enumParam1045;
                            case Meta(enumParam1046):
                                var10 = enumParam1046;
                            case Perk(enumParam1047):
                                var10 = enumParam1047;
                            case Skin(enumParam1048):
                                var10 = enumParam1048;
                            case Head(enumParam1049):
                                var10 = enumParam1049;
                            case Aspect(enumParam1050):
                                var10 = enumParam1050;
                            case BossRushStatueUnlock(enumParam1051):
                                var10 = enumParam1051;
                        }
                        this._itemData = dataItem18.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Head(_):
                var kind30: tool.InventItemKind = this.kind;
                switch (kind30) {
                    case Weapon(var632):
                        var10 = var632;
                        var9 = var632;
                    case Active(var633):
                        var10 = var633;
                        var9 = var633;
                    case Talisman(var634):
                        var10 = var634;
                        var9 = var634;
                    case BagItem(var635):
                        var10 = var635;
                        var9 = var635;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var637):
                        var10 = var637;
                        var9 = var637;
                    case PreciousLoot(var638):
                        var10 = var638;
                        var9 = var638;
                    case Meta(var639):
                        var10 = var639;
                        var9 = var639;
                    case Perk(var640):
                        var10 = var640;
                        var9 = var640;
                    case Skin(var641):
                        var10 = var641;
                        var9 = var641;
                    case Head(var642):
                        var10 = var642;
                        var9 = var642;
                    case Aspect(var643):
                        var10 = var643;
                        var9 = var643;
                    case BossRushStatueUnlock(var644):
                        var10 = var644;
                        var9 = var644;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT10 = Lang.t;
                        if (this._itemData == null) {
                            dataItem19 = Data.item;
                            kind31 = this.kind;
                            switch (kind31) {
                                case Weapon(enumParam1052):
                                    var10 = enumParam1052;
                                case Active(enumParam1053):
                                    var10 = enumParam1053;
                                case Talisman(enumParam1054):
                                    var10 = enumParam1054;
                                case BagItem(enumParam1055):
                                    var10 = enumParam1055;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam1056):
                                    var10 = enumParam1056;
                                case PreciousLoot(enumParam1057):
                                    var10 = enumParam1057;
                                case Meta(enumParam1058):
                                    var10 = enumParam1058;
                                case Perk(enumParam1059):
                                    var10 = enumParam1059;
                                case Skin(enumParam1060):
                                    var10 = enumParam1060;
                                case Head(enumParam1061):
                                    var10 = enumParam1061;
                                case Aspect(enumParam1062):
                                    var10 = enumParam1062;
                                case BossRushStatueUnlock(enumParam1063):
                                    var10 = enumParam1063;
                            }
                            this._itemData = dataItem19.byId.get(var10);
                        }
                        return langT10.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem20 = Data.item;
                        kind32 = this.kind;
                        switch (kind32) {
                            case Weapon(enumParam1064):
                                var10 = enumParam1064;
                            case Active(enumParam1065):
                                var10 = enumParam1065;
                            case Talisman(enumParam1066):
                                var10 = enumParam1066;
                            case BagItem(enumParam1067):
                                var10 = enumParam1067;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1068):
                                var10 = enumParam1068;
                            case PreciousLoot(enumParam1069):
                                var10 = enumParam1069;
                            case Meta(enumParam1070):
                                var10 = enumParam1070;
                            case Perk(enumParam1071):
                                var10 = enumParam1071;
                            case Skin(enumParam1072):
                                var10 = enumParam1072;
                            case Head(enumParam1073):
                                var10 = enumParam1073;
                            case Aspect(enumParam1074):
                                var10 = enumParam1074;
                            case BossRushStatueUnlock(enumParam1075):
                                var10 = enumParam1075;
                        }
                        this._itemData = dataItem20.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case Aspect(_):
                var kind33: tool.InventItemKind = this.kind;
                switch (kind33) {
                    case Weapon(var701):
                        var10 = var701;
                        var9 = var701;
                    case Active(var702):
                        var10 = var702;
                        var9 = var702;
                    case Talisman(var703):
                        var10 = var703;
                        var9 = var703;
                    case BagItem(var704):
                        var10 = var704;
                        var9 = var704;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var706):
                        var10 = var706;
                        var9 = var706;
                    case PreciousLoot(var707):
                        var10 = var707;
                        var9 = var707;
                    case Meta(var708):
                        var10 = var708;
                        var9 = var708;
                    case Perk(var709):
                        var10 = var709;
                        var9 = var709;
                    case Skin(var710):
                        var10 = var710;
                        var9 = var710;
                    case Head(var711):
                        var10 = var711;
                        var9 = var711;
                    case Aspect(var712):
                        var10 = var712;
                        var9 = var712;
                    case BossRushStatueUnlock(var713):
                        var10 = var713;
                        var9 = var713;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT11 = Lang.t;
                        if (this._itemData == null) {
                            dataItem21 = Data.item;
                            kind34 = this.kind;
                            switch (kind34) {
                                case Weapon(enumParam1076):
                                    var10 = enumParam1076;
                                case Active(enumParam1077):
                                    var10 = enumParam1077;
                                case Talisman(enumParam1078):
                                    var10 = enumParam1078;
                                case BagItem(enumParam1079):
                                    var10 = enumParam1079;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam1080):
                                    var10 = enumParam1080;
                                case PreciousLoot(enumParam1081):
                                    var10 = enumParam1081;
                                case Meta(enumParam1082):
                                    var10 = enumParam1082;
                                case Perk(enumParam1083):
                                    var10 = enumParam1083;
                                case Skin(enumParam1084):
                                    var10 = enumParam1084;
                                case Head(enumParam1085):
                                    var10 = enumParam1085;
                                case Aspect(enumParam1086):
                                    var10 = enumParam1086;
                                case BossRushStatueUnlock(enumParam1087):
                                    var10 = enumParam1087;
                            }
                            this._itemData = dataItem21.byId.get(var10);
                        }
                        return langT11.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem22 = Data.item;
                        kind35 = this.kind;
                        switch (kind35) {
                            case Weapon(enumParam1088):
                                var10 = enumParam1088;
                            case Active(enumParam1089):
                                var10 = enumParam1089;
                            case Talisman(enumParam1090):
                                var10 = enumParam1090;
                            case BagItem(enumParam1091):
                                var10 = enumParam1091;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1092):
                                var10 = enumParam1092;
                            case PreciousLoot(enumParam1093):
                                var10 = enumParam1093;
                            case Meta(enumParam1094):
                                var10 = enumParam1094;
                            case Perk(enumParam1095):
                                var10 = enumParam1095;
                            case Skin(enumParam1096):
                                var10 = enumParam1096;
                            case Head(enumParam1097):
                                var10 = enumParam1097;
                            case Aspect(enumParam1098):
                                var10 = enumParam1098;
                            case BossRushStatueUnlock(enumParam1099):
                                var10 = enumParam1099;
                        }
                        this._itemData = dataItem22.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            case BossRushStatueUnlock(_):
                var kind36: tool.InventItemKind = this.kind;
                switch (kind36) {
                    case Weapon(var770):
                        var10 = var770;
                        var9 = var770;
                    case Active(var771):
                        var10 = var771;
                        var9 = var771;
                    case Talisman(var772):
                        var10 = var772;
                        var9 = var772;
                    case BagItem(var773):
                        var10 = var773;
                        var9 = var773;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var775):
                        var10 = var775;
                        var9 = var775;
                    case PreciousLoot(var776):
                        var10 = var776;
                        var9 = var776;
                    case Meta(var777):
                        var10 = var777;
                        var9 = var777;
                    case Perk(var778):
                        var10 = var778;
                        var9 = var778;
                    case Skin(var779):
                        var10 = var779;
                        var9 = var779;
                    case Head(var780):
                        var10 = var780;
                        var9 = var780;
                    case Aspect(var781):
                        var10 = var781;
                        var9 = var781;
                    case BossRushStatueUnlock(var782):
                        var10 = var782;
                        var9 = var782;
                }
                if (var9 != null) {
                    if (!neutral) {
                        langT12 = Lang.t;
                        if (this._itemData == null) {
                            dataItem23 = Data.item;
                            kind37 = this.kind;
                            switch (kind37) {
                                case Weapon(enumParam1100):
                                    var10 = enumParam1100;
                                case Active(enumParam1101):
                                    var10 = enumParam1101;
                                case Talisman(enumParam1102):
                                    var10 = enumParam1102;
                                case BagItem(enumParam1103):
                                    var10 = enumParam1103;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam1104):
                                    var10 = enumParam1104;
                                case PreciousLoot(enumParam1105):
                                    var10 = enumParam1105;
                                case Meta(enumParam1106):
                                    var10 = enumParam1106;
                                case Perk(enumParam1107):
                                    var10 = enumParam1107;
                                case Skin(enumParam1108):
                                    var10 = enumParam1108;
                                case Head(enumParam1109):
                                    var10 = enumParam1109;
                                case Aspect(enumParam1110):
                                    var10 = enumParam1110;
                                case BossRushStatueUnlock(enumParam1111):
                                    var10 = enumParam1111;
                            }
                            this._itemData = dataItem23.byId.get(var10);
                        }
                        return langT12.get(this._itemData.name, null);
                    }
                    if (this._itemData == null) {
                        dataItem24 = Data.item;
                        kind38 = this.kind;
                        switch (kind38) {
                            case Weapon(enumParam1112):
                                var10 = enumParam1112;
                            case Active(enumParam1113):
                                var10 = enumParam1113;
                            case Talisman(enumParam1114):
                                var10 = enumParam1114;
                            case BagItem(enumParam1115):
                                var10 = enumParam1115;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1116):
                                var10 = enumParam1116;
                            case PreciousLoot(enumParam1117):
                                var10 = enumParam1117;
                            case Meta(enumParam1118):
                                var10 = enumParam1118;
                            case Perk(enumParam1119):
                                var10 = enumParam1119;
                            case Skin(enumParam1120):
                                var10 = enumParam1120;
                            case Head(enumParam1121):
                                var10 = enumParam1121;
                            case Aspect(enumParam1122):
                                var10 = enumParam1122;
                            case BossRushStatueUnlock(enumParam1123):
                                var10 = enumParam1123;
                        }
                        this._itemData = dataItem24.byId.get(var10);
                    }
                    return ItemTools.getBlueprintLocalizedName(this._itemData);
                }
                return "#" + this.toString();
            default:
                return null;
        }
    }

    public function getDefaultPriceWithAffixes(): Int {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var16: String = "";
        var var15: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var affixById: haxe.ds.StringMap<Dynamic>;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var var27: Bool;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var28: Bool;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            return this.getBrPriceWithAffixes();
        }
        var var6: Null<Int> = this.overridedMoneyValue;
        if (var6 != null) {
            var6 = this.overridedMoneyValue;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem = Data.item;
                                kind3 = this.kind;
                                switch (kind3) {
                                    case Weapon(enumParam522):
                                        var16 = enumParam522;
                                    case Active(enumParam523):
                                        var16 = enumParam523;
                                    case Talisman(enumParam524):
                                        var16 = enumParam524;
                                    case BagItem(enumParam525):
                                        var16 = enumParam525;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam526):
                                        var16 = enumParam526;
                                    case PreciousLoot(enumParam527):
                                        var16 = enumParam527;
                                    case Meta(enumParam528):
                                        var16 = enumParam528;
                                    case Perk(enumParam529):
                                        var16 = enumParam529;
                                    case Skin(enumParam530):
                                        var16 = enumParam530;
                                    case Head(enumParam531):
                                        var16 = enumParam531;
                                    case Aspect(enumParam532):
                                        var16 = enumParam532;
                                    case BossRushStatueUnlock(enumParam533):
                                        var16 = enumParam533;
                                }
                                var15 = var16;
                                this._itemData = dataItem.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem2 = Data.item;
                                kind4 = this.kind;
                                switch (kind4) {
                                    case Weapon(enumParam534):
                                        var16 = enumParam534;
                                    case Active(enumParam535):
                                        var16 = enumParam535;
                                    case Talisman(enumParam536):
                                        var16 = enumParam536;
                                    case BagItem(enumParam537):
                                        var16 = enumParam537;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam538):
                                        var16 = enumParam538;
                                    case PreciousLoot(enumParam539):
                                        var16 = enumParam539;
                                    case Meta(enumParam540):
                                        var16 = enumParam540;
                                    case Perk(enumParam541):
                                        var16 = enumParam541;
                                    case Skin(enumParam542):
                                        var16 = enumParam542;
                                    case Head(enumParam543):
                                        var16 = enumParam543;
                                    case Aspect(enumParam544):
                                        var16 = enumParam544;
                                    case BossRushStatueUnlock(enumParam545):
                                        var16 = enumParam545;
                                }
                                var15 = var16;
                                this._itemData = dataItem2.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem3 = Data.item;
                                kind5 = this.kind;
                                switch (kind5) {
                                    case Weapon(enumParam546):
                                        var16 = enumParam546;
                                    case Active(enumParam547):
                                        var16 = enumParam547;
                                    case Talisman(enumParam548):
                                        var16 = enumParam548;
                                    case BagItem(enumParam549):
                                        var16 = enumParam549;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam550):
                                        var16 = enumParam550;
                                    case PreciousLoot(enumParam551):
                                        var16 = enumParam551;
                                    case Meta(enumParam552):
                                        var16 = enumParam552;
                                    case Perk(enumParam553):
                                        var16 = enumParam553;
                                    case Skin(enumParam554):
                                        var16 = enumParam554;
                                    case Head(enumParam555):
                                        var16 = enumParam555;
                                    case Aspect(enumParam556):
                                        var16 = enumParam556;
                                    case BossRushStatueUnlock(enumParam557):
                                        var16 = enumParam557;
                                }
                                var15 = var16;
                                this._itemData = dataItem3.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem4 = Data.item;
                                kind6 = this.kind;
                                switch (kind6) {
                                    case Weapon(enumParam558):
                                        var16 = enumParam558;
                                    case Active(enumParam559):
                                        var16 = enumParam559;
                                    case Talisman(enumParam560):
                                        var16 = enumParam560;
                                    case BagItem(enumParam561):
                                        var16 = enumParam561;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam562):
                                        var16 = enumParam562;
                                    case PreciousLoot(enumParam563):
                                        var16 = enumParam563;
                                    case Meta(enumParam564):
                                        var16 = enumParam564;
                                    case Perk(enumParam565):
                                        var16 = enumParam565;
                                    case Skin(enumParam566):
                                        var16 = enumParam566;
                                    case Head(enumParam567):
                                        var16 = enumParam567;
                                    case Aspect(enumParam568):
                                        var16 = enumParam568;
                                    case BossRushStatueUnlock(enumParam569):
                                        var16 = enumParam569;
                                }
                                var15 = var16;
                                this._itemData = dataItem4.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case __D_Passive:
                    var6 = 0;
                case Consumable(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem5 = Data.item;
                                kind7 = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam570):
                                        var16 = enumParam570;
                                    case Active(enumParam571):
                                        var16 = enumParam571;
                                    case Talisman(enumParam572):
                                        var16 = enumParam572;
                                    case BagItem(enumParam573):
                                        var16 = enumParam573;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam574):
                                        var16 = enumParam574;
                                    case PreciousLoot(enumParam575):
                                        var16 = enumParam575;
                                    case Meta(enumParam576):
                                        var16 = enumParam576;
                                    case Perk(enumParam577):
                                        var16 = enumParam577;
                                    case Skin(enumParam578):
                                        var16 = enumParam578;
                                    case Head(enumParam579):
                                        var16 = enumParam579;
                                    case Aspect(enumParam580):
                                        var16 = enumParam580;
                                    case BossRushStatueUnlock(enumParam581):
                                        var16 = enumParam581;
                                }
                                var15 = var16;
                                this._itemData = dataItem5.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem6 = Data.item;
                                kind8 = this.kind;
                                switch (kind8) {
                                    case Weapon(enumParam582):
                                        var16 = enumParam582;
                                    case Active(enumParam583):
                                        var16 = enumParam583;
                                    case Talisman(enumParam584):
                                        var16 = enumParam584;
                                    case BagItem(enumParam585):
                                        var16 = enumParam585;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam586):
                                        var16 = enumParam586;
                                    case PreciousLoot(enumParam587):
                                        var16 = enumParam587;
                                    case Meta(enumParam588):
                                        var16 = enumParam588;
                                    case Perk(enumParam589):
                                        var16 = enumParam589;
                                    case Skin(enumParam590):
                                        var16 = enumParam590;
                                    case Head(enumParam591):
                                        var16 = enumParam591;
                                    case Aspect(enumParam592):
                                        var16 = enumParam592;
                                    case BossRushStatueUnlock(enumParam593):
                                        var16 = enumParam593;
                                }
                                var15 = var16;
                                this._itemData = dataItem6.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem7 = Data.item;
                                kind9 = this.kind;
                                switch (kind9) {
                                    case Weapon(enumParam594):
                                        var16 = enumParam594;
                                    case Active(enumParam595):
                                        var16 = enumParam595;
                                    case Talisman(enumParam596):
                                        var16 = enumParam596;
                                    case BagItem(enumParam597):
                                        var16 = enumParam597;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam598):
                                        var16 = enumParam598;
                                    case PreciousLoot(enumParam599):
                                        var16 = enumParam599;
                                    case Meta(enumParam600):
                                        var16 = enumParam600;
                                    case Perk(enumParam601):
                                        var16 = enumParam601;
                                    case Skin(enumParam602):
                                        var16 = enumParam602;
                                    case Head(enumParam603):
                                        var16 = enumParam603;
                                    case Aspect(enumParam604):
                                        var16 = enumParam604;
                                    case BossRushStatueUnlock(enumParam605):
                                        var16 = enumParam605;
                                }
                                var15 = var16;
                                this._itemData = dataItem7.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem8 = Data.item;
                                kind10 = this.kind;
                                switch (kind10) {
                                    case Weapon(enumParam606):
                                        var16 = enumParam606;
                                    case Active(enumParam607):
                                        var16 = enumParam607;
                                    case Talisman(enumParam608):
                                        var16 = enumParam608;
                                    case BagItem(enumParam609):
                                        var16 = enumParam609;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam610):
                                        var16 = enumParam610;
                                    case PreciousLoot(enumParam611):
                                        var16 = enumParam611;
                                    case Meta(enumParam612):
                                        var16 = enumParam612;
                                    case Perk(enumParam613):
                                        var16 = enumParam613;
                                    case Skin(enumParam614):
                                        var16 = enumParam614;
                                    case Head(enumParam615):
                                        var16 = enumParam615;
                                    case Aspect(enumParam616):
                                        var16 = enumParam616;
                                    case BossRushStatueUnlock(enumParam617):
                                        var16 = enumParam617;
                                }
                                var15 = var16;
                                this._itemData = dataItem8.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem9 = Data.item;
                                kind11 = this.kind;
                                switch (kind11) {
                                    case Weapon(enumParam618):
                                        var16 = enumParam618;
                                    case Active(enumParam619):
                                        var16 = enumParam619;
                                    case Talisman(enumParam620):
                                        var16 = enumParam620;
                                    case BagItem(enumParam621):
                                        var16 = enumParam621;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam622):
                                        var16 = enumParam622;
                                    case PreciousLoot(enumParam623):
                                        var16 = enumParam623;
                                    case Meta(enumParam624):
                                        var16 = enumParam624;
                                    case Perk(enumParam625):
                                        var16 = enumParam625;
                                    case Skin(enumParam626):
                                        var16 = enumParam626;
                                    case Head(enumParam627):
                                        var16 = enumParam627;
                                    case Aspect(enumParam628):
                                        var16 = enumParam628;
                                    case BossRushStatueUnlock(enumParam629):
                                        var16 = enumParam629;
                                }
                                var15 = var16;
                                this._itemData = dataItem9.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem10 = Data.item;
                                kind12 = this.kind;
                                switch (kind12) {
                                    case Weapon(enumParam630):
                                        var16 = enumParam630;
                                    case Active(enumParam631):
                                        var16 = enumParam631;
                                    case Talisman(enumParam632):
                                        var16 = enumParam632;
                                    case BagItem(enumParam633):
                                        var16 = enumParam633;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam634):
                                        var16 = enumParam634;
                                    case PreciousLoot(enumParam635):
                                        var16 = enumParam635;
                                    case Meta(enumParam636):
                                        var16 = enumParam636;
                                    case Perk(enumParam637):
                                        var16 = enumParam637;
                                    case Skin(enumParam638):
                                        var16 = enumParam638;
                                    case Head(enumParam639):
                                        var16 = enumParam639;
                                    case Aspect(enumParam640):
                                        var16 = enumParam640;
                                    case BossRushStatueUnlock(enumParam641):
                                        var16 = enumParam641;
                                }
                                var15 = var16;
                                this._itemData = dataItem10.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        var6 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var6 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem11 = Data.item;
                                kind13 = this.kind;
                                switch (kind13) {
                                    case Weapon(enumParam642):
                                        var16 = enumParam642;
                                    case Active(enumParam643):
                                        var16 = enumParam643;
                                    case Talisman(enumParam644):
                                        var16 = enumParam644;
                                    case BagItem(enumParam645):
                                        var16 = enumParam645;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam646):
                                        var16 = enumParam646;
                                    case PreciousLoot(enumParam647):
                                        var16 = enumParam647;
                                    case Meta(enumParam648):
                                        var16 = enumParam648;
                                    case Perk(enumParam649):
                                        var16 = enumParam649;
                                    case Skin(enumParam650):
                                        var16 = enumParam650;
                                    case Head(enumParam651):
                                        var16 = enumParam651;
                                    case Aspect(enumParam652):
                                        var16 = enumParam652;
                                    case BossRushStatueUnlock(enumParam653):
                                        var16 = enumParam653;
                                }
                                var15 = var16;
                                this._itemData = dataItem11.byId.get(var16);
                            }
                            var6 = this._itemData.moneyCost;
                        }
                    }
                case BossRushStatueUnlock(_):
                    var6 = 0;
            }
        }
        var p: Float = cast(var6, Int);
        var mul: Float = 1.0;
        for (k in this.affixes) {
            affixById = Data.affix.byId;
            var15 = k;
            mul += (cast affixById.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).costImpact;
        }
        var var423: Float = p * mul;
        p = var423;
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            switch (kind14) {
                case Weapon(enumParam654):
                    var15 = enumParam654;
                case Active(enumParam655):
                    var15 = enumParam655;
                case Talisman(enumParam656):
                    var15 = enumParam656;
                case BagItem(enumParam657):
                    var15 = enumParam657;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam658):
                    var15 = enumParam658;
                case PreciousLoot(enumParam659):
                    var15 = enumParam659;
                case Meta(enumParam660):
                    var15 = enumParam660;
                case Perk(enumParam661):
                    var15 = enumParam661;
                case Skin(enumParam662):
                    var15 = enumParam662;
                case Head(enumParam663):
                    var15 = enumParam663;
                case Aspect(enumParam664):
                    var15 = enumParam664;
                case BossRushStatueUnlock(enumParam665):
                    var15 = enumParam665;
            }
            this._itemData = dataItem12.byId.get(var15);
        }
        var var445: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var445.group != 4 && var445.group != 5 && var445.group != 6) {
            if (this._itemData == null) {
                dataItem13 = Data.item;
                kind15 = this.kind;
                switch (kind15) {
                    case Weapon(enumParam666):
                        var15 = enumParam666;
                    case Active(enumParam667):
                        var15 = enumParam667;
                    case Talisman(enumParam668):
                        var15 = enumParam668;
                    case BagItem(enumParam669):
                        var15 = enumParam669;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam670):
                        var15 = enumParam670;
                    case PreciousLoot(enumParam671):
                        var15 = enumParam671;
                    case Meta(enumParam672):
                        var15 = enumParam672;
                    case Perk(enumParam673):
                        var15 = enumParam673;
                    case Skin(enumParam674):
                        var15 = enumParam674;
                    case Head(enumParam675):
                        var15 = enumParam675;
                    case Aspect(enumParam676):
                        var15 = enumParam676;
                    case BossRushStatueUnlock(enumParam677):
                        var15 = enumParam677;
                }
                this._itemData = dataItem13.byId.get(var15);
            }
            var var471: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var27 = var471.group == 0 || var471.group == 1 || var471.group == 2 || var471.group == 3;
        } else {
            var27 = true;
        }
        if (!var27) {
            if (this._itemData == null) {
                dataItem14 = Data.item;
                kind16 = this.kind;
                switch (kind16) {
                    case Weapon(enumParam678):
                        var15 = enumParam678;
                    case Active(enumParam679):
                        var15 = enumParam679;
                    case Talisman(enumParam680):
                        var15 = enumParam680;
                    case BagItem(enumParam681):
                        var15 = enumParam681;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam682):
                        var15 = enumParam682;
                    case PreciousLoot(enumParam683):
                        var15 = enumParam683;
                    case Meta(enumParam684):
                        var15 = enumParam684;
                    case Perk(enumParam685):
                        var15 = enumParam685;
                    case Skin(enumParam686):
                        var15 = enumParam686;
                    case Head(enumParam687):
                        var15 = enumParam687;
                    case Aspect(enumParam688):
                        var15 = enumParam688;
                    case BossRushStatueUnlock(enumParam689):
                        var15 = enumParam689;
                }
                this._itemData = dataItem14.byId.get(var15);
            }
            var28 = this._itemData.group == 7;
        } else {
            var28 = true;
        }
        if (var28 && this.overridedMoneyValue == null) {
            var var509: Int = this.getRawItemLevel() - 1;
            var var511: Float = var423 + (cast 100) * var509;
            p = Std.int((var511 > 0.0 ? var511 + 0.5 : (var511 < 0.0 ? var511 - 0.5 : 0.0)));
        }
        return Const.prettifyPrice(p);
    }

    public function getBrPriceWithAffixes(): Int {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var p: Float = Std.int(cast 1750);
        var mul: Float = 1.0;
        for (k in this.affixes) {
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            if ((cast dataAffix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).id == "ShopRerolled") {
                mul += 0.1;
            }
        }
        p *= mul;
        return Const.prettifyPrice(p);
    }

    public function getDefaultPriceWithoutAffixes(): Int {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var13: String = "";
        var var12: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var var18: Bool;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var19: Bool;
        var var1: Null<Int> = this.overridedMoneyValue;
        if (var1 != null) {
            var1 = this.overridedMoneyValue;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem = Data.item;
                                kind3 = this.kind;
                                switch (kind3) {
                                    case Weapon(enumParam499):
                                        var13 = enumParam499;
                                    case Active(enumParam500):
                                        var13 = enumParam500;
                                    case Talisman(enumParam501):
                                        var13 = enumParam501;
                                    case BagItem(enumParam502):
                                        var13 = enumParam502;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam503):
                                        var13 = enumParam503;
                                    case PreciousLoot(enumParam504):
                                        var13 = enumParam504;
                                    case Meta(enumParam505):
                                        var13 = enumParam505;
                                    case Perk(enumParam506):
                                        var13 = enumParam506;
                                    case Skin(enumParam507):
                                        var13 = enumParam507;
                                    case Head(enumParam508):
                                        var13 = enumParam508;
                                    case Aspect(enumParam509):
                                        var13 = enumParam509;
                                    case BossRushStatueUnlock(enumParam510):
                                        var13 = enumParam510;
                                }
                                var12 = var13;
                                this._itemData = dataItem.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Active(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem2 = Data.item;
                                kind4 = this.kind;
                                switch (kind4) {
                                    case Weapon(enumParam511):
                                        var13 = enumParam511;
                                    case Active(enumParam512):
                                        var13 = enumParam512;
                                    case Talisman(enumParam513):
                                        var13 = enumParam513;
                                    case BagItem(enumParam514):
                                        var13 = enumParam514;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam515):
                                        var13 = enumParam515;
                                    case PreciousLoot(enumParam516):
                                        var13 = enumParam516;
                                    case Meta(enumParam517):
                                        var13 = enumParam517;
                                    case Perk(enumParam518):
                                        var13 = enumParam518;
                                    case Skin(enumParam519):
                                        var13 = enumParam519;
                                    case Head(enumParam520):
                                        var13 = enumParam520;
                                    case Aspect(enumParam521):
                                        var13 = enumParam521;
                                    case BossRushStatueUnlock(enumParam522):
                                        var13 = enumParam522;
                                }
                                var12 = var13;
                                this._itemData = dataItem2.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Talisman(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem3 = Data.item;
                                kind5 = this.kind;
                                switch (kind5) {
                                    case Weapon(enumParam523):
                                        var13 = enumParam523;
                                    case Active(enumParam524):
                                        var13 = enumParam524;
                                    case Talisman(enumParam525):
                                        var13 = enumParam525;
                                    case BagItem(enumParam526):
                                        var13 = enumParam526;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam527):
                                        var13 = enumParam527;
                                    case PreciousLoot(enumParam528):
                                        var13 = enumParam528;
                                    case Meta(enumParam529):
                                        var13 = enumParam529;
                                    case Perk(enumParam530):
                                        var13 = enumParam530;
                                    case Skin(enumParam531):
                                        var13 = enumParam531;
                                    case Head(enumParam532):
                                        var13 = enumParam532;
                                    case Aspect(enumParam533):
                                        var13 = enumParam533;
                                    case BossRushStatueUnlock(enumParam534):
                                        var13 = enumParam534;
                                }
                                var12 = var13;
                                this._itemData = dataItem3.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case BagItem(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem4 = Data.item;
                                kind6 = this.kind;
                                switch (kind6) {
                                    case Weapon(enumParam535):
                                        var13 = enumParam535;
                                    case Active(enumParam536):
                                        var13 = enumParam536;
                                    case Talisman(enumParam537):
                                        var13 = enumParam537;
                                    case BagItem(enumParam538):
                                        var13 = enumParam538;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam539):
                                        var13 = enumParam539;
                                    case PreciousLoot(enumParam540):
                                        var13 = enumParam540;
                                    case Meta(enumParam541):
                                        var13 = enumParam541;
                                    case Perk(enumParam542):
                                        var13 = enumParam542;
                                    case Skin(enumParam543):
                                        var13 = enumParam543;
                                    case Head(enumParam544):
                                        var13 = enumParam544;
                                    case Aspect(enumParam545):
                                        var13 = enumParam545;
                                    case BossRushStatueUnlock(enumParam546):
                                        var13 = enumParam546;
                                }
                                var12 = var13;
                                this._itemData = dataItem4.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case __D_Passive:
                    var1 = 0;
                case Consumable(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem5 = Data.item;
                                kind7 = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam547):
                                        var13 = enumParam547;
                                    case Active(enumParam548):
                                        var13 = enumParam548;
                                    case Talisman(enumParam549):
                                        var13 = enumParam549;
                                    case BagItem(enumParam550):
                                        var13 = enumParam550;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam551):
                                        var13 = enumParam551;
                                    case PreciousLoot(enumParam552):
                                        var13 = enumParam552;
                                    case Meta(enumParam553):
                                        var13 = enumParam553;
                                    case Perk(enumParam554):
                                        var13 = enumParam554;
                                    case Skin(enumParam555):
                                        var13 = enumParam555;
                                    case Head(enumParam556):
                                        var13 = enumParam556;
                                    case Aspect(enumParam557):
                                        var13 = enumParam557;
                                    case BossRushStatueUnlock(enumParam558):
                                        var13 = enumParam558;
                                }
                                var12 = var13;
                                this._itemData = dataItem5.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case PreciousLoot(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem6 = Data.item;
                                kind8 = this.kind;
                                switch (kind8) {
                                    case Weapon(enumParam559):
                                        var13 = enumParam559;
                                    case Active(enumParam560):
                                        var13 = enumParam560;
                                    case Talisman(enumParam561):
                                        var13 = enumParam561;
                                    case BagItem(enumParam562):
                                        var13 = enumParam562;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam563):
                                        var13 = enumParam563;
                                    case PreciousLoot(enumParam564):
                                        var13 = enumParam564;
                                    case Meta(enumParam565):
                                        var13 = enumParam565;
                                    case Perk(enumParam566):
                                        var13 = enumParam566;
                                    case Skin(enumParam567):
                                        var13 = enumParam567;
                                    case Head(enumParam568):
                                        var13 = enumParam568;
                                    case Aspect(enumParam569):
                                        var13 = enumParam569;
                                    case BossRushStatueUnlock(enumParam570):
                                        var13 = enumParam570;
                                }
                                var12 = var13;
                                this._itemData = dataItem6.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Meta(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem7 = Data.item;
                                kind9 = this.kind;
                                switch (kind9) {
                                    case Weapon(enumParam571):
                                        var13 = enumParam571;
                                    case Active(enumParam572):
                                        var13 = enumParam572;
                                    case Talisman(enumParam573):
                                        var13 = enumParam573;
                                    case BagItem(enumParam574):
                                        var13 = enumParam574;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam575):
                                        var13 = enumParam575;
                                    case PreciousLoot(enumParam576):
                                        var13 = enumParam576;
                                    case Meta(enumParam577):
                                        var13 = enumParam577;
                                    case Perk(enumParam578):
                                        var13 = enumParam578;
                                    case Skin(enumParam579):
                                        var13 = enumParam579;
                                    case Head(enumParam580):
                                        var13 = enumParam580;
                                    case Aspect(enumParam581):
                                        var13 = enumParam581;
                                    case BossRushStatueUnlock(enumParam582):
                                        var13 = enumParam582;
                                }
                                var12 = var13;
                                this._itemData = dataItem7.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Perk(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem8 = Data.item;
                                kind10 = this.kind;
                                switch (kind10) {
                                    case Weapon(enumParam583):
                                        var13 = enumParam583;
                                    case Active(enumParam584):
                                        var13 = enumParam584;
                                    case Talisman(enumParam585):
                                        var13 = enumParam585;
                                    case BagItem(enumParam586):
                                        var13 = enumParam586;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam587):
                                        var13 = enumParam587;
                                    case PreciousLoot(enumParam588):
                                        var13 = enumParam588;
                                    case Meta(enumParam589):
                                        var13 = enumParam589;
                                    case Perk(enumParam590):
                                        var13 = enumParam590;
                                    case Skin(enumParam591):
                                        var13 = enumParam591;
                                    case Head(enumParam592):
                                        var13 = enumParam592;
                                    case Aspect(enumParam593):
                                        var13 = enumParam593;
                                    case BossRushStatueUnlock(enumParam594):
                                        var13 = enumParam594;
                                }
                                var12 = var13;
                                this._itemData = dataItem8.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Skin(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem9 = Data.item;
                                kind11 = this.kind;
                                switch (kind11) {
                                    case Weapon(enumParam595):
                                        var13 = enumParam595;
                                    case Active(enumParam596):
                                        var13 = enumParam596;
                                    case Talisman(enumParam597):
                                        var13 = enumParam597;
                                    case BagItem(enumParam598):
                                        var13 = enumParam598;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam599):
                                        var13 = enumParam599;
                                    case PreciousLoot(enumParam600):
                                        var13 = enumParam600;
                                    case Meta(enumParam601):
                                        var13 = enumParam601;
                                    case Perk(enumParam602):
                                        var13 = enumParam602;
                                    case Skin(enumParam603):
                                        var13 = enumParam603;
                                    case Head(enumParam604):
                                        var13 = enumParam604;
                                    case Aspect(enumParam605):
                                        var13 = enumParam605;
                                    case BossRushStatueUnlock(enumParam606):
                                        var13 = enumParam606;
                                }
                                var12 = var13;
                                this._itemData = dataItem9.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Head(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem10 = Data.item;
                                kind12 = this.kind;
                                switch (kind12) {
                                    case Weapon(enumParam607):
                                        var13 = enumParam607;
                                    case Active(enumParam608):
                                        var13 = enumParam608;
                                    case Talisman(enumParam609):
                                        var13 = enumParam609;
                                    case BagItem(enumParam610):
                                        var13 = enumParam610;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam611):
                                        var13 = enumParam611;
                                    case PreciousLoot(enumParam612):
                                        var13 = enumParam612;
                                    case Meta(enumParam613):
                                        var13 = enumParam613;
                                    case Perk(enumParam614):
                                        var13 = enumParam614;
                                    case Skin(enumParam615):
                                        var13 = enumParam615;
                                    case Head(enumParam616):
                                        var13 = enumParam616;
                                    case Aspect(enumParam617):
                                        var13 = enumParam617;
                                    case BossRushStatueUnlock(enumParam618):
                                        var13 = enumParam618;
                                }
                                var12 = var13;
                                this._itemData = dataItem10.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case Aspect(_):
                    if (this.isSmallHealing()) {
                        var1 = Std.int(cast 2000);
                    } else {
                        if (this.isLargeHealing()) {
                            var1 = Std.int(cast 4000);
                        } else {
                            if (this._itemData == null) {
                                dataItem11 = Data.item;
                                kind13 = this.kind;
                                switch (kind13) {
                                    case Weapon(enumParam619):
                                        var13 = enumParam619;
                                    case Active(enumParam620):
                                        var13 = enumParam620;
                                    case Talisman(enumParam621):
                                        var13 = enumParam621;
                                    case BagItem(enumParam622):
                                        var13 = enumParam622;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam623):
                                        var13 = enumParam623;
                                    case PreciousLoot(enumParam624):
                                        var13 = enumParam624;
                                    case Meta(enumParam625):
                                        var13 = enumParam625;
                                    case Perk(enumParam626):
                                        var13 = enumParam626;
                                    case Skin(enumParam627):
                                        var13 = enumParam627;
                                    case Head(enumParam628):
                                        var13 = enumParam628;
                                    case Aspect(enumParam629):
                                        var13 = enumParam629;
                                    case BossRushStatueUnlock(enumParam630):
                                        var13 = enumParam630;
                                }
                                var12 = var13;
                                this._itemData = dataItem11.byId.get(var13);
                            }
                            var1 = this._itemData.moneyCost;
                        }
                    }
                case BossRushStatueUnlock(_):
                    var1 = 0;
            }
        }
        var p: Float = cast(var1, Int);
        if (this._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind14: tool.InventItemKind = this.kind;
            switch (kind14) {
                case Weapon(enumParam631):
                    var12 = enumParam631;
                case Active(enumParam632):
                    var12 = enumParam632;
                case Talisman(enumParam633):
                    var12 = enumParam633;
                case BagItem(enumParam634):
                    var12 = enumParam634;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam635):
                    var12 = enumParam635;
                case PreciousLoot(enumParam636):
                    var12 = enumParam636;
                case Meta(enumParam637):
                    var12 = enumParam637;
                case Perk(enumParam638):
                    var12 = enumParam638;
                case Skin(enumParam639):
                    var12 = enumParam639;
                case Head(enumParam640):
                    var12 = enumParam640;
                case Aspect(enumParam641):
                    var12 = enumParam641;
                case BossRushStatueUnlock(enumParam642):
                    var12 = enumParam642;
            }
            this._itemData = dataItem12.byId.get(var12);
        }
        var var426: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var426.group != 4 && var426.group != 5 && var426.group != 6) {
            if (this._itemData == null) {
                dataItem13 = Data.item;
                kind15 = this.kind;
                switch (kind15) {
                    case Weapon(enumParam643):
                        var12 = enumParam643;
                    case Active(enumParam644):
                        var12 = enumParam644;
                    case Talisman(enumParam645):
                        var12 = enumParam645;
                    case BagItem(enumParam646):
                        var12 = enumParam646;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam647):
                        var12 = enumParam647;
                    case PreciousLoot(enumParam648):
                        var12 = enumParam648;
                    case Meta(enumParam649):
                        var12 = enumParam649;
                    case Perk(enumParam650):
                        var12 = enumParam650;
                    case Skin(enumParam651):
                        var12 = enumParam651;
                    case Head(enumParam652):
                        var12 = enumParam652;
                    case Aspect(enumParam653):
                        var12 = enumParam653;
                    case BossRushStatueUnlock(enumParam654):
                        var12 = enumParam654;
                }
                this._itemData = dataItem13.byId.get(var12);
            }
            var var452: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var18 = var452.group == 0 || var452.group == 1 || var452.group == 2 || var452.group == 3;
        } else {
            var18 = true;
        }
        if (!var18) {
            if (this._itemData == null) {
                dataItem14 = Data.item;
                kind16 = this.kind;
                switch (kind16) {
                    case Weapon(enumParam655):
                        var12 = enumParam655;
                    case Active(enumParam656):
                        var12 = enumParam656;
                    case Talisman(enumParam657):
                        var12 = enumParam657;
                    case BagItem(enumParam658):
                        var12 = enumParam658;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam659):
                        var12 = enumParam659;
                    case PreciousLoot(enumParam660):
                        var12 = enumParam660;
                    case Meta(enumParam661):
                        var12 = enumParam661;
                    case Perk(enumParam662):
                        var12 = enumParam662;
                    case Skin(enumParam663):
                        var12 = enumParam663;
                    case Head(enumParam664):
                        var12 = enumParam664;
                    case Aspect(enumParam665):
                        var12 = enumParam665;
                    case BossRushStatueUnlock(enumParam666):
                        var12 = enumParam666;
                }
                this._itemData = dataItem14.byId.get(var12);
            }
            var19 = this._itemData.group == 7;
        } else {
            var19 = true;
        }
        if (var19) {
            var var488: Int = this.getRawItemLevel() - 1;
            var var20: Float = p + (cast 100) * var488;
            p = Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0)));
        }
        return Const.prettifyPrice(p);
    }

    public function hasTierScaling(): Bool {
        var var7: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam51):
                    var7 = enumParam51;
                case Active(enumParam52):
                    var7 = enumParam52;
                case Talisman(enumParam53):
                    var7 = enumParam53;
                case BagItem(enumParam54):
                    var7 = enumParam54;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam55):
                    var7 = enumParam55;
                case PreciousLoot(enumParam56):
                    var7 = enumParam56;
                case Meta(enumParam57):
                    var7 = enumParam57;
                case Perk(enumParam58):
                    var7 = enumParam58;
                case Skin(enumParam59):
                    var7 = enumParam59;
                case Head(enumParam60):
                    var7 = enumParam60;
                case Aspect(enumParam61):
                    var7 = enumParam61;
                case BossRushStatueUnlock(enumParam62):
                    var7 = enumParam62;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        if (this._itemData.tier1 == null) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam63):
                        var7 = enumParam63;
                    case Active(enumParam64):
                        var7 = enumParam64;
                    case Talisman(enumParam65):
                        var7 = enumParam65;
                    case BagItem(enumParam66):
                        var7 = enumParam66;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam67):
                        var7 = enumParam67;
                    case PreciousLoot(enumParam68):
                        var7 = enumParam68;
                    case Meta(enumParam69):
                        var7 = enumParam69;
                    case Perk(enumParam70):
                        var7 = enumParam70;
                    case Skin(enumParam71):
                        var7 = enumParam71;
                    case Head(enumParam72):
                        var7 = enumParam72;
                    case Aspect(enumParam73):
                        var7 = enumParam73;
                    case BossRushStatueUnlock(enumParam74):
                        var7 = enumParam74;
                }
                this._itemData = dataItem2.byId.get(var7);
            }
        } else {
            return true;
        }
        return this._itemData.tier2 != null;
    }

    public function isAffectedByTier(owner: Entity, k: String): Bool {
        var var13: String = "";
        var var12: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var15: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var16: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var17: Bool;
        var var164: Bool;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var other: String;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        if (k == null) {
            return false;
        }
        if (this.hasAffix("Colorless")) {
            return owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Brutality") && owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Tactic") && owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId("Survival");
        }
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(var30):
                    var13 = var30;
                    var12 = var30;
                case Active(var31):
                    var13 = var31;
                    var12 = var31;
                case Talisman(var32):
                    var13 = var32;
                    var12 = var32;
                case BagItem(var33):
                    var13 = var33;
                    var12 = var33;
                case __D_Passive:
                    var12 = null;
                case Consumable(var35):
                    var13 = var35;
                    var12 = var35;
                case PreciousLoot(var36):
                    var13 = var36;
                    var12 = var36;
                case Meta(var37):
                    var13 = var37;
                    var12 = var37;
                case Perk(var38):
                    var13 = var38;
                    var12 = var38;
                case Skin(var39):
                    var13 = var39;
                    var12 = var39;
                case Head(var40):
                    var13 = var40;
                    var12 = var40;
                case Aspect(var41):
                    var13 = var41;
                    var12 = var41;
                case BossRushStatueUnlock(var42):
                    var13 = var42;
                    var12 = var42;
            }
            this._itemData = dataItem.byId.get(var12);
        }
        var tier12: String = this._itemData.tier1;
        var var46: String = k;
        if (tier12 != k) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(var52):
                        var13 = var52;
                        var46 = var52;
                    case Active(var53):
                        var13 = var53;
                        var46 = var53;
                    case Talisman(var54):
                        var13 = var54;
                        var46 = var54;
                    case BagItem(var55):
                        var13 = var55;
                        var46 = var55;
                    case __D_Passive:
                        var46 = null;
                    case Consumable(var57):
                        var13 = var57;
                        var46 = var57;
                    case PreciousLoot(var58):
                        var13 = var58;
                        var46 = var58;
                    case Meta(var59):
                        var13 = var59;
                        var46 = var59;
                    case Perk(var60):
                        var13 = var60;
                        var46 = var60;
                    case Skin(var61):
                        var13 = var61;
                        var46 = var61;
                    case Head(var62):
                        var13 = var62;
                        var46 = var62;
                    case Aspect(var63):
                        var13 = var63;
                        var46 = var63;
                    case BossRushStatueUnlock(var64):
                        var13 = var64;
                        var46 = var64;
                }
                this._itemData = dataItem2.byId.get(var46);
            }
            var tier22: String = this._itemData.tier2;
            var46 = k;
            var15 = tier22 == k;
        } else {
            var15 = true;
        }
        if (!var15) {
            return false;
        }
        if (this._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = this.kind;
            switch (kind4) {
                case Weapon(var76):
                    var13 = var76;
                    var46 = var76;
                case Active(var77):
                    var13 = var77;
                    var46 = var77;
                case Talisman(var78):
                    var13 = var78;
                    var46 = var78;
                case BagItem(var79):
                    var13 = var79;
                    var46 = var79;
                case __D_Passive:
                    var46 = null;
                case Consumable(var81):
                    var13 = var81;
                    var46 = var81;
                case PreciousLoot(var82):
                    var13 = var82;
                    var46 = var82;
                case Meta(var83):
                    var13 = var83;
                    var46 = var83;
                case Perk(var84):
                    var13 = var84;
                    var46 = var84;
                case Skin(var85):
                    var13 = var85;
                    var46 = var85;
                case Head(var86):
                    var13 = var86;
                    var46 = var86;
                case Aspect(var87):
                    var13 = var87;
                    var46 = var87;
                case BossRushStatueUnlock(var88):
                    var13 = var88;
                    var46 = var88;
            }
            this._itemData = dataItem3.byId.get(var46);
        }
        var tier13: String = this._itemData.tier1;
        var var94: String = k;
        if (tier13 != k) {
            if (this._itemData == null) {
                dataItem4 = Data.item;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(var100):
                        var13 = var100;
                        var94 = var100;
                    case Active(var101):
                        var13 = var101;
                        var94 = var101;
                    case Talisman(var102):
                        var13 = var102;
                        var94 = var102;
                    case BagItem(var103):
                        var13 = var103;
                        var94 = var103;
                    case __D_Passive:
                        var94 = null;
                    case Consumable(var105):
                        var13 = var105;
                        var94 = var105;
                    case PreciousLoot(var106):
                        var13 = var106;
                        var94 = var106;
                    case Meta(var107):
                        var13 = var107;
                        var94 = var107;
                    case Perk(var108):
                        var13 = var108;
                        var94 = var108;
                    case Skin(var109):
                        var13 = var109;
                        var94 = var109;
                    case Head(var110):
                        var13 = var110;
                        var94 = var110;
                    case Aspect(var111):
                        var13 = var111;
                        var94 = var111;
                    case BossRushStatueUnlock(var112):
                        var13 = var112;
                        var94 = var112;
                }
                this._itemData = dataItem4.byId.get(var94);
            }
            var tier23: String = this._itemData.tier2;
            var94 = k;
            var16 = tier23 == k;
        } else {
            var16 = true;
        }
        if (var16) {
            if (this._itemData == null) {
                dataItem5 = Data.item;
                kind6 = this.kind;
                switch (kind6) {
                    case Weapon(var123):
                        var13 = var123;
                        var94 = var123;
                    case Active(var124):
                        var13 = var124;
                        var94 = var124;
                    case Talisman(var125):
                        var13 = var125;
                        var94 = var125;
                    case BagItem(var126):
                        var13 = var126;
                        var94 = var126;
                    case __D_Passive:
                        var94 = null;
                    case Consumable(var128):
                        var13 = var128;
                        var94 = var128;
                    case PreciousLoot(var129):
                        var13 = var129;
                        var94 = var129;
                    case Meta(var130):
                        var13 = var130;
                        var94 = var130;
                    case Perk(var131):
                        var13 = var131;
                        var94 = var131;
                    case Skin(var132):
                        var13 = var132;
                        var94 = var132;
                    case Head(var133):
                        var13 = var133;
                        var94 = var133;
                    case Aspect(var134):
                        var13 = var134;
                        var94 = var134;
                    case BossRushStatueUnlock(var135):
                        var13 = var135;
                        var94 = var135;
                }
                this._itemData = dataItem5.byId.get(var94);
            }
            if (this._itemData.tier1 != null) {
                if (this._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = this.kind;
                    switch (kind7) {
                        case Weapon(var146):
                            var13 = var146;
                            var94 = var146;
                        case Active(var147):
                            var13 = var147;
                            var94 = var147;
                        case Talisman(var148):
                            var13 = var148;
                            var94 = var148;
                        case BagItem(var149):
                            var13 = var149;
                            var94 = var149;
                        case __D_Passive:
                            var94 = null;
                        case Consumable(var151):
                            var13 = var151;
                            var94 = var151;
                        case PreciousLoot(var152):
                            var13 = var152;
                            var94 = var152;
                        case Meta(var153):
                            var13 = var153;
                            var94 = var153;
                        case Perk(var154):
                            var13 = var154;
                            var94 = var154;
                        case Skin(var155):
                            var13 = var155;
                            var94 = var155;
                        case Head(var156):
                            var13 = var156;
                            var94 = var156;
                        case Aspect(var157):
                            var13 = var157;
                            var94 = var157;
                        case BossRushStatueUnlock(var158):
                            var13 = var158;
                            var94 = var158;
                    }
                    this._itemData = dataItem6.byId.get(var94);
                }
                var17 = this._itemData.tier2 != null;
            } else {
                var17 = false;
            }
            var164 = !var17;
        } else {
            var164 = false;
        }
        if (var164) {
            return true;
        }
        if (this._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = this.kind;
            switch (kind8) {
                case Weapon(var172):
                    var13 = var172;
                    var94 = var172;
                case Active(var173):
                    var13 = var173;
                    var94 = var173;
                case Talisman(var174):
                    var13 = var174;
                    var94 = var174;
                case BagItem(var175):
                    var13 = var175;
                    var94 = var175;
                case __D_Passive:
                    var94 = null;
                case Consumable(var177):
                    var13 = var177;
                    var94 = var177;
                case PreciousLoot(var178):
                    var13 = var178;
                    var94 = var178;
                case Meta(var179):
                    var13 = var179;
                    var94 = var179;
                case Perk(var180):
                    var13 = var180;
                    var94 = var180;
                case Skin(var181):
                    var13 = var181;
                    var94 = var181;
                case Head(var182):
                    var13 = var182;
                    var94 = var182;
                case Aspect(var183):
                    var13 = var183;
                    var94 = var183;
                case BossRushStatueUnlock(var184):
                    var13 = var184;
                    var94 = var184;
            }
            this._itemData = dataItem7.byId.get(var94);
        }
        var tier14: String = this._itemData.tier1;
        var var190: String = k;
        if (tier14 == k) {
            if (this._itemData == null) {
                dataItem8 = Data.item;
                kind9 = this.kind;
                switch (kind9) {
                    case Weapon(enumParam241):
                        var190 = enumParam241;
                    case Active(enumParam242):
                        var190 = enumParam242;
                    case Talisman(enumParam243):
                        var190 = enumParam243;
                    case BagItem(enumParam244):
                        var190 = enumParam244;
                    case __D_Passive:
                        var190 = null;
                    case Consumable(enumParam245):
                        var190 = enumParam245;
                    case PreciousLoot(enumParam246):
                        var190 = enumParam246;
                    case Meta(enumParam247):
                        var190 = enumParam247;
                    case Perk(enumParam248):
                        var190 = enumParam248;
                    case Skin(enumParam249):
                        var190 = enumParam249;
                    case Head(enumParam250):
                        var190 = enumParam250;
                    case Aspect(enumParam251):
                        var190 = enumParam251;
                    case BossRushStatueUnlock(enumParam252):
                        var190 = enumParam252;
                }
                this._itemData = dataItem8.byId.get(var190);
            }
            other = this._itemData.tier2;
        } else {
            if (this._itemData == null) {
                dataItem9 = Data.item;
                kind10 = this.kind;
                switch (kind10) {
                    case Weapon(enumParam253):
                        var13 = enumParam253;
                    case Active(enumParam254):
                        var13 = enumParam254;
                    case Talisman(enumParam255):
                        var13 = enumParam255;
                    case BagItem(enumParam256):
                        var13 = enumParam256;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam257):
                        var13 = enumParam257;
                    case PreciousLoot(enumParam258):
                        var13 = enumParam258;
                    case Meta(enumParam259):
                        var13 = enumParam259;
                    case Perk(enumParam260):
                        var13 = enumParam260;
                    case Skin(enumParam261):
                        var13 = enumParam261;
                    case Head(enumParam262):
                        var13 = enumParam262;
                    case Aspect(enumParam263):
                        var13 = enumParam263;
                    case BossRushStatueUnlock(enumParam264):
                        var13 = enumParam264;
                }
                this._itemData = dataItem9.byId.get(var13);
            }
            other = this._itemData.tier1;
        }
        return owner.getTierValueFromTierId(k) >= owner.getTierValueFromTierId(other);
    }

    public function isTierCategory(k: String): Bool {
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam52):
                    var8 = enumParam52;
                case Active(enumParam53):
                    var8 = enumParam53;
                case Talisman(enumParam54):
                    var8 = enumParam54;
                case BagItem(enumParam55):
                    var8 = enumParam55;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam56):
                    var8 = enumParam56;
                case PreciousLoot(enumParam57):
                    var8 = enumParam57;
                case Meta(enumParam58):
                    var8 = enumParam58;
                case Perk(enumParam59):
                    var8 = enumParam59;
                case Skin(enumParam60):
                    var8 = enumParam60;
                case Head(enumParam61):
                    var8 = enumParam61;
                case Aspect(enumParam62):
                    var8 = enumParam62;
                case BossRushStatueUnlock(enumParam63):
                    var8 = enumParam63;
            }
            this._itemData = dataItem.byId.get(var8);
        }
        var tier12: String = this._itemData.tier1;
        var var27: String = k;
        if (tier12 != k) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam64):
                        var27 = enumParam64;
                    case Active(enumParam65):
                        var27 = enumParam65;
                    case Talisman(enumParam66):
                        var27 = enumParam66;
                    case BagItem(enumParam67):
                        var27 = enumParam67;
                    case __D_Passive:
                        var27 = null;
                    case Consumable(enumParam68):
                        var27 = enumParam68;
                    case PreciousLoot(enumParam69):
                        var27 = enumParam69;
                    case Meta(enumParam70):
                        var27 = enumParam70;
                    case Perk(enumParam71):
                        var27 = enumParam71;
                    case Skin(enumParam72):
                        var27 = enumParam72;
                    case Head(enumParam73):
                        var27 = enumParam73;
                    case Aspect(enumParam74):
                        var27 = enumParam74;
                    case BossRushStatueUnlock(enumParam75):
                        var27 = enumParam75;
                }
                this._itemData = dataItem2.byId.get(var27);
            }
        } else {
            return true;
        }
        return this._itemData.tier2 == k;
    }

    public function getItemKind(): String {
        var k: String;
        var kind2: tool.InventItemKind = this.kind;
        switch (kind2) {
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
        var var10: String = "";
        var var9: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var14: Bool;
        var var15: Bool;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(var8):
                    var10 = var8;
                    var9 = var8;
                case Active(var19):
                    var10 = var19;
                    var9 = var19;
                case Talisman(var20):
                    var10 = var20;
                    var9 = var20;
                case BagItem(var21):
                    var10 = var21;
                    var9 = var21;
                case __D_Passive:
                    var9 = null;
                case Consumable(var23):
                    var10 = var23;
                    var9 = var23;
                case PreciousLoot(var24):
                    var10 = var24;
                    var9 = var24;
                case Meta(var25):
                    var10 = var25;
                    var9 = var25;
                case Perk(var26):
                    var10 = var26;
                    var9 = var26;
                case Skin(var27):
                    var10 = var27;
                    var9 = var27;
                case Head(var28):
                    var10 = var28;
                    var9 = var28;
                case Aspect(var29):
                    var10 = var29;
                    var9 = var29;
                case BossRushStatueUnlock(var30):
                    var10 = var30;
                    var9 = var30;
            }
            this._itemData = dataItem.byId.get(var9);
        }
        var group2: Int = this._itemData.group;
        if (group2 == 7) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(var39):
                        var10 = var39;
                        var9 = var39;
                    case Active(var40):
                        var10 = var40;
                        var9 = var40;
                    case Talisman(var41):
                        var10 = var41;
                        var9 = var41;
                    case BagItem(var42):
                        var10 = var42;
                        var9 = var42;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var44):
                        var10 = var44;
                        var9 = var44;
                    case PreciousLoot(var45):
                        var10 = var45;
                        var9 = var45;
                    case Meta(var46):
                        var10 = var46;
                        var9 = var46;
                    case Perk(var47):
                        var10 = var47;
                        var9 = var47;
                    case Skin(var48):
                        var10 = var48;
                        var9 = var48;
                    case Head(var49):
                        var10 = var49;
                        var9 = var49;
                    case Aspect(var50):
                        var10 = var50;
                        var9 = var50;
                    case BossRushStatueUnlock(var51):
                        var10 = var51;
                        var9 = var51;
                }
                i._itemData = dataItem2.byId.get(var9);
            }
            var14 = i._itemData.group != 7;
        } else {
            var14 = true;
        }
        if (var14) {
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(var60):
                    var10 = var60;
                    var9 = var60;
                case Active(var61):
                    var10 = var61;
                    var9 = var61;
                case Talisman(var62):
                    var10 = var62;
                    var9 = var62;
                case BagItem(var63):
                    var10 = var63;
                    var9 = var63;
                case __D_Passive:
                    var9 = null;
                case Consumable(var65):
                    var10 = var65;
                    var9 = var65;
                case PreciousLoot(var66):
                    var10 = var66;
                    var9 = var66;
                case Meta(var67):
                    var10 = var67;
                    var9 = var67;
                case Perk(var68):
                    var10 = var68;
                    var9 = var68;
                case Skin(var69):
                    var10 = var69;
                    var9 = var69;
                case Head(var70):
                    var10 = var70;
                    var9 = var70;
                case Aspect(var71):
                    var10 = var71;
                    var9 = var71;
                case BossRushStatueUnlock(var72):
                    var10 = var72;
                    var9 = var72;
            }
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam108):
                    var10 = enumParam108;
                case Active(enumParam109):
                    var10 = enumParam109;
                case Talisman(enumParam110):
                    var10 = enumParam110;
                case BagItem(enumParam111):
                    var10 = enumParam111;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam112):
                    var10 = enumParam112;
                case PreciousLoot(enumParam113):
                    var10 = enumParam113;
                case Meta(enumParam114):
                    var10 = enumParam114;
                case Perk(enumParam115):
                    var10 = enumParam115;
                case Skin(enumParam116):
                    var10 = enumParam116;
                case Head(enumParam117):
                    var10 = enumParam117;
                case Aspect(enumParam118):
                    var10 = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    var10 = enumParam119;
            }
            var15 = var9 != var10;
        } else {
            var15 = false;
        }
        if (var15) {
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
        var var8: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam27):
                    var8 = enumParam27;
                case Active(enumParam28):
                    var8 = enumParam28;
                case Talisman(enumParam29):
                    var8 = enumParam29;
                case BagItem(enumParam30):
                    var8 = enumParam30;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam31):
                    var8 = enumParam31;
                case PreciousLoot(enumParam32):
                    var8 = enumParam32;
                case Meta(enumParam33):
                    var8 = enumParam33;
                case Perk(enumParam34):
                    var8 = enumParam34;
                case Skin(enumParam35):
                    var8 = enumParam35;
                case Head(enumParam36):
                    var8 = enumParam36;
                case Aspect(enumParam37):
                    var8 = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    var8 = enumParam38;
            }
            this._itemData = dataItem.byId.get(var8);
        }
        return this._itemData.group == g;
    }

    public function getGroup(): Null<Int> {
        var var7: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam49):
                    var7 = enumParam49;
                case Active(enumParam50):
                    var7 = enumParam50;
                case Talisman(enumParam51):
                    var7 = enumParam51;
                case BagItem(enumParam52):
                    var7 = enumParam52;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam53):
                    var7 = enumParam53;
                case PreciousLoot(enumParam54):
                    var7 = enumParam54;
                case Meta(enumParam55):
                    var7 = enumParam55;
                case Perk(enumParam56):
                    var7 = enumParam56;
                case Skin(enumParam57):
                    var7 = enumParam57;
                case Head(enumParam58):
                    var7 = enumParam58;
                case Aspect(enumParam59):
                    var7 = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    var7 = enumParam60;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        if (this._itemData == null) {
            return null;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam61):
                    var7 = enumParam61;
                case Active(enumParam62):
                    var7 = enumParam62;
                case Talisman(enumParam63):
                    var7 = enumParam63;
                case BagItem(enumParam64):
                    var7 = enumParam64;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam65):
                    var7 = enumParam65;
                case PreciousLoot(enumParam66):
                    var7 = enumParam66;
                case Meta(enumParam67):
                    var7 = enumParam67;
                case Perk(enumParam68):
                    var7 = enumParam68;
                case Skin(enumParam69):
                    var7 = enumParam69;
                case Head(enumParam70):
                    var7 = enumParam70;
                case Aspect(enumParam71):
                    var7 = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    var7 = enumParam72;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        return this._itemData.group;
    }

    public function getWeaponData(): { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Dynamic>; } {
        var var7: String = "";
        var get2: Dynamic;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = cast null;
        var kind4: tool.InventItemKind = cast null;
        var var53: Int = 0;
        var get3: Dynamic = null;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam74):
                    var7 = enumParam74;
                case Active(enumParam75):
                    var7 = enumParam75;
                case Talisman(enumParam76):
                    var7 = enumParam76;
                case BagItem(enumParam77):
                    var7 = enumParam77;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam78):
                    var7 = enumParam78;
                case PreciousLoot(enumParam79):
                    var7 = enumParam79;
                case Meta(enumParam80):
                    var7 = enumParam80;
                case Perk(enumParam81):
                    var7 = enumParam81;
                case Skin(enumParam82):
                    var7 = enumParam82;
                case Head(enumParam83):
                    var7 = enumParam83;
                case Aspect(enumParam84):
                    var7 = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    var7 = enumParam85;
            }
            get2 = dataItem.byId.get(var7);
            this._itemData = get2;
        }
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var28.group != 4 && var28.group != 5 && var28.group != 6) {
            return null;
        }
        try {
            var kind3: tool.InventItemKind = this.kind;
            var var35: Int = Type.enumIndex(kind3);
            var7 = switch (kind3) {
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
            return Cdb.getWeapon(var7);
        } catch (get2:Dynamic) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind4 = this.kind;
                var53 = Type.enumIndex(kind4);
                var7 = switch (kind4) {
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
                get3 = dataItem2.byId.get(var7);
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
        var var7: String = "";
        var v: Null<Float>;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam96):
                    var7 = enumParam96;
                case Active(enumParam97):
                    var7 = enumParam97;
                case Talisman(enumParam98):
                    var7 = enumParam98;
                case BagItem(enumParam99):
                    var7 = enumParam99;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam100):
                    var7 = enumParam100;
                case PreciousLoot(enumParam101):
                    var7 = enumParam101;
                case Meta(enumParam102):
                    var7 = enumParam102;
                case Perk(enumParam103):
                    var7 = enumParam103;
                case Skin(enumParam104):
                    var7 = enumParam104;
                case Head(enumParam105):
                    var7 = enumParam105;
                case Aspect(enumParam106):
                    var7 = enumParam106;
                case BossRushStatueUnlock(enumParam107):
                    var7 = enumParam107;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var33.group != 4 && var33.group != 5 && var33.group != 6 || !this.hasTag("Shield")) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam108):
                    var7 = enumParam108;
                case Active(enumParam109):
                    var7 = enumParam109;
                case Talisman(enumParam110):
                    var7 = enumParam110;
                case BagItem(enumParam111):
                    var7 = enumParam111;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam112):
                    var7 = enumParam112;
                case PreciousLoot(enumParam113):
                    var7 = enumParam113;
                case Meta(enumParam114):
                    var7 = enumParam114;
                case Perk(enumParam115):
                    var7 = enumParam115;
                case Skin(enumParam116):
                    var7 = enumParam116;
                case Head(enumParam117):
                    var7 = enumParam117;
                case Aspect(enumParam118):
                    var7 = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    var7 = enumParam119;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this._itemData.props;
        if (props2.prct == null) {
            v = 0.75;
        } else {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam120):
                        var7 = enumParam120;
                    case Active(enumParam121):
                        var7 = enumParam121;
                    case Talisman(enumParam122):
                        var7 = enumParam122;
                    case BagItem(enumParam123):
                        var7 = enumParam123;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam124):
                        var7 = enumParam124;
                    case PreciousLoot(enumParam125):
                        var7 = enumParam125;
                    case Meta(enumParam126):
                        var7 = enumParam126;
                    case Perk(enumParam127):
                        var7 = enumParam127;
                    case Skin(enumParam128):
                        var7 = enumParam128;
                    case Head(enumParam129):
                        var7 = enumParam129;
                    case Aspect(enumParam130):
                        var7 = enumParam130;
                    case BossRushStatueUnlock(enumParam131):
                        var7 = enumParam131;
                }
                this._itemData = dataItem3.byId.get(var7);
            }
            v = this._itemData.props.prct;
        }
        if (this.hasAffix("ShieldAbsorb")) {
            var var87: Float = cast(v, Float);
            v = var87 + cast((cast Data.affix.byId.get("ShieldAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
        }
        return cast(v, Float);
    }

    public function getBaseWeaponDPS(withCrit: Null<Bool> = false): Int {
        var var10: String = "";
        var var9: String = "";
        var var24: Float;
        var typeof2: Type.ValueType;
        var var202: String;
        var var33: Array<Float>;
        var var106: Float;
        var var38: Float;
        var var116: Float;
        var var128: Float;
        var var141: Float;
        var var159: Float;
        var var175: Float;
        var var183: Float;
        var var224: Float;
        var typeof3: Type.ValueType;
        var var353: String;
        var var236: Array<Float>;
        var var249: Float;
        var var258: Float;
        var var263: Float;
        var var276: Float;
        var var292: Float;
        var var310: Float;
        var var326: Float;
        var var334: Float;
        var var376: Float;
        var typeof4: Type.ValueType;
        var var505: String;
        var var388: Array<Float>;
        var var401: Float;
        var var410: Float;
        var var415: Float;
        var var428: Float;
        var var444: Float;
        var var462: Float;
        var var478: Float;
        var var486: Float;
        var var528: Float;
        var typeof5: Type.ValueType;
        var var657: String;
        var var540: Array<Float>;
        var var553: Float;
        var var562: Float;
        var var567: Float;
        var var580: Float;
        var var596: Float;
        var var614: Float;
        var var630: Float;
        var var638: Float;
        var var680: Float;
        var typeof6: Type.ValueType;
        var var809: String;
        var var692: Array<Float>;
        var var705: Float;
        var var714: Float;
        var var719: Float;
        var var732: Float;
        var var748: Float;
        var var766: Float;
        var var782: Float;
        var var790: Float;
        var var832: Float;
        var typeof7: Type.ValueType;
        var var961: String;
        var var844: Array<Float>;
        var var857: Float;
        var var866: Float;
        var var871: Float;
        var var884: Float;
        var var900: Float;
        var var918: Float;
        var var934: Float;
        var var942: Float;
        var var984: Float;
        var typeof8: Type.ValueType;
        var var1113: String;
        var var996: Array<Float>;
        var var1009: Float;
        var var1018: Float;
        var var1023: Float;
        var var1036: Float;
        var var1052: Float;
        var var1070: Float;
        var var1086: Float;
        var var1094: Float;
        var cPower: Dynamic;
        var power: Float;
        var typeof9: Type.ValueType;
        var var1165: String;
        var var1141: Array<Float>;
        var var1146: Float;
        var var1175: Float;
        var var1177: Null<Float>;
        var critMul: Float;
        var critBonus: Float;
        var hasAffix2: Bool;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: Dynamic;
        var var1188: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props3: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hasAffix3: Bool;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get3: Dynamic;
        var var1200: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props4: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hasAffix4: Bool;
        var dataAffix3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get4: Dynamic;
        var var1212: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props5: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var1219: Float;
        var wInfItem: String;
        var wInfStrikeChain: Array<Dynamic>;
        var cCoolDown: Float;
        var cLockCtrlAfter: Float;
        var cCharge: Float;
        var var51: Float;
        var cLockCtrlAfter2: Float;
        var wInfStrikeChain2: Array<Dynamic>;
        var cCoolDown2: Float;
        var cLockCtrlAfter3: Float;
        var cCharge2: Float;
        var var1361: Float;
        var cLockCtrlAfter4: Float;
        var cLockCtrlAfter5: Float;
        var cLockCtrlAfter6: Float;
        var cLockCtrlAfter7: Float;
        var var1396: Float;
        var cProps: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cCoolDown3: Float;
        var cLockCtrlAfter8: Float;
        var var1408: Null<Float>;
        var var1410: Float;
        var var1411: Float;
        var item3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var hits: Int;
        var cPower2: Dynamic;
        var var1419: Float;
        var typeof10: Type.ValueType;
        var var1454: String;
        var var1431: Array<Float>;
        var var1435: Float;
        var cCoolDown4: Float;
        var var1467: Float;
        var item5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var rawItemLevel: Int;
        var rightS: tool.InventItem;
        var rawItemLevel2: Int;
        var leftS: tool.InventItem;
        var damageBonus: Float;
        var mult: Float;
        var baseWeaponDPS: Int;
        var baseWeaponDPS2: Int;
        var var1493: Float;
        var var1503: Float;
        var cProps2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsPower2: Dynamic;
        var typeof11: Type.ValueType;
        var var1543: String;
        var var1519: Array<Float>;
        var var1524: Float;
        var cCoolDown5: Float;
        var cLockCtrlAfter9: Float;
        var cCharge3: Float;
        var var52: Float;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var holdDuration: Float;
        var item4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props7: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var dotDuration: Null<Float>;
        var cPower3: Dynamic;
        var var1582: Float;
        var typeof12: Type.ValueType;
        var var1618: String;
        var var1594: Array<Float>;
        var var1599: Float;
        var cProps3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps: Dynamic;
        var var1637: Float;
        var typeof13: Type.ValueType;
        var var1673: String;
        var var1649: Array<Float>;
        var var1654: Float;
        var cProps4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var1686: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var cCharge4: Float;
        var var1693: Float;
        var cLockCtrlAfter10: Float;
        var cProps5: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cCoolDown6: Float;
        var cLockCtrlAfter11: Float;
        var cProps6: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsFullCharge: Float;
        var var1710: Float;
        var cCoolDown7: Float;
        var cLockCtrlAfter12: Float;
        var cCharge5: Float;
        var var1717: Float;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsPower: Dynamic;
        var var1745: Float;
        var typeof14: Type.ValueType;
        var var1781: String;
        var var1757: Array<Float>;
        var var1762: Float;
        var cCoolDown8: Float;
        var var1793: Float;
        var cLockCtrlAfter13: Float;
        var var1795: Float;
        var infProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId7: haxe.ds.StringMap<Dynamic>;
        var var1825: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower22: Dynamic;
        var var1830: Float;
        var typeof15: Type.ValueType;
        var var1866: String;
        var var1842: Array<Float>;
        var var1847: Float;
        var cLockCtrlAfter14: Float;
        var var1880: Float;
        var cLockCtrlAfter15: Float;
        var i1: Int;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId8: haxe.ds.StringMap<Dynamic>;
        var var1909: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props8: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var bonus2: Null<Float>;
        var bonus3: Int;
        var cProps7: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsCount: Null<Int>;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId9: haxe.ds.StringMap<Dynamic>;
        var var1940: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props9: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var bonus4: Null<Float>;
        var var1946: Int;
        var cProps8: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cCoolDown9: Float;
        var cLockCtrlAfter16: Float;
        var cCharge6: Float;
        var var1958: Float;
        var cProps9: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var1965: Float;
        var cProps10: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsThreshold: Float;
        var cProps11: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cLockCtrlAfter17: Float;
        var var1980: Float;
        var cProps12: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsTick: Float;
        var cProps13: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cProps14: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var1995: Float;
        var cProps15: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cLockCtrlAfter18: Float;
        var var2003: Float;
        var cProps16: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsTick2: Float;
        var cProps17: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var2010: Float;
        var cProps18: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId10: haxe.ds.StringMap<Dynamic>;
        var infProps5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var2044: Float;
        var hasAffix5: Bool;
        var cLockCtrlAfter19: Float;
        var cProps19: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var2066: Float;
        var cProps20: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cLockCtrlAfter20: Float;
        var cLockCtrlAfter21: Float;
        var cCoolDown10: Float;
        var cProps21: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsFullCharge2: Float;
        var cProps22: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var2090: Float;
        var var2091: Float;
        var cLockCtrlAfter22: Float;
        var cCoolDown11: Float;
        var cCharge7: Float;
        var var2097: Float;
        var cProps23: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var2106: Float;
        var cLockCtrlAfter23: Float;
        var cLockCtrlAfter24: Float;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var byId11: haxe.ds.StringMap<Dynamic>;
        var var2140: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var ammo: Null<Int>;
        var cProps24: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var cLockCtrlAfter25: Float;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(var8):
                    var10 = var8;
                    var9 = var8;
                case Active(var64):
                    var10 = var64;
                    var9 = var64;
                case Talisman(var65):
                    var10 = var65;
                    var9 = var65;
                case BagItem(var66):
                    var10 = var66;
                    var9 = var66;
                case __D_Passive:
                    var9 = null;
                case Consumable(var68):
                    var10 = var68;
                    var9 = var68;
                case PreciousLoot(var69):
                    var10 = var69;
                    var9 = var69;
                case Meta(var70):
                    var10 = var70;
                    var9 = var70;
                case Perk(var71):
                    var10 = var71;
                    var9 = var71;
                case Skin(var72):
                    var10 = var72;
                    var9 = var72;
                case Head(var73):
                    var10 = var73;
                    var9 = var73;
                case Aspect(var74):
                    var10 = var74;
                    var9 = var74;
                case BossRushStatueUnlock(var75):
                    var10 = var75;
                    var9 = var75;
            }
            this._itemData = dataItem.byId.get(var9);
        }
        var var77: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var77.group != 4 && var77.group != 5 && var77.group != 6) {
            return 0;
        }
        var d: Float = 0.0;
        var t: Float = 0.0;
        var wInf: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Dynamic>; } = this.getWeaponData();
        var i: Int = 0;
        var dmgBonus: Float = 1.0;
        if (this.hasAffix("HeavyDamage")) {
            var propsPrct: Null<Float> = (cast Data.affix.byId.get("HeavyDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct == null) {
                var24 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPrct);
                switch (typeof2) {
                    case TInt, TFloat:
                        var24 = cast(propsPrct, Float);
                    case TBool:
                        var24 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var30):
                        if (var30 != hl.types.ArrayBase) {
                            if (var30 != String) {
                                var24 = 0.0;
                            } else {
                                if (propsPrct == null) {
                                    var202 = null;
                                } else {
                                    var202 = Std.string(propsPrct);
                                }
                                var24 = cast(Std.parseInt("0x" + var202.substr(1, 999)), Int);
                            }
                        } else {
                            var33 = cast cast propsPrct;
                            if (var33.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var106 = var33[0];
                                    if (null == null) {
                                        var38 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var116 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var116;
                                        var38 = 0.9 + ((Std.int(var116) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var128 = var106 * var38;
                                    if (Type.typeof(var33[0]) == Type.ValueType.TInt) {
                                        var141 = Std.int((var128 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0)));
                                    } else {
                                        var141 = var128;
                                    }
                                    var24 = var141;
                                } else {
                                    var24 = var33[0];
                                }
                            } else {
                                if (false) {
                                    var24 = (var33[0] + var33[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var159 = var33[0];
                                        var24 = var159 + Math.random() * (var33[1] - var159);
                                    } else {
                                        var175 = var33[0];
                                        var183 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var183;
                                        var24 = var175 + ((Std.int(var183) & 1073741823) : Int) % 10007 / 10007.0 * (var33[1] - var175);
                                    }
                                }
                            }
                        }
                    default:
                        var24 = 0.0;
                }
            }
            dmgBonus += var24;
        }
        if (this.hasAffix("HeavyDamageRare")) {
            var propsPrct2: Null<Float> = (cast Data.affix.byId.get("HeavyDamageRare") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct2 == null) {
                var224 = 0.0;
            } else {
                typeof3 = Type.typeof(propsPrct2);
                switch (typeof3) {
                    case TInt, TFloat:
                        var224 = cast(propsPrct2, Float);
                    case TBool:
                        var224 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var232):
                        if (var232 != hl.types.ArrayBase) {
                            if (var232 != String) {
                                var224 = 0.0;
                            } else {
                                if (propsPrct2 == null) {
                                    var353 = null;
                                } else {
                                    var353 = Std.string(propsPrct2);
                                }
                                var224 = cast(Std.parseInt("0x" + var353.substr(1, 999)), Int);
                            }
                        } else {
                            var236 = cast cast propsPrct2;
                            if (var236.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var249 = var236[0];
                                    if (null == null) {
                                        var258 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var263 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var263;
                                        var258 = 0.9 + ((Std.int(var263) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var276 = var249 * var258;
                                    if (Type.typeof(var236[0]) == Type.ValueType.TInt) {
                                        var292 = Std.int((var276 > 0.0 ? var276 + 0.5 : (var276 < 0.0 ? var276 - 0.5 : 0.0)));
                                    } else {
                                        var292 = var276;
                                    }
                                    var224 = var292;
                                } else {
                                    var224 = var236[0];
                                }
                            } else {
                                if (false) {
                                    var224 = (var236[0] + var236[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var310 = var236[0];
                                        var224 = var310 + Math.random() * (var236[1] - var310);
                                    } else {
                                        var326 = var236[0];
                                        var334 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var334;
                                        var224 = var326 + ((Std.int(var334) & 1073741823) : Int) % 10007 / 10007.0 * (var236[1] - var326);
                                    }
                                }
                            }
                        }
                    default:
                        var224 = 0.0;
                }
            }
            dmgBonus += var224;
        }
        if (this.hasAffix("MoreDamage")) {
            var propsPrct3: Null<Float> = (cast Data.affix.byId.get("MoreDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct3 == null) {
                var376 = 0.0;
            } else {
                typeof4 = Type.typeof(propsPrct3);
                switch (typeof4) {
                    case TInt, TFloat:
                        var376 = cast(propsPrct3, Float);
                    case TBool:
                        var376 = (cast(propsPrct3, Bool) == true ? 1.0 : 0.0);
                    case TClass(var384):
                        if (var384 != hl.types.ArrayBase) {
                            if (var384 != String) {
                                var376 = 0.0;
                            } else {
                                if (propsPrct3 == null) {
                                    var505 = null;
                                } else {
                                    var505 = Std.string(propsPrct3);
                                }
                                var376 = cast(Std.parseInt("0x" + var505.substr(1, 999)), Int);
                            }
                        } else {
                            var388 = cast cast propsPrct3;
                            if (var388.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var401 = var388[0];
                                    if (null == null) {
                                        var410 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var415 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var415;
                                        var410 = 0.9 + ((Std.int(var415) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var428 = var401 * var410;
                                    if (Type.typeof(var388[0]) == Type.ValueType.TInt) {
                                        var444 = Std.int((var428 > 0.0 ? var428 + 0.5 : (var428 < 0.0 ? var428 - 0.5 : 0.0)));
                                    } else {
                                        var444 = var428;
                                    }
                                    var376 = var444;
                                } else {
                                    var376 = var388[0];
                                }
                            } else {
                                if (false) {
                                    var376 = (var388[0] + var388[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var462 = var388[0];
                                        var376 = var462 + Math.random() * (var388[1] - var462);
                                    } else {
                                        var478 = var388[0];
                                        var486 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var486;
                                        var376 = var478 + ((Std.int(var486) & 1073741823) : Int) % 10007 / 10007.0 * (var388[1] - var478);
                                    }
                                }
                            }
                        }
                    default:
                        var376 = 0.0;
                }
            }
            dmgBonus += var376;
        }
        if (this.hasAffix("DoubleDamage")) {
            var propsPrct4: Null<Float> = (cast Data.affix.byId.get("DoubleDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct4 == null) {
                var528 = 0.0;
            } else {
                typeof5 = Type.typeof(propsPrct4);
                switch (typeof5) {
                    case TInt, TFloat:
                        var528 = cast(propsPrct4, Float);
                    case TBool:
                        var528 = (cast(propsPrct4, Bool) == true ? 1.0 : 0.0);
                    case TClass(var536):
                        if (var536 != hl.types.ArrayBase) {
                            if (var536 != String) {
                                var528 = 0.0;
                            } else {
                                if (propsPrct4 == null) {
                                    var657 = null;
                                } else {
                                    var657 = Std.string(propsPrct4);
                                }
                                var528 = cast(Std.parseInt("0x" + var657.substr(1, 999)), Int);
                            }
                        } else {
                            var540 = cast cast propsPrct4;
                            if (var540.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var553 = var540[0];
                                    if (null == null) {
                                        var562 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var567 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var567;
                                        var562 = 0.9 + ((Std.int(var567) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var580 = var553 * var562;
                                    if (Type.typeof(var540[0]) == Type.ValueType.TInt) {
                                        var596 = Std.int((var580 > 0.0 ? var580 + 0.5 : (var580 < 0.0 ? var580 - 0.5 : 0.0)));
                                    } else {
                                        var596 = var580;
                                    }
                                    var528 = var596;
                                } else {
                                    var528 = var540[0];
                                }
                            } else {
                                if (false) {
                                    var528 = (var540[0] + var540[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var614 = var540[0];
                                        var528 = var614 + Math.random() * (var540[1] - var614);
                                    } else {
                                        var630 = var540[0];
                                        var638 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var638;
                                        var528 = var630 + ((Std.int(var638) & 1073741823) : Int) % 10007 / 10007.0 * (var540[1] - var630);
                                    }
                                }
                            }
                        }
                    default:
                        var528 = 0.0;
                }
            }
            dmgBonus += var528;
        }
        if (this.hasAffix("DoubleDamageFree")) {
            var propsPrct5: Null<Float> = (cast Data.affix.byId.get("DoubleDamageFree") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct5 == null) {
                var680 = 0.0;
            } else {
                typeof6 = Type.typeof(propsPrct5);
                switch (typeof6) {
                    case TInt, TFloat:
                        var680 = cast(propsPrct5, Float);
                    case TBool:
                        var680 = (cast(propsPrct5, Bool) == true ? 1.0 : 0.0);
                    case TClass(var688):
                        if (var688 != hl.types.ArrayBase) {
                            if (var688 != String) {
                                var680 = 0.0;
                            } else {
                                if (propsPrct5 == null) {
                                    var809 = null;
                                } else {
                                    var809 = Std.string(propsPrct5);
                                }
                                var680 = cast(Std.parseInt("0x" + var809.substr(1, 999)), Int);
                            }
                        } else {
                            var692 = cast cast propsPrct5;
                            if (var692.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var705 = var692[0];
                                    if (null == null) {
                                        var714 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var719 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var719;
                                        var714 = 0.9 + ((Std.int(var719) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var732 = var705 * var714;
                                    if (Type.typeof(var692[0]) == Type.ValueType.TInt) {
                                        var748 = Std.int((var732 > 0.0 ? var732 + 0.5 : (var732 < 0.0 ? var732 - 0.5 : 0.0)));
                                    } else {
                                        var748 = var732;
                                    }
                                    var680 = var748;
                                } else {
                                    var680 = var692[0];
                                }
                            } else {
                                if (false) {
                                    var680 = (var692[0] + var692[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var766 = var692[0];
                                        var680 = var766 + Math.random() * (var692[1] - var766);
                                    } else {
                                        var782 = var692[0];
                                        var790 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var790;
                                        var680 = var782 + ((Std.int(var790) & 1073741823) : Int) % 10007 / 10007.0 * (var692[1] - var782);
                                    }
                                }
                            }
                        }
                    default:
                        var680 = 0.0;
                }
            }
            dmgBonus += var680;
        }
        if (this.hasAffix("QuadDamage")) {
            var propsPrct6: Null<Float> = (cast Data.affix.byId.get("QuadDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct6 == null) {
                var832 = 0.0;
            } else {
                typeof7 = Type.typeof(propsPrct6);
                switch (typeof7) {
                    case TInt, TFloat:
                        var832 = cast(propsPrct6, Float);
                    case TBool:
                        var832 = (cast(propsPrct6, Bool) == true ? 1.0 : 0.0);
                    case TClass(var840):
                        if (var840 != hl.types.ArrayBase) {
                            if (var840 != String) {
                                var832 = 0.0;
                            } else {
                                if (propsPrct6 == null) {
                                    var961 = null;
                                } else {
                                    var961 = Std.string(propsPrct6);
                                }
                                var832 = cast(Std.parseInt("0x" + var961.substr(1, 999)), Int);
                            }
                        } else {
                            var844 = cast cast propsPrct6;
                            if (var844.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var857 = var844[0];
                                    if (null == null) {
                                        var866 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var871 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var871;
                                        var866 = 0.9 + ((Std.int(var871) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var884 = var857 * var866;
                                    if (Type.typeof(var844[0]) == Type.ValueType.TInt) {
                                        var900 = Std.int((var884 > 0.0 ? var884 + 0.5 : (var884 < 0.0 ? var884 - 0.5 : 0.0)));
                                    } else {
                                        var900 = var884;
                                    }
                                    var832 = var900;
                                } else {
                                    var832 = var844[0];
                                }
                            } else {
                                if (false) {
                                    var832 = (var844[0] + var844[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var918 = var844[0];
                                        var832 = var918 + Math.random() * (var844[1] - var918);
                                    } else {
                                        var934 = var844[0];
                                        var942 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var942;
                                        var832 = var934 + ((Std.int(var942) & 1073741823) : Int) % 10007 / 10007.0 * (var844[1] - var934);
                                    }
                                }
                            }
                        }
                    default:
                        var832 = 0.0;
                }
            }
            dmgBonus += var832;
        }
        if (this.hasAffix("QuadDamageFree")) {
            var propsPrct7: Null<Float> = (cast Data.affix.byId.get("QuadDamageFree") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
            if (propsPrct7 == null) {
                var984 = 0.0;
            } else {
                typeof8 = Type.typeof(propsPrct7);
                switch (typeof8) {
                    case TInt, TFloat:
                        var984 = cast(propsPrct7, Float);
                    case TBool:
                        var984 = (cast(propsPrct7, Bool) == true ? 1.0 : 0.0);
                    case TClass(var992):
                        if (var992 != hl.types.ArrayBase) {
                            if (var992 != String) {
                                var984 = 0.0;
                            } else {
                                if (propsPrct7 == null) {
                                    var1113 = null;
                                } else {
                                    var1113 = Std.string(propsPrct7);
                                }
                                var984 = cast(Std.parseInt("0x" + var1113.substr(1, 999)), Int);
                            }
                        } else {
                            var996 = cast cast propsPrct7;
                            if (var996.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var1009 = var996[0];
                                    if (null == null) {
                                        var1018 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var1023 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var1023;
                                        var1018 = 0.9 + ((Std.int(var1023) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var1036 = var1009 * var1018;
                                    if (Type.typeof(var996[0]) == Type.ValueType.TInt) {
                                        var1052 = Std.int((var1036 > 0.0 ? var1036 + 0.5 : (var1036 < 0.0 ? var1036 - 0.5 : 0.0)));
                                    } else {
                                        var1052 = var1036;
                                    }
                                    var984 = var1052;
                                } else {
                                    var984 = var996[0];
                                }
                            } else {
                                if (false) {
                                    var984 = (var996[0] + var996[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var1070 = var996[0];
                                        var984 = var1070 + Math.random() * (var996[1] - var1070);
                                    } else {
                                        var1086 = var996[0];
                                        var1094 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var1094;
                                        var984 = var1086 + ((Std.int(var1094) & 1073741823) : Int) % 10007 / 10007.0 * (var996[1] - var1086);
                                    }
                                }
                            }
                        }
                    default:
                        var984 = 0.0;
                }
            }
            dmgBonus += var984;
        }
        for (c in wInf.strikeChain) {
            cPower = c.power;
            if (cPower == null) {
                power = 0.0;
            } else {
                typeof9 = Type.typeof(cPower);
                switch (typeof9) {
                    case TInt, TFloat:
                        power = cast(cPower, Float);
                    case TBool:
                        power = (cast(cPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var1137):
                        if (var1137 != hl.types.ArrayBase) {
                            if (var1137 != String) {
                                power = 0.0;
                            } else {
                                if (cPower == null) {
                                    var1165 = null;
                                } else {
                                    var1165 = Std.string(cPower);
                                }
                                power = cast(Std.parseInt("0x" + var1165.substr(1, 999)), Int);
                            }
                        } else {
                            var1141 = cPower;
                            if (var1141.length == 1) {
                                var1146 = var1141[0];
                            } else {
                                var1146 = (var1141[0] + var1141[1]) * 0.5;
                            }
                            power = var1146;
                        }
                    default:
                        power = 0.0;
                }
            }
            var1175 = cast 2;
            if (c.critMul != null) {
                var1177 = c.critMul;
            } else {
                var1177 = cast 1;
            }
            critMul = var1175 * cast(var1177, Float);
            critBonus = 0.0;
            hasAffix2 = this.hasAffix("SuperCrit");
            if (hasAffix2) {
                dataAffix = Data.affix;
                byId2 = dataAffix.byId;
                get2 = dataAffix.byId.get("SuperCrit");
                var1188 = get2;
                props3 = var1188.props;
                critBonus += cast(var1188.props.prct, Float);
            }
            hasAffix3 = this.hasAffix("HeavyCrit");
            if (hasAffix3) {
                dataAffix2 = Data.affix;
                byId3 = dataAffix2.byId;
                get3 = dataAffix2.byId.get("HeavyCrit");
                var1200 = get3;
                props4 = var1200.props;
                critBonus += cast(var1200.props.prct, Float);
            }
            hasAffix4 = this.hasAffix("MegaCrit");
            if (hasAffix4) {
                dataAffix3 = Data.affix;
                byId4 = dataAffix3.byId;
                get4 = dataAffix3.byId.get("MegaCrit");
                var1212 = get4;
                props5 = var1212.props;
                critBonus += cast(var1212.props.prct, Float);
            }
            var1219 = critMul + critMul * critBonus / dmgBonus;
            critMul = var1219;
            wInfItem = wInf.item;
            if (wInfItem == null) {
                d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                wInfStrikeChain = wInf.strikeChain;
                if (wInf.strikeChain.length == 1) {
                    cCoolDown = c.coolDown;
                    cLockCtrlAfter = c.lockCtrlAfter;
                    cCharge = c.charge;
                    if (cLockCtrlAfter < cCoolDown) {
                        var51 = cCoolDown;
                    } else {
                        var51 = cLockCtrlAfter;
                    }
                    t += cCharge + var51;
                } else {
                    cLockCtrlAfter2 = c.lockCtrlAfter;
                    t += c.charge + c.lockCtrlAfter;
                }
            } else {
                switch (wInfItem) {
                    case "AlucardShield":
                        if (i < 3) {
                            if (i > 0) {
                                d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                            }
                            cLockCtrlAfter5 = c.lockCtrlAfter;
                            t += c.charge + c.lockCtrlAfter;
                        }
                    case "BaseballBat":
                        if (cast(withCrit, Bool)) {
                            if (c.canCrit) {
                                d += power * critMul;
                                cLockCtrlAfter6 = c.lockCtrlAfter;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        } else {
                            if (!c.canCrit) {
                                d += power;
                                cLockCtrlAfter7 = c.lockCtrlAfter;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        }
                    case "BehemothHammer":
                        if (cast(withCrit, Bool) && c.canCrit) {
                            var1396 = critMul * 2.0;
                        } else {
                            cProps = c.props;
                            var1396 = 1.0 + c.charge / cast(c.props.threshold, Float);
                        }
                        d += power * var1396;
                        cCoolDown3 = c.coolDown;
                        cLockCtrlAfter8 = c.lockCtrlAfter;
                        if (cast(withCrit, Bool)) {
                            var1408 = c.props.threshold;
                        } else {
                            var1408 = c.charge;
                        }
                        var1410 = cast(var1408, Float);
                        if (cLockCtrlAfter8 < cCoolDown3) {
                            var1411 = cCoolDown3;
                        } else {
                            var1411 = cLockCtrlAfter8;
                        }
                        t += var1410 + var1411;
                    case "Boomerang":
                        item3 = (wInf : Data.Weapon).item;
                        props2 = item3.props;
                        hits = cast(item3.props.count, Int) + 5;
                        cPower2 = c.power;
                        if (cPower2 == null) {
                            var1419 = 0.0;
                        } else {
                            typeof10 = Type.typeof(cPower2);
                            switch (typeof10) {
                                case TInt, TFloat:
                                    var1419 = cast(cPower2, Float);
                                case TBool:
                                    var1419 = (cast(cPower2, Bool) == true ? 1.0 : 0.0);
                                case TClass(var1427):
                                    if (var1427 != hl.types.ArrayBase) {
                                        if (var1427 != String) {
                                            var1419 = 0.0;
                                        } else {
                                            if (cPower2 == null) {
                                                var1454 = null;
                                            } else {
                                                var1454 = Std.string(cPower2);
                                            }
                                            var1419 = cast(Std.parseInt("0x" + var1454.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var1431 = cPower2;
                                        if (var1431.length == 1) {
                                            var1435 = var1431[0];
                                        } else {
                                            var1435 = (var1431[0] + var1431[1]) * 0.5;
                                        }
                                        var1419 = var1435;
                                    }
                                default:
                                    var1419 = 0.0;
                            }
                        }
                        d += var1419 * hits;
                        cCoolDown4 = c.coolDown;
                        var1467 = c.charge + c.coolDown;
                        item5 = (wInf : Data.Weapon).item;
                        props6 = item5.props;
                        t += var1467 + cast(item5.props.tick, Float) * hits + 0.65;
                    case "CombinedTickScythe":
                        rawItemLevel = this.getRawItemLevel();
                        rightS = tool.InventItem.fromItem("TickScytheRight", rawItemLevel);
                        rawItemLevel2 = this.getRawItemLevel();
                        leftS = tool.InventItem.fromItem("TickScytheLeft", rawItemLevel2);
                        damageBonus = this.getDamageBonus();
                        mult = 1.0 + damageBonus * dmgBonus;
                        baseWeaponDPS = rightS.getBaseWeaponDPS(withCrit);
                        baseWeaponDPS2 = leftS.getBaseWeaponDPS(withCrit);
                        var1493 = (baseWeaponDPS + baseWeaponDPS2) / 2.0 * mult;
                        return Std.int((var1493 > 0.0 ? var1493 + 0.5 : (var1493 < 0.0 ? var1493 - 0.5 : 0.0)));
                    case "ExplosiveCrossBow":
                        if (cast(withCrit, Bool) && c.canCrit) {
                            var1503 = var1219 * power;
                        } else {
                            cProps2 = c.props;
                            propsPower2 = c.props.power2;
                            if (propsPower2 == null) {
                                var1503 = 0.0;
                            } else {
                                typeof11 = Type.typeof(propsPower2);
                                switch (typeof11) {
                                    case TInt, TFloat:
                                        var1503 = cast(propsPower2, Float);
                                    case TBool:
                                        var1503 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                                    case TClass(var1515):
                                        if (var1515 != hl.types.ArrayBase) {
                                            if (var1515 != String) {
                                                var1503 = 0.0;
                                            } else {
                                                if (propsPower2 == null) {
                                                    var1543 = null;
                                                } else {
                                                    var1543 = Std.string(propsPower2);
                                                }
                                                var1503 = cast(Std.parseInt("0x" + var1543.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var1519 = propsPower2;
                                            if (var1519.length == 1) {
                                                var1524 = var1519[0];
                                            } else {
                                                var1524 = (var1519[0] + var1519[1]) * 0.5;
                                            }
                                            var1503 = var1524;
                                        }
                                    default:
                                        var1503 = 0.0;
                                }
                            }
                        }
                        d += var1503;
                        cCoolDown5 = c.coolDown;
                        cLockCtrlAfter9 = c.lockCtrlAfter;
                        cCharge3 = c.charge;
                        if (cLockCtrlAfter9 < cCoolDown5) {
                            var52 = cCoolDown5;
                        } else {
                            var52 = cLockCtrlAfter9;
                        }
                        t += cCharge3 + var52;
                    case "FlameThrower":
                        if (this._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = this.kind;
                            switch (kind3) {
                                case Weapon(enumParam2082):
                                    var10 = enumParam2082;
                                case Active(enumParam2083):
                                    var10 = enumParam2083;
                                case Talisman(enumParam2084):
                                    var10 = enumParam2084;
                                case BagItem(enumParam2085):
                                    var10 = enumParam2085;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2086):
                                    var10 = enumParam2086;
                                case PreciousLoot(enumParam2087):
                                    var10 = enumParam2087;
                                case Meta(enumParam2088):
                                    var10 = enumParam2088;
                                case Perk(enumParam2089):
                                    var10 = enumParam2089;
                                case Skin(enumParam2090):
                                    var10 = enumParam2090;
                                case Head(enumParam2091):
                                    var10 = enumParam2091;
                                case Aspect(enumParam2092):
                                    var10 = enumParam2092;
                                case BossRushStatueUnlock(enumParam2093):
                                    var10 = enumParam2093;
                            }
                            byId5 = dataItem2.byId;
                            this._itemData = dataItem2.byId.get(var10);
                        }
                        inf = this._itemData;
                        holdDuration = 5.0;
                        item4 = (wInf : Data.Weapon).item;
                        props7 = item4.props;
                        dotDuration = item4.props.duration;
                        cPower3 = c.power;
                        if (cPower3 == null) {
                            var1582 = 0.0;
                        } else {
                            typeof12 = Type.typeof(cPower3);
                            switch (typeof12) {
                                case TInt, TFloat:
                                    var1582 = cast(cPower3, Float);
                                case TBool:
                                    var1582 = (cast(cPower3, Bool) == true ? 1.0 : 0.0);
                                case TClass(var1590):
                                    if (var1590 != hl.types.ArrayBase) {
                                        if (var1590 != String) {
                                            var1582 = 0.0;
                                        } else {
                                            if (cPower3 == null) {
                                                var1618 = null;
                                            } else {
                                                var1618 = Std.string(cPower3);
                                            }
                                            var1582 = cast(Std.parseInt("0x" + var1618.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var1594 = cPower3;
                                        if (var1594.length == 1) {
                                            var1599 = var1594[0];
                                        } else {
                                            var1599 = (var1594[0] + var1594[1]) * 0.5;
                                        }
                                        var1582 = var1599;
                                    }
                                default:
                                    var1582 = 0.0;
                            }
                        }
                        cProps3 = c.props;
                        d += var1582 * holdDuration / cast(c.props.tick, Float) * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        infProps = inf.props;
                        propsDps = inf.props.dps;
                        if (propsDps == null) {
                            var1637 = 0.0;
                        } else {
                            typeof13 = Type.typeof(propsDps);
                            switch (typeof13) {
                                case TInt, TFloat:
                                    var1637 = cast(propsDps, Float);
                                case TBool:
                                    var1637 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                case TClass(var1645):
                                    if (var1645 != hl.types.ArrayBase) {
                                        if (var1645 != String) {
                                            var1637 = 0.0;
                                        } else {
                                            if (propsDps == null) {
                                                var1673 = null;
                                            } else {
                                                var1673 = Std.string(propsDps);
                                            }
                                            var1637 = cast(Std.parseInt("0x" + var1673.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var1649 = propsDps;
                                        if (var1649.length == 1) {
                                            var1654 = var1649[0];
                                        } else {
                                            var1654 = (var1649[0] + var1649[1]) * 0.5;
                                        }
                                        var1637 = var1654;
                                    }
                                default:
                                    var1637 = 0.0;
                            }
                        }
                        cProps4 = c.props;
                        var1686 = var1637 * holdDuration * holdDuration / cast(c.props.limit, Float);
                        infProps2 = inf.props;
                        d += var1686 / cast(inf.props.duration, Float);
                        cCharge4 = c.charge;
                        var1693 = c.charge + holdDuration;
                        cLockCtrlAfter10 = c.lockCtrlAfter;
                        t += var1693 + c.lockCtrlAfter;
                    case "FrostCrossBow":
                        if (cast(withCrit, Bool)) {
                            cProps5 = c.props;
                            d += power * critMul * cast(c.props.count, Int);
                            cCoolDown6 = c.coolDown;
                            cLockCtrlAfter11 = c.lockCtrlAfter;
                            cProps6 = c.props;
                            propsFullCharge = cast(c.props.fullCharge, Float);
                            if (cLockCtrlAfter11 < cCoolDown6) {
                                var1710 = cCoolDown6;
                            } else {
                                var1710 = cLockCtrlAfter11;
                            }
                            t += propsFullCharge + var1710;
                        } else {
                            d += power;
                            cCoolDown7 = c.coolDown;
                            cLockCtrlAfter12 = c.lockCtrlAfter;
                            cCharge5 = c.charge;
                            if (cLockCtrlAfter12 < cCoolDown7) {
                                var1717 = cCoolDown7;
                            } else {
                                var1717 = cLockCtrlAfter12;
                            }
                            t += cCharge5 + var1717;
                        }
                    case "GodAxe":
                        if (this._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = this.kind;
                            switch (kind4) {
                                case Weapon(enumParam2094):
                                    var10 = enumParam2094;
                                case Active(enumParam2095):
                                    var10 = enumParam2095;
                                case Talisman(enumParam2096):
                                    var10 = enumParam2096;
                                case BagItem(enumParam2097):
                                    var10 = enumParam2097;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2098):
                                    var10 = enumParam2098;
                                case PreciousLoot(enumParam2099):
                                    var10 = enumParam2099;
                                case Meta(enumParam2100):
                                    var10 = enumParam2100;
                                case Perk(enumParam2101):
                                    var10 = enumParam2101;
                                case Skin(enumParam2102):
                                    var10 = enumParam2102;
                                case Head(enumParam2103):
                                    var10 = enumParam2103;
                                case Aspect(enumParam2104):
                                    var10 = enumParam2104;
                                case BossRushStatueUnlock(enumParam2105):
                                    var10 = enumParam2105;
                            }
                            byId6 = dataItem3.byId;
                            this._itemData = dataItem3.byId.get(var10);
                        }
                        inf = this._itemData;
                        infProps3 = inf.props;
                        propsPower = inf.props.power;
                        if (propsPower == null) {
                            var1745 = 0.0;
                        } else {
                            typeof14 = Type.typeof(propsPower);
                            switch (typeof14) {
                                case TInt, TFloat:
                                    var1745 = cast(propsPower, Float);
                                case TBool:
                                    var1745 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                                case TClass(var1753):
                                    if (var1753 != hl.types.ArrayBase) {
                                        if (var1753 != String) {
                                            var1745 = 0.0;
                                        } else {
                                            if (propsPower == null) {
                                                var1781 = null;
                                            } else {
                                                var1781 = Std.string(propsPower);
                                            }
                                            var1745 = cast(Std.parseInt("0x" + var1781.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var1757 = propsPower;
                                        if (var1757.length == 1) {
                                            var1762 = var1757[0];
                                        } else {
                                            var1762 = (var1757[0] + var1757[1]) * 0.5;
                                        }
                                        var1745 = var1762;
                                    }
                                default:
                                    var1745 = 0.0;
                            }
                        }
                        d += power + var1745;
                        cCoolDown8 = c.coolDown;
                        var1793 = c.charge + c.coolDown;
                        cLockCtrlAfter13 = c.lockCtrlAfter;
                        var1795 = var1793 + c.lockCtrlAfter;
                        infProps4 = inf.props;
                        t += var1795 + cast(inf.props.castTime, Float);
                    case "HandHook":
                        d += power;
                        if (cast(withCrit, Bool) && c.canCrit) {
                            if (this._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = this.kind;
                                switch (kind5) {
                                    case Weapon(enumParam2106):
                                        var10 = enumParam2106;
                                    case Active(enumParam2107):
                                        var10 = enumParam2107;
                                    case Talisman(enumParam2108):
                                        var10 = enumParam2108;
                                    case BagItem(enumParam2109):
                                        var10 = enumParam2109;
                                    case __D_Passive:
                                        var10 = null;
                                    case Consumable(enumParam2110):
                                        var10 = enumParam2110;
                                    case PreciousLoot(enumParam2111):
                                        var10 = enumParam2111;
                                    case Meta(enumParam2112):
                                        var10 = enumParam2112;
                                    case Perk(enumParam2113):
                                        var10 = enumParam2113;
                                    case Skin(enumParam2114):
                                        var10 = enumParam2114;
                                    case Head(enumParam2115):
                                        var10 = enumParam2115;
                                    case Aspect(enumParam2116):
                                        var10 = enumParam2116;
                                    case BossRushStatueUnlock(enumParam2117):
                                        var10 = enumParam2117;
                                }
                                byId7 = dataItem4.byId;
                                this._itemData = dataItem4.byId.get(var10);
                            }
                            var1825 = this._itemData;
                            propsPower22 = this._itemData.props.power2;
                            if (propsPower22 == null) {
                                var1830 = 0.0;
                            } else {
                                typeof15 = Type.typeof(propsPower22);
                                switch (typeof15) {
                                    case TInt, TFloat:
                                        var1830 = cast(propsPower22, Float);
                                    case TBool:
                                        var1830 = (cast(propsPower22, Bool) == true ? 1.0 : 0.0);
                                    case TClass(var1838):
                                        if (var1838 != hl.types.ArrayBase) {
                                            if (var1838 != String) {
                                                var1830 = 0.0;
                                            } else {
                                                if (propsPower22 == null) {
                                                    var1866 = null;
                                                } else {
                                                    var1866 = Std.string(propsPower22);
                                                }
                                                var1830 = cast(Std.parseInt("0x" + var1866.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var1842 = propsPower22;
                                            if (var1842.length == 1) {
                                                var1847 = var1842[0];
                                            } else {
                                                var1847 = (var1842[0] + var1842[1]) * 0.5;
                                            }
                                            var1830 = var1847;
                                        }
                                    default:
                                        var1830 = 0.0;
                                }
                            }
                            d += var1830 * critMul;
                        }
                        cLockCtrlAfter14 = c.lockCtrlAfter;
                        t += c.charge + c.lockCtrlAfter;
                    case "HeavyBow":
                        var1880 = d + power;
                        d = var1880;
                        if (cast(withCrit, Bool)) {
                            d = var1880 + power * critMul;
                        }
                        cLockCtrlAfter15 = c.lockCtrlAfter;
                        t += c.charge + c.lockCtrlAfter;
                    case "LaserGlaive":
                        i1 = 0;
                        if (this._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = this.kind;
                            switch (kind6) {
                                case Weapon(enumParam2118):
                                    var10 = enumParam2118;
                                case Active(enumParam2119):
                                    var10 = enumParam2119;
                                case Talisman(enumParam2120):
                                    var10 = enumParam2120;
                                case BagItem(enumParam2121):
                                    var10 = enumParam2121;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2122):
                                    var10 = enumParam2122;
                                case PreciousLoot(enumParam2123):
                                    var10 = enumParam2123;
                                case Meta(enumParam2124):
                                    var10 = enumParam2124;
                                case Perk(enumParam2125):
                                    var10 = enumParam2125;
                                case Skin(enumParam2126):
                                    var10 = enumParam2126;
                                case Head(enumParam2127):
                                    var10 = enumParam2127;
                                case Aspect(enumParam2128):
                                    var10 = enumParam2128;
                                case BossRushStatueUnlock(enumParam2129):
                                    var10 = enumParam2129;
                            }
                            byId8 = dataItem5.byId;
                            this._itemData = dataItem5.byId.get(var10);
                        }
                        var1909 = this._itemData;
                        props8 = this._itemData.props;
                        bonus2 = props8.bonus;
                        bonus3 = Std.int(cast(props8.bonus, Float));
                        while (i1 < bonus3) {
                            i1++;
                            d += power;
                        }
                        if (cast(withCrit, Bool)) {
                            cProps7 = c.props;
                            propsCount = c.props.count;
                            if (this._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = this.kind;
                                switch (kind7) {
                                    case Weapon(enumParam2130):
                                        var10 = enumParam2130;
                                    case Active(enumParam2131):
                                        var10 = enumParam2131;
                                    case Talisman(enumParam2132):
                                        var10 = enumParam2132;
                                    case BagItem(enumParam2133):
                                        var10 = enumParam2133;
                                    case __D_Passive:
                                        var10 = null;
                                    case Consumable(enumParam2134):
                                        var10 = enumParam2134;
                                    case PreciousLoot(enumParam2135):
                                        var10 = enumParam2135;
                                    case Meta(enumParam2136):
                                        var10 = enumParam2136;
                                    case Perk(enumParam2137):
                                        var10 = enumParam2137;
                                    case Skin(enumParam2138):
                                        var10 = enumParam2138;
                                    case Head(enumParam2139):
                                        var10 = enumParam2139;
                                    case Aspect(enumParam2140):
                                        var10 = enumParam2140;
                                    case BossRushStatueUnlock(enumParam2141):
                                        var10 = enumParam2141;
                                }
                                byId9 = dataItem6.byId;
                                this._itemData = dataItem6.byId.get(var10);
                            }
                            var1940 = this._itemData;
                            props9 = this._itemData.props;
                            bonus4 = props9.bonus;
                            var1946 = cast(propsCount, Int) - (Std.int(cast(props9.bonus, Float)) : Int);
                            for (i1 in 0...var1946) {
                                cProps8 = c.props;
                                d += power * Math.pow(cast(c.props.pct, Float), i1) * critMul;
                            }
                        }
                        cCoolDown9 = c.coolDown;
                        cLockCtrlAfter16 = c.lockCtrlAfter;
                        cCharge6 = c.charge;
                        if (cLockCtrlAfter16 < cCoolDown9) {
                            var1958 = cCoolDown9;
                        } else {
                            var1958 = cLockCtrlAfter16;
                        }
                        t += cCharge6 + var1958;
                    case "Lightning":
                        if (cast(withCrit, Bool)) {
                            cProps9 = c.props;
                            var1965 = power * cast(c.props.limit, Float);
                            cProps10 = c.props;
                            propsThreshold = cast(c.props.threshold, Float);
                            cProps11 = c.props;
                            d += var1965 * (propsThreshold + (1.0 - cast(c.props.threshold, Float)) * critMul);
                            cLockCtrlAfter17 = c.lockCtrlAfter;
                            var1980 = c.charge + c.lockCtrlAfter;
                            cProps12 = c.props;
                            propsTick = cast(c.props.tick, Float);
                            cProps13 = c.props;
                            t += var1980 + propsTick * (cast(c.props.limit, Float) - 2.0);
                        } else {
                            cProps14 = c.props;
                            var1995 = power * cast(c.props.limit, Float);
                            cProps15 = c.props;
                            d += var1995 * cast(c.props.threshold, Float);
                            cLockCtrlAfter18 = c.lockCtrlAfter;
                            var2003 = c.charge + c.lockCtrlAfter;
                            cProps16 = c.props;
                            propsTick2 = cast(c.props.tick, Float);
                            cProps17 = c.props;
                            var2010 = propsTick2 * cast(c.props.limit, Float);
                            cProps18 = c.props;
                            t += var2003 + var2010 * (cast(c.props.threshold, Float) - 0.1);
                        }
                    case "MagicBow":
                        if (this._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = this.kind;
                            switch (kind8) {
                                case Weapon(enumParam2142):
                                    var10 = enumParam2142;
                                case Active(enumParam2143):
                                    var10 = enumParam2143;
                                case Talisman(enumParam2144):
                                    var10 = enumParam2144;
                                case BagItem(enumParam2145):
                                    var10 = enumParam2145;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2146):
                                    var10 = enumParam2146;
                                case PreciousLoot(enumParam2147):
                                    var10 = enumParam2147;
                                case Meta(enumParam2148):
                                    var10 = enumParam2148;
                                case Perk(enumParam2149):
                                    var10 = enumParam2149;
                                case Skin(enumParam2150):
                                    var10 = enumParam2150;
                                case Head(enumParam2151):
                                    var10 = enumParam2151;
                                case Aspect(enumParam2152):
                                    var10 = enumParam2152;
                                case BossRushStatueUnlock(enumParam2153):
                                    var10 = enumParam2153;
                            }
                            byId10 = dataItem7.byId;
                            this._itemData = dataItem7.byId.get(var10);
                        }
                        inf = this._itemData;
                        infProps5 = inf.props;
                        var2044 = power * cast(inf.props.count, Int);
                        hasAffix5 = this.hasAffix("DoubleBullets");
                        d += var2044 * (hasAffix5 ? 2 : 1) * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        cLockCtrlAfter19 = c.lockCtrlAfter;
                        t += c.charge + c.lockCtrlAfter;
                    case "MultiCrossBowOffHand":
                        if (cast(withCrit, Bool) && c.canCrit) {
                            cProps19 = c.props;
                            var2066 = power * critMul * cast(c.props.count, Int);
                        } else {
                            cProps20 = c.props;
                            var2066 = power * cast(c.props.count, Int);
                        }
                        d += var2066;
                        cLockCtrlAfter20 = c.lockCtrlAfter;
                        t += c.charge + c.lockCtrlAfter;
                    case "PreciseBow":
                        d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        if (cast(withCrit, Bool)) {
                            cLockCtrlAfter21 = c.lockCtrlAfter;
                            cCoolDown10 = c.coolDown;
                            cProps21 = c.props;
                            propsFullCharge2 = cast(c.props.fullCharge, Float);
                            cProps22 = c.props;
                            var2090 = propsFullCharge2 * cast(c.props.scale, Float);
                            if (cCoolDown10 < cLockCtrlAfter21) {
                                var2091 = cLockCtrlAfter21;
                            } else {
                                var2091 = cCoolDown10;
                            }
                            t += var2090 + var2091;
                        } else {
                            cLockCtrlAfter22 = c.lockCtrlAfter;
                            cCoolDown11 = c.coolDown;
                            cCharge7 = c.charge;
                            if (cCoolDown11 < cLockCtrlAfter22) {
                                var2097 = cLockCtrlAfter22;
                            } else {
                                var2097 = cCoolDown11;
                            }
                            t += cCharge7 + var2097;
                        }
                    case "SkulBone":
                        if (cast(withCrit, Bool)) {
                            if (c.canCrit) {
                                cProps23 = c.props;
                                var2106 = critMul * cast(c.props.count, Int);
                            } else {
                                var2106 = 1.0;
                            }
                            d += power * var2106;
                            cLockCtrlAfter23 = c.lockCtrlAfter;
                            t += c.charge + c.lockCtrlAfter;
                        } else {
                            if (!c.canCrit) {
                                d += power;
                                cLockCtrlAfter24 = c.lockCtrlAfter;
                                t += c.charge + c.lockCtrlAfter;
                            }
                        }
                    case "SonicCrossbow":
                        if (this._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = this.kind;
                            switch (kind9) {
                                case Weapon(enumParam2154):
                                    var10 = enumParam2154;
                                case Active(enumParam2155):
                                    var10 = enumParam2155;
                                case Talisman(enumParam2156):
                                    var10 = enumParam2156;
                                case BagItem(enumParam2157):
                                    var10 = enumParam2157;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2158):
                                    var10 = enumParam2158;
                                case PreciousLoot(enumParam2159):
                                    var10 = enumParam2159;
                                case Meta(enumParam2160):
                                    var10 = enumParam2160;
                                case Perk(enumParam2161):
                                    var10 = enumParam2161;
                                case Skin(enumParam2162):
                                    var10 = enumParam2162;
                                case Head(enumParam2163):
                                    var10 = enumParam2163;
                                case Aspect(enumParam2164):
                                    var10 = enumParam2164;
                                case BossRushStatueUnlock(enumParam2165):
                                    var10 = enumParam2165;
                            }
                            byId11 = dataItem8.byId;
                            this._itemData = dataItem8.byId.get(var10);
                        }
                        var2140 = this._itemData;
                        ammo = this._itemData.commonProps.ammo;
                        d += power * cast(ammo, Int) * (cast(withCrit, Bool) ? critMul : 1.0);
                        cProps24 = c.props;
                        t += c.charge + cast(c.props.tick, Float) * (cast(ammo, Int) - 1);
                    case "TentacleWhip":
                        if (c != wInf.strikeChain[(cast(withCrit, Bool) ? 1 : 2)]) {
                            d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                            cLockCtrlAfter25 = c.lockCtrlAfter;
                            t += c.charge + c.lockCtrlAfter;
                        }
                    default:
                        d += power * (cast(withCrit, Bool) && c.canCrit ? critMul : 1.0);
                        wInfStrikeChain2 = wInf.strikeChain;
                        if (wInf.strikeChain.length == 1) {
                            cCoolDown2 = c.coolDown;
                            cLockCtrlAfter3 = c.lockCtrlAfter;
                            cCharge2 = c.charge;
                            if (cLockCtrlAfter3 < cCoolDown2) {
                                var1361 = cCoolDown2;
                            } else {
                                var1361 = cLockCtrlAfter3;
                            }
                            t += cCharge2 + var1361;
                        } else {
                            cLockCtrlAfter4 = c.lockCtrlAfter;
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
        var pow_: Float;
        var var23: String;
        var var18: Array<Float>;
        var var63: Null<Float>;
        var var72: Float;
        var var86: Float;
        var wInf: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Dynamic>; } = this.getWeaponData();
        var c: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = wInf.strikeChain[0];
        var cPower: Dynamic = c.power;
        if (cPower == null) {
            pow_ = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(cPower);
            switch (typeof2) {
                case TInt, TFloat:
                    pow_ = cast(cPower, Float);
                case TBool:
                    pow_ = (cast(cPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            pow_ = 0.0;
                        } else {
                            if (cPower == null) {
                                var23 = null;
                            } else {
                                var23 = Std.string(cPower);
                            }
                            pow_ = cast(Std.parseInt("0x" + var23.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = cPower;
                        if (var18.length == 1) {
                            pow_ = var18[0];
                        } else {
                            pow_ = (var18[0] + var18[1]) * 0.5;
                        }
                    }
                default:
                    pow_ = 0.0;
            }
        }
        if (c.canCrit && cast(withCrit, Bool)) {
            var var62: Float = cast 2;
            if (c.critMul != null) {
                var63 = c.critMul;
            } else {
                var63 = cast 1;
            }
            var var66: Float = var62 * cast(var63, Float);
            if (this.hasAffix("HeavyCrit")) {
                var72 = 1.0 + cast((cast Data.affix.byId.get("HeavyCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
            } else {
                var72 = 1.0;
            }
            var var73: Float = var66 * var72;
            if (this.hasAffix("SuperCrit")) {
                var86 = 1.0 + cast((cast Data.affix.byId.get("SuperCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
            } else {
                var86 = 1.0;
            }
            pow_ *= var73 * var86;
        }
        return pow_ * (1.0 + this.getDamageBonus());
    }

    public function activeHasDamage(): Bool {
        var var7: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    var7 = enumParam59;
                case Active(enumParam60):
                    var7 = enumParam60;
                case Talisman(enumParam61):
                    var7 = enumParam61;
                case BagItem(enumParam62):
                    var7 = enumParam62;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam63):
                    var7 = enumParam63;
                case PreciousLoot(enumParam64):
                    var7 = enumParam64;
                case Meta(enumParam65):
                    var7 = enumParam65;
                case Perk(enumParam66):
                    var7 = enumParam66;
                case Skin(enumParam67):
                    var7 = enumParam67;
                case Head(enumParam68):
                    var7 = enumParam68;
                case Aspect(enumParam69):
                    var7 = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    var7 = enumParam70;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var28.group != 0 && var28.group != 1 && var28.group != 2 && var28.group != 3) {
            return false;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    var7 = enumParam71;
                case Active(enumParam72):
                    var7 = enumParam72;
                case Talisman(enumParam73):
                    var7 = enumParam73;
                case BagItem(enumParam74):
                    var7 = enumParam74;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam75):
                    var7 = enumParam75;
                case PreciousLoot(enumParam76):
                    var7 = enumParam76;
                case Meta(enumParam77):
                    var7 = enumParam77;
                case Perk(enumParam78):
                    var7 = enumParam78;
                case Skin(enumParam79):
                    var7 = enumParam79;
                case Head(enumParam80):
                    var7 = enumParam80;
                case Aspect(enumParam81):
                    var7 = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    var7 = enumParam82;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        return this._itemData.props.power != null;
    }

    public function getBaseActiveDamage(): Float {
        var var7: String = "";
        var var12: en.Hero;
        var var66: en.Hero;
        var tier: Int;
        var propsPower: Dynamic;
        var var69: Float;
        var typeof2: Type.ValueType;
        var var164: String;
        var var26: Array<Float>;
        var var83: Float;
        var var31: Float;
        var var93: Float;
        var var105: Float;
        var var118: Float;
        var var121: Float;
        var var137: Float;
        var var145: Float;
        var scale: Float;
        var commonPropsScaledValueCap: Null<Float>;
        var var178: Float;
        var typeof3: Type.ValueType;
        var var289: String;
        var var190: Array<Float>;
        var var203: Float;
        var var211: Float;
        var var216: Float;
        var var228: Float;
        var var243: Float;
        var var246: Float;
        var var262: Float;
        var var270: Float;
        var var299: Float;
        var var304: en.Hero;
        var bonusLife2: Int;
        var var310: en.Hero;
        var var314: Null<Int>;
        var var318: Float;
        var r: Int;
        var damageBonus: Float;
        var var330: Float;
        var var361: String;
        var var338: Array<Float>;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam377):
                    var7 = enumParam377;
                case Active(enumParam378):
                    var7 = enumParam378;
                case Talisman(enumParam379):
                    var7 = enumParam379;
                case BagItem(enumParam380):
                    var7 = enumParam380;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam381):
                    var7 = enumParam381;
                case PreciousLoot(enumParam382):
                    var7 = enumParam382;
                case Meta(enumParam383):
                    var7 = enumParam383;
                case Perk(enumParam384):
                    var7 = enumParam384;
                case Skin(enumParam385):
                    var7 = enumParam385;
                case Head(enumParam386):
                    var7 = enumParam386;
                case Aspect(enumParam387):
                    var7 = enumParam387;
                case BossRushStatueUnlock(enumParam388):
                    var7 = enumParam388;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (inf.props.power == null) {
            return 0.0;
        }
        if (inf.id == "DiverseDeckJuggernaut") {
            if (pr.Game.ME != null) {
                var12 = pr.Game.ME.hero;
            } else {
                var12 = null;
            }
            if (var12 != null) {
                if (pr.Game.ME != null) {
                    var66 = pr.Game.ME.hero;
                } else {
                    var66 = null;
                }
                tier = var66.getRelevantTierFor(this);
                propsPower = inf.props.power;
                if (propsPower == null) {
                    var69 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var69 = cast(propsPower, Float);
                        case TBool:
                            var69 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    var69 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var164 = null;
                                    } else {
                                        var164 = Std.string(propsPower);
                                    }
                                    var69 = cast(Std.parseInt("0x" + var164.substr(1, 999)), Int);
                                }
                            } else {
                                var26 = propsPower;
                                if (var26.length == 1) {
                                    if (Cdb.NO_RANDOM) {
                                        var69 = var26[0];
                                    } else {
                                        var83 = var26[0];
                                        if (null == null) {
                                            var31 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var93 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var93;
                                            var31 = 0.9 + ((Std.int(var93) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var105 = var83 * var31;
                                        if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                            var118 = Std.int((var105 > 0.0 ? var105 + 0.5 : (var105 < 0.0 ? var105 - 0.5 : 0.0)));
                                        } else {
                                            var118 = var105;
                                        }
                                        var69 = var118;
                                    }
                                } else {
                                    if (null == null) {
                                        var121 = var26[0];
                                        var69 = var121 + Math.random() * (var26[1] - var121);
                                    } else {
                                        var137 = var26[0];
                                        var145 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var145;
                                        var69 = var137 + ((Std.int(var145) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var137);
                                    }
                                }
                            }
                        default:
                            var69 = 0.0;
                    }
                }
                scale = 1.0 + var69 * (tier - 1);
                commonPropsScaledValueCap = inf.commonProps.scaledValueCap;
                if (commonPropsScaledValueCap == null) {
                    var178 = 0.0;
                } else {
                    typeof3 = Type.typeof(commonPropsScaledValueCap);
                    switch (typeof3) {
                        case TInt, TFloat:
                            var178 = cast(commonPropsScaledValueCap, Float);
                        case TBool:
                            var178 = (cast(commonPropsScaledValueCap, Bool) == true ? 1.0 : 0.0);
                        case TClass(var186):
                            if (var186 != hl.types.ArrayBase) {
                                if (var186 != String) {
                                    var178 = 0.0;
                                } else {
                                    if (commonPropsScaledValueCap == null) {
                                        var289 = null;
                                    } else {
                                        var289 = Std.string(commonPropsScaledValueCap);
                                    }
                                    var178 = cast(Std.parseInt("0x" + var289.substr(1, 999)), Int);
                                }
                            } else {
                                var190 = cast cast commonPropsScaledValueCap;
                                if (var190.length == 1) {
                                    if (Cdb.NO_RANDOM) {
                                        var178 = var190[0];
                                    } else {
                                        var203 = var190[0];
                                        if (null == null) {
                                            var211 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var216 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var216;
                                            var211 = 0.9 + ((Std.int(var216) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var228 = var203 * var211;
                                        if (Type.typeof(var190[0]) == Type.ValueType.TInt) {
                                            var243 = Std.int((var228 > 0.0 ? var228 + 0.5 : (var228 < 0.0 ? var228 - 0.5 : 0.0)));
                                        } else {
                                            var243 = var228;
                                        }
                                        var178 = var243;
                                    }
                                } else {
                                    if (null == null) {
                                        var246 = var190[0];
                                        var178 = var246 + Math.random() * (var190[1] - var246);
                                    } else {
                                        var262 = var190[0];
                                        var270 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var270;
                                        var178 = var262 + ((Std.int(var270) & 1073741823) : Int) % 10007 / 10007.0 * (var190[1] - var262);
                                    }
                                }
                            }
                        default:
                            var178 = 0.0;
                    }
                }
                if (scale < 0.0) {
                    var299 = 0.0;
                } else {
                    if (var178 < scale) {
                        var299 = var178;
                    } else {
                        var299 = scale;
                    }
                }
                scale = var299;
                if (pr.Game.ME != null) {
                    var304 = pr.Game.ME.hero;
                } else {
                    var304 = null;
                }
                bonusLife2 = var304.bonusLife;
                if (pr.Game.ME != null) {
                    var310 = pr.Game.ME.hero;
                } else {
                    var310 = null;
                }
                if (var310.inventory.hasItem(inf.id)) {
                    var314 = 0;
                } else {
                    var314 = inf.props.life;
                }
                var318 = bonusLife2 + cast(var314, Int);
                r = Std.int(var318 * scale);
                damageBonus = this.getDamageBonus();
                return Std.int(r * (1.0 + damageBonus));
            }
        }
        var propsPower2: Dynamic = inf.props.power;
        if (propsPower2 == null) {
            var330 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof4) {
                case TInt, TFloat:
                    var330 = cast(propsPower2, Float);
                case TBool:
                    var330 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var335):
                    if (var335 != hl.types.ArrayBase) {
                        if (var335 != String) {
                            var330 = 0.0;
                        } else {
                            if (propsPower2 == null) {
                                var361 = null;
                            } else {
                                var361 = Std.string(propsPower2);
                            }
                            var330 = cast(Std.parseInt("0x" + var361.substr(1, 999)), Int);
                        }
                    } else {
                        var338 = propsPower2;
                        if (var338.length == 1) {
                            var330 = var338[0];
                        } else {
                            var330 = (var338[0] + var338[1]) * 0.5;
                        }
                    }
                default:
                    var330 = 0.0;
            }
        }
        return var330 * (1.0 + this.getDamageBonus());
    }

    public function activeHasDPS(): Bool {
        var var7: String = "";
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    var7 = enumParam59;
                case Active(enumParam60):
                    var7 = enumParam60;
                case Talisman(enumParam61):
                    var7 = enumParam61;
                case BagItem(enumParam62):
                    var7 = enumParam62;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam63):
                    var7 = enumParam63;
                case PreciousLoot(enumParam64):
                    var7 = enumParam64;
                case Meta(enumParam65):
                    var7 = enumParam65;
                case Perk(enumParam66):
                    var7 = enumParam66;
                case Skin(enumParam67):
                    var7 = enumParam67;
                case Head(enumParam68):
                    var7 = enumParam68;
                case Aspect(enumParam69):
                    var7 = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    var7 = enumParam70;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var28.group != 0 && var28.group != 1 && var28.group != 2 && var28.group != 3) {
            return false;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam71):
                    var7 = enumParam71;
                case Active(enumParam72):
                    var7 = enumParam72;
                case Talisman(enumParam73):
                    var7 = enumParam73;
                case BagItem(enumParam74):
                    var7 = enumParam74;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam75):
                    var7 = enumParam75;
                case PreciousLoot(enumParam76):
                    var7 = enumParam76;
                case Meta(enumParam77):
                    var7 = enumParam77;
                case Perk(enumParam78):
                    var7 = enumParam78;
                case Skin(enumParam79):
                    var7 = enumParam79;
                case Head(enumParam80):
                    var7 = enumParam80;
                case Aspect(enumParam81):
                    var7 = enumParam81;
                case BossRushStatueUnlock(enumParam82):
                    var7 = enumParam82;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        return this._itemData.props.dps != null;
    }

    public function getBaseActiveDPS(): Float {
        var var7: String = "";
        var var13: Float;
        var var85: String;
        var var20: Array<Float>;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam95):
                    var7 = enumParam95;
                case Active(enumParam96):
                    var7 = enumParam96;
                case Talisman(enumParam97):
                    var7 = enumParam97;
                case BagItem(enumParam98):
                    var7 = enumParam98;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam99):
                    var7 = enumParam99;
                case PreciousLoot(enumParam100):
                    var7 = enumParam100;
                case Meta(enumParam101):
                    var7 = enumParam101;
                case Perk(enumParam102):
                    var7 = enumParam102;
                case Skin(enumParam103):
                    var7 = enumParam103;
                case Head(enumParam104):
                    var7 = enumParam104;
                case Aspect(enumParam105):
                    var7 = enumParam105;
                case BossRushStatueUnlock(enumParam106):
                    var7 = enumParam106;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        if (this._itemData.props.dps == null) {
            return 0.0;
        }
        if (this._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = this.kind;
            switch (kind3) {
                case Weapon(enumParam107):
                    var7 = enumParam107;
                case Active(enumParam108):
                    var7 = enumParam108;
                case Talisman(enumParam109):
                    var7 = enumParam109;
                case BagItem(enumParam110):
                    var7 = enumParam110;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam111):
                    var7 = enumParam111;
                case PreciousLoot(enumParam112):
                    var7 = enumParam112;
                case Meta(enumParam113):
                    var7 = enumParam113;
                case Perk(enumParam114):
                    var7 = enumParam114;
                case Skin(enumParam115):
                    var7 = enumParam115;
                case Head(enumParam116):
                    var7 = enumParam116;
                case Aspect(enumParam117):
                    var7 = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    var7 = enumParam118;
            }
            this._itemData = dataItem2.byId.get(var7);
        }
        var propsDps: Dynamic = this._itemData.props.dps;
        if (propsDps == null) {
            var13 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var13 = cast(propsDps, Float);
                case TBool:
                    var13 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            var13 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var85 = null;
                            } else {
                                var85 = Std.string(propsDps);
                            }
                            var13 = cast(Std.parseInt("0x" + var85.substr(1, 999)), Int);
                        }
                    } else {
                        var20 = propsDps;
                        if (var20.length == 1) {
                            var13 = var20[0];
                        } else {
                            var13 = (var20[0] + var20[1]) * 0.5;
                        }
                    }
                default:
                    var13 = 0.0;
            }
        }
        return var13 * (1.0 + this.getDamageBonus());
    }

    public function getPetBaseActiveDPS(): Float {
        var var7: String = "";
        var total: Float;
        var atkTime: Float;
        var catSkill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }>;
        var skillPower: Dynamic;
        var var21: Float;
        var typeof2: Type.ValueType;
        var var97: String;
        var var29: Array<Float>;
        var var79: Float;
        var skillCoolDown: Float;
        var skillLockAiAfter: Float;
        var skillCharge: Float;
        var var34: Float;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam112):
                    var7 = enumParam112;
                case Active(enumParam113):
                    var7 = enumParam113;
                case Talisman(enumParam114):
                    var7 = enumParam114;
                case BagItem(enumParam115):
                    var7 = enumParam115;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam116):
                    var7 = enumParam116;
                case PreciousLoot(enumParam117):
                    var7 = enumParam117;
                case Meta(enumParam118):
                    var7 = enumParam118;
                case Perk(enumParam119):
                    var7 = enumParam119;
                case Skin(enumParam120):
                    var7 = enumParam120;
                case Head(enumParam121):
                    var7 = enumParam121;
                case Aspect(enumParam122):
                    var7 = enumParam122;
                case BossRushStatueUnlock(enumParam123):
                    var7 = enumParam123;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        var infId: String = inf.id;
        switch (infId) {
            case "CatAttack", "SpawnCat":
                var cat: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("S_Cat");
                total = 0.0;
                atkTime = 0.0;
                catSkill = cast cat.skill;
            default:
                return 0.0;
        }
        for (skill in catSkill) {
            if (skill.id != "teleportJump") {
                skillPower = skill.power;
                if (skillPower == null) {
                    var21 = 0.0;
                } else {
                    typeof2 = Type.typeof(skillPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var21 = cast(skillPower, Float);
                        case TBool:
                            var21 = (cast(skillPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var26):
                            if (var26 != hl.types.ArrayBase) {
                                if (var26 != String) {
                                    var21 = 0.0;
                                } else {
                                    if (skillPower == null) {
                                        var97 = null;
                                    } else {
                                        var97 = Std.string(skillPower);
                                    }
                                    var21 = cast(Std.parseInt("0x" + var97.substr(1, 999)), Int);
                                }
                            } else {
                                var29 = skillPower;
                                if (var29.length == 1) {
                                    var79 = var29[0];
                                } else {
                                    var79 = (var29[0] + var29[1]) * 0.5;
                                }
                                var21 = var79;
                            }
                        default:
                            var21 = 0.0;
                    }
                }
                total += var21 * 2.0;
                skillCoolDown = skill.coolDown;
                skillLockAiAfter = skill.lockAiAfter;
                skillCharge = skill.charge;
                if (skillLockAiAfter < skillCoolDown) {
                    var34 = skillCoolDown;
                } else {
                    var34 = skillLockAiAfter;
                }
                atkTime += skillCharge + var34;
            }
        }
        if (total > 0.0 && atkTime > 0.0) {
            return total / atkTime * (1.0 + this.getDamageBonus());
        }
        return 0.0;
    }

    public function canHaveSynergy(): Bool {
        var var7: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var12: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var13: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var14: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam137):
                    var7 = enumParam137;
                case Active(enumParam138):
                    var7 = enumParam138;
                case Talisman(enumParam139):
                    var7 = enumParam139;
                case BagItem(enumParam140):
                    var7 = enumParam140;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam141):
                    var7 = enumParam141;
                case PreciousLoot(enumParam142):
                    var7 = enumParam142;
                case Meta(enumParam143):
                    var7 = enumParam143;
                case Perk(enumParam144):
                    var7 = enumParam144;
                case Skin(enumParam145):
                    var7 = enumParam145;
                case Head(enumParam146):
                    var7 = enumParam146;
                case Aspect(enumParam147):
                    var7 = enumParam147;
                case BossRushStatueUnlock(enumParam148):
                    var7 = enumParam148;
            }
            this._itemData = dataItem.byId.get(var7);
        }
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (var28.group != 4 && var28.group != 5 && var28.group != 6) {
            if (this._itemData == null) {
                dataItem2 = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam149):
                        var7 = enumParam149;
                    case Active(enumParam150):
                        var7 = enumParam150;
                    case Talisman(enumParam151):
                        var7 = enumParam151;
                    case BagItem(enumParam152):
                        var7 = enumParam152;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam153):
                        var7 = enumParam153;
                    case PreciousLoot(enumParam154):
                        var7 = enumParam154;
                    case Meta(enumParam155):
                        var7 = enumParam155;
                    case Perk(enumParam156):
                        var7 = enumParam156;
                    case Skin(enumParam157):
                        var7 = enumParam157;
                    case Head(enumParam158):
                        var7 = enumParam158;
                    case Aspect(enumParam159):
                        var7 = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        var7 = enumParam160;
                }
                this._itemData = dataItem2.byId.get(var7);
            }
            var var54: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
            var12 = var54.group == 0 || var54.group == 1 || var54.group == 2 || var54.group == 3;
        } else {
            var12 = true;
        }
        if (!var12) {
            if (this._itemData == null) {
                dataItem3 = Data.item;
                kind4 = this.kind;
                switch (kind4) {
                    case Weapon(enumParam161):
                        var7 = enumParam161;
                    case Active(enumParam162):
                        var7 = enumParam162;
                    case Talisman(enumParam163):
                        var7 = enumParam163;
                    case BagItem(enumParam164):
                        var7 = enumParam164;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam165):
                        var7 = enumParam165;
                    case PreciousLoot(enumParam166):
                        var7 = enumParam166;
                    case Meta(enumParam167):
                        var7 = enumParam167;
                    case Perk(enumParam168):
                        var7 = enumParam168;
                    case Skin(enumParam169):
                        var7 = enumParam169;
                    case Head(enumParam170):
                        var7 = enumParam170;
                    case Aspect(enumParam171):
                        var7 = enumParam171;
                    case BossRushStatueUnlock(enumParam172):
                        var7 = enumParam172;
                }
                this._itemData = dataItem3.byId.get(var7);
            }
            var13 = this._itemData.group == 7;
        } else {
            var13 = true;
        }
        if (!var13) {
            if (this._itemData == null) {
                dataItem4 = Data.item;
                kind5 = this.kind;
                switch (kind5) {
                    case Weapon(enumParam173):
                        var7 = enumParam173;
                    case Active(enumParam174):
                        var7 = enumParam174;
                    case Talisman(enumParam175):
                        var7 = enumParam175;
                    case BagItem(enumParam176):
                        var7 = enumParam176;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam177):
                        var7 = enumParam177;
                    case PreciousLoot(enumParam178):
                        var7 = enumParam178;
                    case Meta(enumParam179):
                        var7 = enumParam179;
                    case Perk(enumParam180):
                        var7 = enumParam180;
                    case Skin(enumParam181):
                        var7 = enumParam181;
                    case Head(enumParam182):
                        var7 = enumParam182;
                    case Aspect(enumParam183):
                        var7 = enumParam183;
                    case BossRushStatueUnlock(enumParam184):
                        var7 = enumParam184;
                }
                this._itemData = dataItem4.byId.get(var7);
            }
            var14 = this._itemData.group == 12;
        } else {
            var14 = true;
        }
        if (!var14) {
            if (this._itemData == null) {
                dataItem5 = Data.item;
                kind6 = this.kind;
                switch (kind6) {
                    case Weapon(enumParam185):
                        var7 = enumParam185;
                    case Active(enumParam186):
                        var7 = enumParam186;
                    case Talisman(enumParam187):
                        var7 = enumParam187;
                    case BagItem(enumParam188):
                        var7 = enumParam188;
                    case __D_Passive:
                        var7 = null;
                    case Consumable(enumParam189):
                        var7 = enumParam189;
                    case PreciousLoot(enumParam190):
                        var7 = enumParam190;
                    case Meta(enumParam191):
                        var7 = enumParam191;
                    case Perk(enumParam192):
                        var7 = enumParam192;
                    case Skin(enumParam193):
                        var7 = enumParam193;
                    case Head(enumParam194):
                        var7 = enumParam194;
                    case Aspect(enumParam195):
                        var7 = enumParam195;
                    case BossRushStatueUnlock(enumParam196):
                        var7 = enumParam196;
                }
                this._itemData = dataItem5.byId.get(var7);
            }
        } else {
            return true;
        }
        return this._itemData.group == 15;
    }

    public function countSynergy(synergy: String, trigger: Bool): Int {
        var var10: String = "";
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var c: Int = 0;
        if (this._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam58):
                    var10 = enumParam58;
                case Active(enumParam59):
                    var10 = enumParam59;
                case Talisman(enumParam60):
                    var10 = enumParam60;
                case BagItem(enumParam61):
                    var10 = enumParam61;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam62):
                    var10 = enumParam62;
                case PreciousLoot(enumParam63):
                    var10 = enumParam63;
                case Meta(enumParam64):
                    var10 = enumParam64;
                case Perk(enumParam65):
                    var10 = enumParam65;
                case Skin(enumParam66):
                    var10 = enumParam66;
                case Head(enumParam67):
                    var10 = enumParam67;
                case Aspect(enumParam68):
                    var10 = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    var10 = enumParam69;
            }
            this._itemData = dataItem.byId.get(var10);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = this._itemData;
        if (inf == null) {
            return c;
        }
        var sTag: { var tag: String; var trigger: Bool; } = null;
        for (sTag_it in inf.synergy) {
            sTag = sTag_it;
            if (sTag.tag == synergy && sTag.trigger == trigger) {
                c++;
            }
        }
        for (k in this.affixes) {
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            get2 = dataAffix.byId.get(k);
            for (sTag in get2.synergy) {
                if (sTag.tag == synergy && sTag.trigger == trigger) {
                    c++;
                }
            }
        }
        return c;
    }

    public function getCLID(): Int {
        return tool.InventItem.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ofString2: haxe.io.Bytes;
        var var132: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        var out17: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out18: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out19: haxe.io.BytesBuffer;
        var out20: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ofString3: haxe.io.Bytes;
        var var228: Int;
        var out21: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out22: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out23: haxe.io.BytesBuffer;
        var out32: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out33: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out34: haxe.io.BytesBuffer;
        hxbit.enumSer.Macros.Tool_InventItemKind.doSerialize(__ctx, this.kind);
        __ctx.addKnownRef(this.get_pairedItem());
        var posID2: Int = this.posID;
        if (posID2 >= 0 && posID2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = posID2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), posID2);
            @:privateAccess out4.pos += 4;
        }
        var var45: Int = this._itemLevel;
        if (var45 >= 0 && var45 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = var45;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), var45);
            @:privateAccess out7.pos += 4;
        }
        var affixes2: Array<String> = cast this.affixes;
        if (affixes2 == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var var87: Int = affixes2.length + 1;
            if (var87 >= 0 && var87 < 128) {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b7 = (@:privateAccess out9.b);
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var87;
            } else {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var87);
                @:privateAccess out11.pos += 4;
            }
            for (var13 in affixes2) {
                if (var13 == null) {
                    out12 = __ctx.out;
                    if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                        (@:privateAccess out12.__expand(0));
                    }
                    b9 = (@:privateAccess out12.b);
                    pos9 = (@:privateAccess out12.pos);
                    @:privateAccess out12.pos = pos9 + 1;
                    b9[pos9] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var13, null);
                    var132 = ofString2.length + 1;
                    if (var132 >= 0 && var132 < 128) {
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        b10 = (@:privateAccess out13.b);
                        pos10 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos10 + 1;
                        b10[pos10] = var132;
                    } else {
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b11 = (@:privateAccess out14.b);
                        pos11 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos11 + 1;
                        b11[pos11] = 128;
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                            (@:privateAccess out15.__expand(0));
                        }
                        (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), var132);
                        @:privateAccess out15.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
        }
        var inactiveAffixes2: Array<String> = cast this.inactiveAffixes;
        if (inactiveAffixes2 == null) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = 0;
        } else {
            var var178: Int = inactiveAffixes2.length + 1;
            if (var178 >= 0 && var178 < 128) {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b13 = (@:privateAccess out17.b);
                pos13 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos13 + 1;
                b13[pos13] = var178;
            } else {
                out18 = __ctx.out;
                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                b14 = (@:privateAccess out18.b);
                pos14 = (@:privateAccess out18.pos);
                @:privateAccess out18.pos = pos14 + 1;
                b14[pos14] = 128;
                out19 = __ctx.out;
                if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                    (@:privateAccess out19.__expand(0));
                }
                (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), var178);
                @:privateAccess out19.pos += 4;
            }
            for (var212 in inactiveAffixes2) {
                if (var212 == null) {
                    out20 = __ctx.out;
                    if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                        (@:privateAccess out20.__expand(0));
                    }
                    b15 = (@:privateAccess out20.b);
                    pos15 = (@:privateAccess out20.pos);
                    @:privateAccess out20.pos = pos15 + 1;
                    b15[pos15] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(var212, null);
                    var228 = ofString3.length + 1;
                    if (var228 >= 0 && var228 < 128) {
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                            (@:privateAccess out21.__expand(0));
                        }
                        b16 = (@:privateAccess out21.b);
                        pos16 = (@:privateAccess out21.pos);
                        @:privateAccess out21.pos = pos16 + 1;
                        b16[pos16] = var228;
                    } else {
                        out22 = __ctx.out;
                        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                            (@:privateAccess out22.__expand(0));
                        }
                        b17 = (@:privateAccess out22.b);
                        pos17 = (@:privateAccess out22.pos);
                        @:privateAccess out22.pos = pos17 + 1;
                        b17[pos17] = 128;
                        out23 = __ctx.out;
                        if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                            (@:privateAccess out23.__expand(0));
                        }
                        (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var228);
                        @:privateAccess out23.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
        }
        var ammo2: Int = this.ammo;
        if (ammo2 >= 0 && ammo2 < 128) {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out24.b);
            var pos18: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos18 + 1;
            b18[pos18] = ammo2;
        } else {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out25.b);
            var pos19: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos19 + 1;
            b19[pos19] = 128;
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                (@:privateAccess out26.__expand(0));
            }
            (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), ammo2);
            @:privateAccess out26.pos += 4;
        }
        var permanentId2: Int = this.permanentId;
        if (permanentId2 >= 0 && permanentId2 < 128) {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out27.b);
            var pos20: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos20 + 1;
            b20[pos20] = permanentId2;
        } else {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out28.b);
            var pos21: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos21 + 1;
            b21[pos21] = 128;
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                (@:privateAccess out29.__expand(0));
            }
            (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), permanentId2);
            @:privateAccess out29.pos += 4;
        }
        __ctx.addKnownRef(this.altItem);
        if (this.overridedMoneyValue == null) {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out30.b);
            var pos22: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos22 + 1;
            b22[pos22] = 0;
        } else {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out31.b);
            var pos23: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos23 + 1;
            b23[pos23] = 1;
            var overridedMoneyValue2: Int = cast(this.overridedMoneyValue, Int);
            if (overridedMoneyValue2 >= 0 && overridedMoneyValue2 < 128) {
                out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                b24 = (@:privateAccess out32.b);
                pos24 = (@:privateAccess out32.pos);
                @:privateAccess out32.pos = pos24 + 1;
                b24[pos24] = overridedMoneyValue2;
            } else {
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                b25 = (@:privateAccess out33.b);
                pos25 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos25 + 1;
                b25[pos25] = 128;
                out34 = __ctx.out;
                if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                    (@:privateAccess out34.__expand(0));
                }
                (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), overridedMoneyValue2);
                @:privateAccess out34.pos += 4;
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("kind");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("tool.InventItemKind"));
        schema.fieldsNames.push("pairedItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("posID");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("_itemLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("affixes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("inactiveAffixes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("ammo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("permanentId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("altItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("overridedMoneyValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.InventItem.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var15: Array<String>;
        var input5: haxe.io.Bytes;
        var inPos2: Int;
        var var20: Int;
        var var79: Int;
        var e0: String = "";
        var var108: Array<String>;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var118: Int;
        var var120: Int;
        var var32: Bool;
        var var242: String;
        var var241: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var243: String;
        var var37: Bool;
        var var189: Int;
        var var190: Int;
        var __e: tool.InventItemKind = hxbit.enumSer.Macros.Tool_InventItemKind.doUnserialize(__ctx);
        this.kind = __e;
        this.pairedItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var10: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var43: Int = input2.get(inPos3);
        if (var43 == 128) {
            var43 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.posID = var43;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var52: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var54: Int = input3.get(inPos4);
        if (var54 == 128) {
            var54 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this._itemLevel = var54;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var63: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var65: Int = input4.get(inPos5);
        if (var65 == 128) {
            var65 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var65 == 0) {
            var15 = null;
        } else {
            var15 = ([] : Array<String>);
            var var76: Int = var65 - 1;
            for (var18 in 0...var76) {
                input5 = __ctx.input;
                inPos2 = __ctx.inPos;
                var20 = inPos2;
                __ctx.inPos = inPos2 + 1;
                var79 = input5.get(inPos2);
                if (var79 == 128) {
                    var79 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var79 == 0) {
                    e0 = null;
                } else {
                    e0 = __ctx.input.getString(__ctx.inPos, var79 - 1, null);
                    __ctx.inPos += var79 - 1;
                }
                var15[var18] = e0;
            }
        }
        this.affixes = var15;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var96: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var98: Int = input6.get(inPos6);
        if (var98 == 128) {
            var98 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var98 == 0) {
            var108 = null;
        } else {
            var108 = ([] : Array<String>);
            var var114: Int = var98 - 1;
            for (var115 in 0...var114) {
                input7 = __ctx.input;
                inPos7 = __ctx.inPos;
                var118 = inPos7;
                __ctx.inPos = inPos7 + 1;
                var120 = input7.get(inPos7);
                if (var120 == 128) {
                    var120 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var120 == 0) {
                    e0 = null;
                } else {
                    e0 = __ctx.input.getString(__ctx.inPos, var120 - 1, null);
                    __ctx.inPos += var120 - 1;
                }
                var108[var115] = e0;
            }
        }
        this.inactiveAffixes = var108;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var140: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var142: Int = input8.get(inPos8);
        if (var142 == 128) {
            var142 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var32 = false;
            var242 = e0;
        } else {
            var kind2: tool.InventItemKind = this.kind;
            switch (kind2) {
                case Weapon(enumParam234):
                    var241 = enumParam234;
                case Active(enumParam235):
                    var241 = enumParam235;
                case Talisman(enumParam236):
                    var241 = enumParam236;
                case BagItem(enumParam237):
                    var241 = enumParam237;
                case __D_Passive:
                    var241 = null;
                case Consumable(enumParam238):
                    var241 = enumParam238;
                case PreciousLoot(enumParam239):
                    var241 = enumParam239;
                case Meta(enumParam240):
                    var241 = enumParam240;
                case Perk(enumParam241):
                    var241 = enumParam241;
                case Skin(enumParam242):
                    var241 = enumParam242;
                case Head(enumParam243):
                    var241 = enumParam243;
                case Aspect(enumParam244):
                    var241 = enumParam244;
                case BossRushStatueUnlock(enumParam245):
                    var241 = enumParam245;
                default:
                    var241 = e0;
            }
            var32 = var241 != null;
            var242 = var241;
        }
        if (var32) {
            if (this._itemData == null) {
                dataItem = Data.item;
                kind3 = this.kind;
                switch (kind3) {
                    case Weapon(enumParam246):
                        var243 = enumParam246;
                    case Active(enumParam247):
                        var243 = enumParam247;
                    case Talisman(enumParam248):
                        var243 = enumParam248;
                    case BagItem(enumParam249):
                        var243 = enumParam249;
                    case __D_Passive:
                        var243 = null;
                    case Consumable(enumParam250):
                        var243 = enumParam250;
                    case PreciousLoot(enumParam251):
                        var243 = enumParam251;
                    case Meta(enumParam252):
                        var243 = enumParam252;
                    case Perk(enumParam253):
                        var243 = enumParam253;
                    case Skin(enumParam254):
                        var243 = enumParam254;
                    case Head(enumParam255):
                        var243 = enumParam255;
                    case Aspect(enumParam256):
                        var243 = enumParam256;
                    case BossRushStatueUnlock(enumParam257):
                        var243 = enumParam257;
                    default:
                        var243 = var242;
                }
                this._itemData = dataItem.byId.get(var243);
            }
            var37 = this._itemData.commonProps.ammo != null;
        } else {
            var37 = false;
        }
        if (var37) {
            var maxAmmo: Int = this.getMaxAmmo();
            if (var142 < 0) {
                var189 = 0;
            } else {
                if (maxAmmo < var142) {
                    var189 = maxAmmo;
                } else {
                    var189 = var142;
                }
            }
            var190 = var189;
        } else {
            var190 = var142;
        }
        this.ammo = var190;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var193: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var195: Int = input9.get(inPos9);
        if (var195 == 128) {
            var195 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.permanentId = var195;
        this.altItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var210: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var get2: Int = input10.get(inPos10);
        if (get2 == 0) {
            this.overridedMoneyValue = null;
        } else {
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            var var217: Int = inPos11;
            __ctx.inPos = inPos11 + 1;
            var var219: Int = input11.get(inPos11);
            if (var219 == 128) {
                var219 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.overridedMoneyValue = var219;
        }
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

}
