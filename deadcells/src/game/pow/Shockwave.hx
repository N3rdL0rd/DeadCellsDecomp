// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
class Shockwave extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(Shockwave);

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var12: String;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam138):
                        var12 = enumParam138;
                    case Active(enumParam139):
                        var12 = enumParam139;
                    case Talisman(enumParam140):
                        var12 = enumParam140;
                    case BagItem(enumParam141):
                        var12 = enumParam141;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam142):
                        var12 = enumParam142;
                    case PreciousLoot(enumParam143):
                        var12 = enumParam143;
                    case Meta(enumParam144):
                        var12 = enumParam144;
                    case Perk(enumParam145):
                        var12 = enumParam145;
                    case Skin(enumParam146):
                        var12 = enumParam146;
                    case Head(enumParam147):
                        var12 = enumParam147;
                    case Aspect(enumParam148):
                        var12 = enumParam148;
                    case BossRushStatueUnlock(enumParam149):
                        var12 = enumParam149;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        if (cast(var6.props.effectCharge, Float) > 0.0) {
            var play2: AnimManager = owner.spr.get_anim().play("headPopStart", null, null);
            var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var23 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam150):
                            var12 = enumParam150;
                        case Active(enumParam151):
                            var12 = enumParam151;
                        case Talisman(enumParam152):
                            var12 = enumParam152;
                        case BagItem(enumParam153):
                            var12 = enumParam153;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam154):
                            var12 = enumParam154;
                        case PreciousLoot(enumParam155):
                            var12 = enumParam155;
                        case Meta(enumParam156):
                            var12 = enumParam156;
                        case Perk(enumParam157):
                            var12 = enumParam157;
                        case Skin(enumParam158):
                            var12 = enumParam158;
                        case Head(enumParam159):
                            var12 = enumParam159;
                        case Aspect(enumParam160):
                            var12 = enumParam160;
                        case BossRushStatueUnlock(enumParam161):
                            var12 = enumParam161;
                    }
                    item4._itemData = dataItem2.byId.get(var12);
                }
                var23 = item4._itemData;
            }
            if (!play2.destroyed && play2.stack.length > 0) {
                var var28: AnimInstance;
                var28 = play2.stack[play2.stack.length - 1];
                var propsSpeed: Null<Float>;
                propsSpeed = var23.props.speed;
                var28.speed = cast(propsSpeed, Float);
            }
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var84: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var84 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam162):
                        var12 = enumParam162;
                    case Active(enumParam163):
                        var12 = enumParam163;
                    case Talisman(enumParam164):
                        var12 = enumParam164;
                    case BagItem(enumParam165):
                        var12 = enumParam165;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam166):
                        var12 = enumParam166;
                    case PreciousLoot(enumParam167):
                        var12 = enumParam167;
                    case Meta(enumParam168):
                        var12 = enumParam168;
                    case Perk(enumParam169):
                        var12 = enumParam169;
                    case Skin(enumParam170):
                        var12 = enumParam170;
                    case Head(enumParam171):
                        var12 = enumParam171;
                    case Aspect(enumParam172):
                        var12 = enumParam172;
                    case BossRushStatueUnlock(enumParam173):
                        var12 = enumParam173;
                }
                item5._itemData = dataItem3.byId.get(var12);
            }
            var84 = item5._itemData;
        }
        owner2.lockControlsS(cast(var84.props.lock, Float));
        (cast this.owner : en.Hero).airControl();
        var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var32 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam174):
                        var12 = enumParam174;
                    case Active(enumParam175):
                        var12 = enumParam175;
                    case Talisman(enumParam176):
                        var12 = enumParam176;
                    case BagItem(enumParam177):
                        var12 = enumParam177;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam178):
                        var12 = enumParam178;
                    case PreciousLoot(enumParam179):
                        var12 = enumParam179;
                    case Meta(enumParam180):
                        var12 = enumParam180;
                    case Perk(enumParam181):
                        var12 = enumParam181;
                    case Skin(enumParam182):
                        var12 = enumParam182;
                    case Head(enumParam183):
                        var12 = enumParam183;
                    case Aspect(enumParam184):
                        var12 = enumParam184;
                    case BossRushStatueUnlock(enumParam185):
                        var12 = enumParam185;
                }
                item6._itemData = dataItem4.byId.get(var12);
            }
            var32 = item6._itemData;
        }
        super.setDurationS(cast(var32.props.effectCharge, Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        Boot.ME.slowMo(0.25, 0.8, null, null);
        this.owner._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        var fx3: Fx = this.owner._level.fx;
        var owner7: Entity = this.owner;
        var var153: Float = owner7.cx + owner7.xr;
        var owner2: Entity = this.owner;
        var var165: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var23: String;
        if (this.item == null) {
            var17 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1634):
                        var23 = enumParam1634;
                    case Active(enumParam1635):
                        var23 = enumParam1635;
                    case Talisman(enumParam1636):
                        var23 = enumParam1636;
                    case BagItem(enumParam1637):
                        var23 = enumParam1637;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam1638):
                        var23 = enumParam1638;
                    case PreciousLoot(enumParam1639):
                        var23 = enumParam1639;
                    case Meta(enumParam1640):
                        var23 = enumParam1640;
                    case Perk(enumParam1641):
                        var23 = enumParam1641;
                    case Skin(enumParam1642):
                        var23 = enumParam1642;
                    case Head(enumParam1643):
                        var23 = enumParam1643;
                    case Aspect(enumParam1644):
                        var23 = enumParam1644;
                    case BossRushStatueUnlock(enumParam1645):
                        var23 = enumParam1645;
                }
                item3._itemData = dataItem.byId.get(var23);
            }
            var17 = item3._itemData;
        }
        fx3.dispShockWave(var153 * 24.0, var165, cast(var17.props.distance, Float) * 24.0, null, null);
        var fx2: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var var189: Float = owner8.cx + owner8.xr;
        var owner3: Entity = this.owner;
        var var201: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var34 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam1646):
                        var23 = enumParam1646;
                    case Active(enumParam1647):
                        var23 = enumParam1647;
                    case Talisman(enumParam1648):
                        var23 = enumParam1648;
                    case BagItem(enumParam1649):
                        var23 = enumParam1649;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam1650):
                        var23 = enumParam1650;
                    case PreciousLoot(enumParam1651):
                        var23 = enumParam1651;
                    case Meta(enumParam1652):
                        var23 = enumParam1652;
                    case Perk(enumParam1653):
                        var23 = enumParam1653;
                    case Skin(enumParam1654):
                        var23 = enumParam1654;
                    case Head(enumParam1655):
                        var23 = enumParam1655;
                    case Aspect(enumParam1656):
                        var23 = enumParam1656;
                    case BossRushStatueUnlock(enumParam1657):
                        var23 = enumParam1657;
                }
                item4._itemData = dataItem2.byId.get(var23);
            }
            var34 = item4._itemData;
        }
        fx2.shockwave(var189 * 24.0, var201, cast(var34.props.distance, Float) * 24.0);
        var ownerCx: Int = this.owner.cx;
        var ownerCy: Int = this.owner.cy;
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var38 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam1658):
                        var23 = enumParam1658;
                    case Active(enumParam1659):
                        var23 = enumParam1659;
                    case Talisman(enumParam1660):
                        var23 = enumParam1660;
                    case BagItem(enumParam1661):
                        var23 = enumParam1661;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam1662):
                        var23 = enumParam1662;
                    case PreciousLoot(enumParam1663):
                        var23 = enumParam1663;
                    case Meta(enumParam1664):
                        var23 = enumParam1664;
                    case Perk(enumParam1665):
                        var23 = enumParam1665;
                    case Skin(enumParam1666):
                        var23 = enumParam1666;
                    case Head(enumParam1667):
                        var23 = enumParam1667;
                    case Aspect(enumParam1668):
                        var23 = enumParam1668;
                    case BossRushStatueUnlock(enumParam1669):
                        var23 = enumParam1669;
                }
                item5._itemData = dataItem3.byId.get(var23);
            }
            var38 = item5._itemData;
        }
        Bresenham.iterateDisc(ownerCx, ownerCy, Std.int(cast(var38.props.distance, Float)), function(x: Int, y: Int) {
        var var49: Bool;
        var map2: LevelMap = this.owner._level.map;
        if (x < 0 || x >= map2.wid || y + 1 < 0 || y + 1 >= map2.hei || map2.collisions[x + (y + 1) * map2.wid] & 1 != 0) {
            var map3: LevelMap = this.owner._level.map;
            var49 = !(x < 0 || x >= map3.wid || y < 0 || y >= map3.hei || map3.collisions[x + y * map3.wid] & 1 != 0);
        } else {
            var49 = false;
        }
        if (var49) {
            this.owner._level.fx.shockwaveGroundSmoke((x + 0.5) * 24.0, (y + 1) * 24, (x < this.owner.cx ? -1 : 1));
        }
    });
        var owner9: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var var256: tool.Team = owner9._team;
            e = var256.opponentsIterator.reset(var256);
        }
        var var56: Bool;
        var ang: Float;
        var atk: tool.atk.AttackData;
        while (e.hasNext()) {
            var e11: Entity = e.next();
            var var36: Float;
            if (e11.life > 0 && !e11.destroyed && e11.canBeHitBy(this.owner)) {
                var owner5: Entity = this.owner;
                var var263: Float;
                if (e11 == null) {
                    var263 = 99999.0;
                } else {
                    var var264: Float;
                    if (e11 == null) {
                        var264 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner5.cx;
                        var cx2: Float;
                        cx2 = owner5.cx;
                        var xr2: Float;
                        xr2 = owner5.xr;
                        var var266: Float;
                        var266 = cx2 + owner5.xr;
                        var e11Cx: Int;
                        e11Cx = e11.cx;
                        var e11Cx2: Float;
                        e11Cx2 = e11.cx;
                        var e11Xr: Float;
                        e11Xr = e11.xr;
                        var var270: Float;
                        var270 = var266 - (e11Cx2 + e11.xr);
                        var cy2: Int;
                        cy2 = owner5.cy;
                        var cy3: Float;
                        cy3 = owner5.cy;
                        var yr2: Float;
                        yr2 = owner5.yr;
                        var var274: Float;
                        var274 = cy3 + owner5.yr;
                        var hei2: Float;
                        hei2 = owner5.hei;
                        var var276: Float;
                        var276 = var274 - 0.020833333333333332 * owner5.hei;
                        var e11Cy: Int;
                        e11Cy = e11.cy;
                        var e11Cy2: Float;
                        e11Cy2 = e11.cy;
                        var e11Yr: Float;
                        e11Yr = e11.yr;
                        var var280: Float;
                        var280 = e11Cy2 + e11.yr;
                        var e11Hei: Float;
                        e11Hei = e11.hei;
                        var var282: Float;
                        var282 = var280 - 0.020833333333333332 * e11.hei;
                        var264 = var270 * var270 + (var276 - var282) * (var276 - var282);
                    }
                    var263 = Math.sqrt(var264);
                }
                var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var55 = null;
                } else {
                    var item6: tool.InventItem;
                    item6 = this.item;
                    if (item6._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind5: tool.InventItemKind;
                        kind5 = item6.kind;
                        switch (kind5) {
                            case Weapon(enumParam1670):
                                var23 = enumParam1670;
                            case Active(enumParam1671):
                                var23 = enumParam1671;
                            case Talisman(enumParam1672):
                                var23 = enumParam1672;
                            case BagItem(enumParam1673):
                                var23 = enumParam1673;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1674):
                                var23 = enumParam1674;
                            case PreciousLoot(enumParam1675):
                                var23 = enumParam1675;
                            case Meta(enumParam1676):
                                var23 = enumParam1676;
                            case Perk(enumParam1677):
                                var23 = enumParam1677;
                            case Skin(enumParam1678):
                                var23 = enumParam1678;
                            case Head(enumParam1679):
                                var23 = enumParam1679;
                            case Aspect(enumParam1680):
                                var23 = enumParam1680;
                            case BossRushStatueUnlock(enumParam1681):
                                var23 = enumParam1681;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem4.byId;
                        item6._itemData = dataItem4.byId.get(var23);
                    }
                    var55 = item6._itemData;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var55.props;
                var36 = cast(var55.props.distance, Float);
                var56 = var263 <= var36;
            } else {
                var56 = false;
            }
            var var361: Bool;
            if (var56) {
                var owner10: Entity = this.owner;
                var map4: LevelMap = this.owner._level.map;
                var e11Cx3: Int = e11.cx;
                var e11Cy3: Int = e11.cy;
                if (e11Cx3 >= 0 && e11Cx3 < map4.wid && e11Cy3 >= 0 && e11Cy3 < map4.hei) {
                    var wid2: Int;
                    wid2 = map4.wid;
                    var56 = map4.collisions[e11Cx3 + e11Cy3 * map4.wid] & 1 != 0;
                } else {
                    var56 = true;
                }
                if (!var56) {
                    var owner11: Entity;
                    owner11 = this.owner;
                    var56 = false;
                    var is2: Bool;
                    is2 = Std.is(e11, en.inter.Door);
                    var var67: Bool;
                    if (!is2 && !Std.is(e11, en.active.EtheralDoorSocle)) {
                        var67 = false;
                    } else {
                        var var59: LevelMap;
                        if (owner11._level == null) {
                            var59 = null;
                        } else {
                            var59 = owner11._level.map;
                        }
                        var e11Cx4: Int;
                        e11Cx4 = e11.cx;
                        var e11Cy4: Int;
                        e11Cy4 = e11.cy;
                        if (e11Cx4 >= 0 && e11Cx4 < var59.wid && e11Cy4 >= 0 && e11Cy4 < var59.hei) {
                            var wid3: Int;
                            wid3 = var59.wid;
                            var67 = var59.collisions[e11Cx4 + e11Cy4 * var59.wid] & 1 != 0;
                        } else {
                            var67 = true;
                        }
                    }
                    if (var67) {
                        var e11Cx5: Int;
                        e11Cx5 = e11.cx;
                        var var351: Int;
                        var351 = e11.cx - 1;
                        var e11Cy5: Int;
                        e11Cy5 = e11.cy;
                        var361 = owner11.sightCheckCase(var351, e11.cy, false, null) || owner11.sightCheckCase(e11.cx + 1, e11.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = owner11.cx;
                        var cx5: Float;
                        cx5 = owner11.cx;
                        var xr3: Float;
                        xr3 = owner11.xr;
                        var var370: Int;
                        var370 = Std.int((cx5 + owner11.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = owner11.cy;
                        var cy5: Float;
                        cy5 = owner11.cy;
                        var36 = owner11.yr;
                        var var374: Float;
                        var374 = (cy5 + var36) * 24.0;
                        var36 = owner11.hei;
                        var36 = owner11.hei * 0.5;
                        var var378: Int;
                        var378 = Std.int((var374 - var36) / 24.0);
                        var e11Cx6: Int;
                        e11Cx6 = e11.cx;
                        var36 = e11.cx;
                        var e11Xr2: Float;
                        e11Xr2 = e11.xr;
                        var36 += e11.xr;
                        var36 *= 24.0;
                        var36 /= 24.0;
                        var var383: Int;
                        var383 = Std.int(var36);
                        var e11Cy6: Int;
                        e11Cy6 = e11.cy;
                        var e11Cy7: Float;
                        e11Cy7 = e11.cy;
                        var e11Yr2: Float;
                        e11Yr2 = e11.yr;
                        var var389: Float;
                        var389 = (e11Cy7 + e11.yr) * 24.0;
                        var e11Hei2: Float;
                        e11Hei2 = e11.hei;
                        var var396: Int;
                        var396 = Std.int((var389 - e11.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var397: Int;
                            var397 = var370;
                            var var74: Int;
                            var74 = var378;
                            var var75: Int;
                            var75 = var383;
                            var var76: Int;
                            var76 = var396;
                            var var399: LevelMap;
                            if (owner11._level == null) {
                                var399 = null;
                            } else {
                                var399 = owner11._level.map;
                            }
                            var var69: LevelMap;
                            var var437: Array<Int>;
                            var var438: Int;
                            var var440: Int;
                            var var442: Int;
                            var var82: Bool;
                            if (var370 >= 0 && var370 < var399.wid && var378 >= 0 && var378 < var399.hei) {
                                var var418: Bool;
                                if (var370 >= 0 && var370 < var399.wid && var378 >= 0 && var378 < var399.hei) {
                                    var wid4: Int;
                                    wid4 = var399.wid;
                                    var418 = var399.collisions[var370 + var378 * var399.wid] & 1 != 0;
                                } else {
                                    var418 = true;
                                }
                                if (var418) {
                                    var wid6: Int;
                                    wid6 = var399.wid;
                                    if (var399.collisions[var370 + var378 * var399.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner11._level == null) {
                                                var69 = null;
                                            } else {
                                                var69 = owner11._level.map;
                                            }
                                            if (var370 >= 0 && var370 < var69.wid && var378 >= 0 && var378 < var69.hei) {
                                                var437 = var69.collisions;
                                                var438 = var69.wid;
                                                var440 = var370 + var378 * var438;
                                                var442 = var437[var440];
                                                if (var442 & 8 != 0) {
                                                    if (var370 < 0 || var370 >= var69.wid || var378 + 1 < 0 || var378 + 1 >= var69.hei || var69.collisions[var370 + (var378 + 1) * var69.wid] & 1 != 0) {
                                                        var82 = var370 >= 0 && var370 < var69.wid && var378 - 1 >= 0 && var378 - 1 < var69.hei && var69.collisions[var370 + (var378 - 1) * var69.wid] & 512 != 0;
                                                    } else {
                                                        var82 = true;
                                                    }
                                                } else {
                                                    var82 = false;
                                                }
                                            } else {
                                                var82 = false;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = true;
                                    }
                                } else {
                                    var82 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner11._level == null) {
                                        var69 = null;
                                    } else {
                                        var69 = owner11._level.map;
                                    }
                                    if (var370 >= 0 && var370 < var69.wid && var378 >= 0 && var378 < var69.hei) {
                                        var437 = var69.collisions;
                                        var438 = var69.wid;
                                        var440 = var370 + var378 * var438;
                                        var442 = var437[var440];
                                        if (var442 & 8 != 0) {
                                            if (var370 < 0 || var370 >= var69.wid || var378 + 1 < 0 || var378 + 1 >= var69.hei || var69.collisions[var370 + (var378 + 1) * var69.wid] & 1 != 0) {
                                                var82 = var370 >= 0 && var370 < var69.wid && var378 - 1 >= 0 && var378 - 1 < var69.hei && var69.collisions[var370 + (var378 - 1) * var69.wid] & 512 != 0;
                                            } else {
                                                var82 = true;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = false;
                                    }
                                } else {
                                    var82 = false;
                                }
                            }
                            var var85: Bool;
                            if (!var82) {
                                var var485: LevelMap;
                                if (owner11._level == null) {
                                    var485 = null;
                                } else {
                                    var485 = owner11._level.map;
                                }
                                var var487: Int;
                                var487 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var485.wid;
                                var var490: Int;
                                var490 = var370 + var378 * var485.wid;
                                if (var490 >= var485.fastSpots.length) {
                                    var85 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var485.fastSpots;
                                    var var86: SpotFlags;
                                    var86 = var485.fastSpots[var490];
                                    if (var86 != null) {
                                        var var496: Int;
                                        if (var487 > 31) {
                                            var496 = var86.high;
                                        } else {
                                            var496 = var86.low;
                                        }
                                        var85 = var496 & 1 << var487 != 0;
                                    } else {
                                        var85 = false;
                                    }
                                }
                            } else {
                                var85 = true;
                            }
                            var var612: Bool;
                            if (var85) {
                                var var502: LevelMap;
                                if (owner11._level == null) {
                                    var502 = null;
                                } else {
                                    var502 = owner11._level.map;
                                }
                                var var80: LevelMap;
                                var var543: Array<Int>;
                                var var544: Int;
                                var var546: Int;
                                var var548: Int;
                                var var88: Bool;
                                if (var383 >= 0 && var383 < var502.wid && var396 >= 0 && var396 < var502.hei) {
                                    var var524: Bool;
                                    if (var383 >= 0 && var383 < var502.wid && var396 >= 0 && var396 < var502.hei) {
                                        var wid8: Int;
                                        wid8 = var502.wid;
                                        var524 = var502.collisions[var383 + var396 * var502.wid] & 1 != 0;
                                    } else {
                                        var524 = true;
                                    }
                                    if (var524) {
                                        var wid9: Int;
                                        wid9 = var502.wid;
                                        if (var502.collisions[var383 + var396 * var502.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var80 = null;
                                                } else {
                                                    var80 = owner11._level.map;
                                                }
                                                if (var383 >= 0 && var383 < var80.wid && var396 >= 0 && var396 < var80.hei) {
                                                    var543 = var80.collisions;
                                                    var544 = var80.wid;
                                                    var546 = var383 + var396 * var544;
                                                    var548 = var543[var546];
                                                    if (var548 & 8 != 0) {
                                                        if (var383 < 0 || var383 >= var80.wid || var396 + 1 < 0 || var396 + 1 >= var80.hei || var80.collisions[var383 + (var396 + 1) * var80.wid] & 1 != 0) {
                                                            var88 = var383 >= 0 && var383 < var80.wid && var396 - 1 >= 0 && var396 - 1 < var80.hei && var80.collisions[var383 + (var396 - 1) * var80.wid] & 512 != 0;
                                                        } else {
                                                            var88 = true;
                                                        }
                                                    } else {
                                                        var88 = false;
                                                    }
                                                } else {
                                                    var88 = false;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = true;
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner11._level == null) {
                                            var80 = null;
                                        } else {
                                            var80 = owner11._level.map;
                                        }
                                        if (var383 >= 0 && var383 < var80.wid && var396 >= 0 && var396 < var80.hei) {
                                            var543 = var80.collisions;
                                            var544 = var80.wid;
                                            var546 = var383 + var396 * var544;
                                            var548 = var543[var546];
                                            if (var548 & 8 != 0) {
                                                if (var383 < 0 || var383 >= var80.wid || var396 + 1 < 0 || var396 + 1 >= var80.hei || var80.collisions[var383 + (var396 + 1) * var80.wid] & 1 != 0) {
                                                    var88 = var383 >= 0 && var383 < var80.wid && var396 - 1 >= 0 && var396 - 1 < var80.hei && var80.collisions[var383 + (var396 - 1) * var80.wid] & 512 != 0;
                                                } else {
                                                    var88 = true;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = false;
                                        }
                                    } else {
                                        var88 = false;
                                    }
                                }
                                var var89: Bool;
                                if (!var88) {
                                    var var593: LevelMap;
                                    if (owner11._level == null) {
                                        var593 = null;
                                    } else {
                                        var593 = owner11._level.map;
                                    }
                                    var var595: Int;
                                    var595 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var593.wid;
                                    var var598: Int;
                                    var598 = var383 + var396 * var593.wid;
                                    if (var598 >= var593.fastSpots.length) {
                                        var89 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var593.fastSpots;
                                        var var603: SpotFlags;
                                        var603 = var593.fastSpots[var598];
                                        if (var603 != null) {
                                            var var607: Int;
                                            if (var595 > 31) {
                                                var607 = var603.high;
                                            } else {
                                                var607 = var603.low;
                                            }
                                            var89 = var607 & 1 << var595 != 0;
                                        } else {
                                            var89 = false;
                                        }
                                    }
                                } else {
                                    var89 = true;
                                }
                                var612 = !var89;
                            } else {
                                var612 = true;
                            }
                            if (var612) {
                                var361 = false;
                            } else {
                                var var615: Int;
                                var615 = var396 - var378;
                                var var616: Int;
                                var616 = var383 - var370;
                                var var618: Int;
                                var618 = (var615 < 0 ? -var615 : var615);
                                var var620: Int;
                                var620 = (var616 < 0 ? -var616 : var616);
                                var var621: Bool;
                                var621 = var618 > var620;
                                if (var618 > var620) {
                                    var397 = var378;
                                    var74 = var370;
                                    var75 = var396;
                                    var76 = var383;
                                }
                                if (var75 < var397) {
                                    var var622: Int;
                                    var622 = var397;
                                    var397 = var75;
                                    var75 = var622;
                                    var var623: Int;
                                    var623 = var74;
                                    var74 = var76;
                                    var76 = var623;
                                }
                                var var624: Int;
                                var624 = var75 - var397;
                                var var625: Int;
                                var625 = var76 - var74;
                                var var627: Int;
                                var627 = Math.floor((var76 - var74 < 0 ? -var625 : var625));
                                var var631: Int;
                                var631 = Math.floor(var624 / 2.0);
                                var var93: Int;
                                var93 = var74;
                                var var94: Int;
                                var94 = (var74 < var76 ? 1 : -1);
                                var var632: Bool;
                                var632 = true;
                                if (var621) {
                                    var var96: Int;
                                    var96 = var75 + 1;
                                    for (var633 in var397...var96) {
                                        var var635: LevelMap;
                                        if (owner11._level == null) {
                                            var635 = null;
                                        } else {
                                            var635 = owner11._level.map;
                                        }
                                        var var668: LevelMap;
                                        var var674: Array<Int>;
                                        var var675: Int;
                                        var var677: Int;
                                        var var679: Int;
                                        var var102: Bool;
                                        if (var93 >= 0 && var93 < var635.wid && var633 >= 0 && var633 < var635.hei) {
                                            var var654: Bool;
                                            if (var93 >= 0 && var93 < var635.wid && var633 >= 0 && var633 < var635.hei) {
                                                var wid5: Int;
                                                wid5 = var635.wid;
                                                var654 = var635.collisions[var93 + var633 * var635.wid] & 1 != 0;
                                            } else {
                                                var654 = true;
                                            }
                                            if (var654) {
                                                var wid11: Int;
                                                wid11 = var635.wid;
                                                if (var635.collisions[var93 + var633 * var635.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner11._level == null) {
                                                            var668 = null;
                                                        } else {
                                                            var668 = owner11._level.map;
                                                        }
                                                        if (var93 >= 0 && var93 < var668.wid && var633 >= 0 && var633 < var668.hei) {
                                                            var674 = var668.collisions;
                                                            var675 = var668.wid;
                                                            var677 = var93 + var633 * var675;
                                                            var679 = var674[var677];
                                                            if (var679 & 8 != 0) {
                                                                if (var93 < 0 || var93 >= var668.wid || var633 + 1 < 0 || var633 + 1 >= var668.hei || var668.collisions[var93 + (var633 + 1) * var668.wid] & 1 != 0) {
                                                                    var102 = var93 >= 0 && var93 < var668.wid && var633 - 1 >= 0 && var633 - 1 < var668.hei && var668.collisions[var93 + (var633 - 1) * var668.wid] & 512 != 0;
                                                                } else {
                                                                    var102 = true;
                                                                }
                                                            } else {
                                                                var102 = false;
                                                            }
                                                        } else {
                                                            var102 = false;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = true;
                                                }
                                            } else {
                                                var102 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var668 = null;
                                                } else {
                                                    var668 = owner11._level.map;
                                                }
                                                if (var93 >= 0 && var93 < var668.wid && var633 >= 0 && var633 < var668.hei) {
                                                    var674 = var668.collisions;
                                                    var675 = var668.wid;
                                                    var677 = var93 + var633 * var675;
                                                    var679 = var674[var677];
                                                    if (var679 & 8 != 0) {
                                                        if (var93 < 0 || var93 >= var668.wid || var633 + 1 < 0 || var633 + 1 >= var668.hei || var668.collisions[var93 + (var633 + 1) * var668.wid] & 1 != 0) {
                                                            var102 = var93 >= 0 && var93 < var668.wid && var633 - 1 >= 0 && var633 - 1 < var668.hei && var668.collisions[var93 + (var633 - 1) * var668.wid] & 512 != 0;
                                                        } else {
                                                            var102 = true;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = false;
                                                }
                                            } else {
                                                var102 = false;
                                            }
                                        }
                                        var var104: Bool;
                                        if (!var102) {
                                            var var722: LevelMap;
                                            if (owner11._level == null) {
                                                var722 = null;
                                            } else {
                                                var722 = owner11._level.map;
                                            }
                                            var var724: Int;
                                            var724 = cast(null, Int);
                                            var wid12: Int;
                                            wid12 = var722.wid;
                                            var var727: Int;
                                            var727 = var93 + var633 * var722.wid;
                                            if (var727 >= var722.fastSpots.length) {
                                                var104 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var722.fastSpots;
                                                var var732: SpotFlags;
                                                var732 = var722.fastSpots[var727];
                                                if (var732 != null) {
                                                    var var736: Int;
                                                    if (var724 > 31) {
                                                        var736 = var732.high;
                                                    } else {
                                                        var736 = var732.low;
                                                    }
                                                    var104 = var736 & 1 << var724 != 0;
                                                } else {
                                                    var104 = false;
                                                }
                                            }
                                        } else {
                                            var104 = true;
                                        }
                                        if (!var104) {
                                            var632 = false;
                                            break;
                                        }
                                        var var742: Int;
                                        var742 = var631 - var627;
                                        var631 = var742;
                                        if (var742 < 0) {
                                            var93 += var94;
                                            var631 += var624;
                                        }
                                    }
                                } else {
                                    var var748: Int;
                                    var748 = var75 + 1;
                                    for (var749 in var397...var748) {
                                        var var751: LevelMap;
                                        if (owner11._level == null) {
                                            var751 = null;
                                        } else {
                                            var751 = owner11._level.map;
                                        }
                                        var var787: LevelMap;
                                        var var793: Array<Int>;
                                        var var794: Int;
                                        var var796: Int;
                                        var var798: Int;
                                        var var842: Bool;
                                        if (var749 >= 0 && var749 < var751.wid && var93 >= 0 && var93 < var751.hei) {
                                            var var773: Bool;
                                            if (var749 >= 0 && var749 < var751.wid && var93 >= 0 && var93 < var751.hei) {
                                                var wid13: Int;
                                                wid13 = var751.wid;
                                                var773 = var751.collisions[var749 + var93 * var751.wid] & 1 != 0;
                                            } else {
                                                var773 = true;
                                            }
                                            if (var773) {
                                                var wid14: Int;
                                                wid14 = var751.wid;
                                                if (var751.collisions[var749 + var93 * var751.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner11._level == null) {
                                                            var787 = null;
                                                        } else {
                                                            var787 = owner11._level.map;
                                                        }
                                                        if (var749 >= 0 && var749 < var787.wid && var93 >= 0 && var93 < var787.hei) {
                                                            var793 = var787.collisions;
                                                            var794 = var787.wid;
                                                            var796 = var749 + var93 * var794;
                                                            var798 = var793[var796];
                                                            if (var798 & 8 != 0) {
                                                                if (var749 < 0 || var749 >= var787.wid || var93 + 1 < 0 || var93 + 1 >= var787.hei || var787.collisions[var749 + (var93 + 1) * var787.wid] & 1 != 0) {
                                                                    var842 = var749 >= 0 && var749 < var787.wid && var93 - 1 >= 0 && var93 - 1 < var787.hei && var787.collisions[var749 + (var93 - 1) * var787.wid] & 512 != 0;
                                                                } else {
                                                                    var842 = true;
                                                                }
                                                            } else {
                                                                var842 = false;
                                                            }
                                                        } else {
                                                            var842 = false;
                                                        }
                                                    } else {
                                                        var842 = false;
                                                    }
                                                } else {
                                                    var842 = true;
                                                }
                                            } else {
                                                var842 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var787 = null;
                                                } else {
                                                    var787 = owner11._level.map;
                                                }
                                                if (var749 >= 0 && var749 < var787.wid && var93 >= 0 && var93 < var787.hei) {
                                                    var793 = var787.collisions;
                                                    var794 = var787.wid;
                                                    var796 = var749 + var93 * var794;
                                                    var798 = var793[var796];
                                                    if (var798 & 8 != 0) {
                                                        if (var749 < 0 || var749 >= var787.wid || var93 + 1 < 0 || var93 + 1 >= var787.hei || var787.collisions[var749 + (var93 + 1) * var787.wid] & 1 != 0) {
                                                            var842 = var749 >= 0 && var749 < var787.wid && var93 - 1 >= 0 && var93 - 1 < var787.hei && var787.collisions[var749 + (var93 - 1) * var787.wid] & 512 != 0;
                                                        } else {
                                                            var842 = true;
                                                        }
                                                    } else {
                                                        var842 = false;
                                                    }
                                                } else {
                                                    var842 = false;
                                                }
                                            } else {
                                                var842 = false;
                                            }
                                        }
                                        var var852: Bool;
                                        if (!var842) {
                                            var var844: LevelMap;
                                            if (owner11._level == null) {
                                                var844 = null;
                                            } else {
                                                var844 = owner11._level.map;
                                            }
                                            var var846: Int;
                                            var846 = cast(null, Int);
                                            var wid15: Int;
                                            wid15 = var844.wid;
                                            var var849: Int;
                                            var849 = var749 + var93 * var844.wid;
                                            if (var849 >= var844.fastSpots.length) {
                                                var852 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var844.fastSpots;
                                                var var855: SpotFlags;
                                                var855 = var844.fastSpots[var849];
                                                if (var855 != null) {
                                                    var var859: Int;
                                                    if (var846 > 31) {
                                                        var859 = var855.high;
                                                    } else {
                                                        var859 = var855.low;
                                                    }
                                                    var852 = var859 & 1 << var846 != 0;
                                                } else {
                                                    var852 = false;
                                                }
                                            }
                                        } else {
                                            var852 = true;
                                        }
                                        if (!var852) {
                                            var632 = false;
                                            break;
                                        }
                                        var var865: Int;
                                        var865 = var631 - var627;
                                        var631 = var865;
                                        if (var865 < 0) {
                                            var93 += var94;
                                            var631 += var624;
                                        }
                                    }
                                }
                                var361 = var632;
                            }
                        } else {
                            var var869: Int;
                            var869 = var370;
                            var var870: Int;
                            var870 = var378;
                            var var871: Int;
                            var871 = var383;
                            var var872: Int;
                            var872 = var396;
                            var var105: ((Int, Int) -> Bool);
                            if (false) {
                                var105 = owner11.isPositionEmptyWithoutOneWay;
                            } else {
                                var105 = owner11.isPositionEmpty;
                            }
                            if (var105(var370, var378) && var105(var383, var396)) {
                                var var876: Int;
                                var876 = var396 - var378;
                                var var877: Int;
                                var877 = var383 - var370;
                                var var879: Int;
                                var879 = (var876 < 0 ? -var876 : var876);
                                var var881: Int;
                                var881 = (var877 < 0 ? -var877 : var877);
                                var var882: Bool;
                                var882 = var879 > var881;
                                if (var879 > var881) {
                                    var869 = var378;
                                    var870 = var370;
                                    var871 = var396;
                                    var872 = var383;
                                }
                                if (var871 < var869) {
                                    var var883: Int;
                                    var883 = var869;
                                    var869 = var871;
                                    var871 = var883;
                                    var var884: Int;
                                    var884 = var870;
                                    var870 = var872;
                                    var872 = var884;
                                }
                                var var885: Int;
                                var885 = var871 - var869;
                                var var886: Int;
                                var886 = var872 - var870;
                                var var890: Int;
                                var890 = Math.floor((var872 - var870 < 0 ? -var886 : var886));
                                var var894: Int;
                                var894 = Math.floor(var885 / 2.0);
                                var var895: Int;
                                var895 = var870;
                                var var896: Int;
                                var896 = (var870 < var872 ? 1 : -1);
                                var var897: Bool;
                                var897 = true;
                                if (var882) {
                                    var var900: Int;
                                    var900 = var871 + 1;
                                    for (var901 in var869...var900) {
                                        var var902: Bool;
                                        var902 = var105(var895, var901);
                                        if (!var902) {
                                            var897 = false;
                                            break;
                                        }
                                        var var904: Int;
                                        var904 = var894 - var890;
                                        var894 = var904;
                                        if (var904 < 0) {
                                            var895 += var896;
                                            var894 += var885;
                                        }
                                    }
                                } else {
                                    var var910: Int;
                                    var910 = var871 + 1;
                                    for (var911 in var869...var910) {
                                        var var912: Bool;
                                        var912 = var105(var911, var895);
                                        if (!var912) {
                                            var897 = false;
                                            break;
                                        }
                                        var var914: Int;
                                        var914 = var894 - var890;
                                        var894 = var914;
                                        if (var914 < 0) {
                                            var895 += var896;
                                            var894 += var885;
                                        }
                                    }
                                }
                                var361 = var897;
                            } else {
                                var361 = false;
                            }
                        }
                    }
                } else {
                    var56 = true;
                    var361 = true;
                }
            } else {
                var56 = false;
                var361 = false;
            }
            if (var361) {
                var owner12: Entity = this.owner;
                var item7: tool.InventItem = this.item;
                var var920: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var920 = null;
                } else {
                    var item8: tool.InventItem;
                    item8 = this.item;
                    if (item8._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem5 = Data.item;
                        var kind6: tool.InventItemKind;
                        kind6 = item8.kind;
                        switch (kind6) {
                            case Weapon(enumParam1682):
                                var23 = enumParam1682;
                            case Active(enumParam1683):
                                var23 = enumParam1683;
                            case Talisman(enumParam1684):
                                var23 = enumParam1684;
                            case BagItem(enumParam1685):
                                var23 = enumParam1685;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1686):
                                var23 = enumParam1686;
                            case PreciousLoot(enumParam1687):
                                var23 = enumParam1687;
                            case Meta(enumParam1688):
                                var23 = enumParam1688;
                            case Perk(enumParam1689):
                                var23 = enumParam1689;
                            case Skin(enumParam1690):
                                var23 = enumParam1690;
                            case Head(enumParam1691):
                                var23 = enumParam1691;
                            case Aspect(enumParam1692):
                                var23 = enumParam1692;
                            case BossRushStatueUnlock(enumParam1693):
                                var23 = enumParam1693;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic>;
                        byId3 = dataItem5.byId;
                        item8._itemData = dataItem5.byId.get(var23);
                    }
                    var920 = item8._itemData;
                }
                var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var920.props;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner12, item7, var920.props.power);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e11);
                var56 = a.isSuccess();
                if (var56) {
                    e11.setAffectS(17, 5.0);
                    var var108: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var108 = null;
                    } else {
                        var item9: tool.InventItem;
                        item9 = this.item;
                        if (item9._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem6 = Data.item;
                            var kind7: tool.InventItemKind;
                            kind7 = item9.kind;
                            switch (kind7) {
                                case Weapon(enumParam1694):
                                    var23 = enumParam1694;
                                case Active(enumParam1695):
                                    var23 = enumParam1695;
                                case Talisman(enumParam1696):
                                    var23 = enumParam1696;
                                case BagItem(enumParam1697):
                                    var23 = enumParam1697;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam1698):
                                    var23 = enumParam1698;
                                case PreciousLoot(enumParam1699):
                                    var23 = enumParam1699;
                                case Meta(enumParam1700):
                                    var23 = enumParam1700;
                                case Perk(enumParam1701):
                                    var23 = enumParam1701;
                                case Skin(enumParam1702):
                                    var23 = enumParam1702;
                                case Head(enumParam1703):
                                    var23 = enumParam1703;
                                case Aspect(enumParam1704):
                                    var23 = enumParam1704;
                                case BossRushStatueUnlock(enumParam1705):
                                    var23 = enumParam1705;
                            }
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem6.byId;
                            item9._itemData = dataItem6.byId.get(var23);
                        }
                        var108 = item9._itemData;
                    }
                    var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props5 = var108.props;
                    var propsDuration: Float;
                    propsDuration = cast(var108.props.duration, Float);
                    var diminishingFactor: Float;
                    diminishingFactor = e11.getDiminishingFactor(22, 3, 10, null);
                    e11.setAffectS(8, propsDuration * diminishingFactor);
                    var var109: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var109 = null;
                    } else {
                        var item10: tool.InventItem;
                        item10 = this.item;
                        if (item10._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem7 = Data.item;
                            var kind8: tool.InventItemKind;
                            kind8 = item10.kind;
                            switch (kind8) {
                                case Weapon(enumParam1706):
                                    var23 = enumParam1706;
                                case Active(enumParam1707):
                                    var23 = enumParam1707;
                                case Talisman(enumParam1708):
                                    var23 = enumParam1708;
                                case BagItem(enumParam1709):
                                    var23 = enumParam1709;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam1710):
                                    var23 = enumParam1710;
                                case PreciousLoot(enumParam1711):
                                    var23 = enumParam1711;
                                case Meta(enumParam1712):
                                    var23 = enumParam1712;
                                case Perk(enumParam1713):
                                    var23 = enumParam1713;
                                case Skin(enumParam1714):
                                    var23 = enumParam1714;
                                case Head(enumParam1715):
                                    var23 = enumParam1715;
                                case Aspect(enumParam1716):
                                    var23 = enumParam1716;
                                case BossRushStatueUnlock(enumParam1717):
                                    var23 = enumParam1717;
                            }
                            var byId5: haxe.ds.StringMap<Dynamic>;
                            byId5 = dataItem7.byId;
                            item10._itemData = dataItem7.byId.get(var23);
                        }
                        var109 = item10._itemData;
                    }
                    var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props6 = var109.props;
                    var propsPower2: Dynamic;
                    propsPower2 = var109.props.power2;
                    var56 = false;
                    var var1010: Float;
                    if (propsPower2 == null) {
                        var1010 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsPower2);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1010 = cast(propsPower2, Float);
                            case TBool:
                                var1010 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var114):
                                if (var114 != hl.types.ArrayBase) {
                                    if (var114 != String) {
                                        var1010 = 0.0;
                                    } else {
                                        var var1123: String;
                                        if (propsPower2 == null) {
                                            var1123 = null;
                                        } else {
                                            var1123 = Std.string(propsPower2);
                                        }
                                        var23 = var1123.substr(1, 999);
                                        var1010 = cast(Std.parseInt("0x" + var23), Int);
                                    }
                                } else {
                                    var var117: Array<Float>;
                                    var117 = propsPower2;
                                    if (var117.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1029: Float;
                                            var1029 = var117[0];
                                            if (null == null) {
                                                var36 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var var1042: Float;
                                                var1042 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1042;
                                                var36 = 0.9 + ((Std.int(var1042) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1055: Float;
                                            var1055 = var1029 * var36;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(var117[0]);
                                            var var119: Type.ValueType;
                                            var119 = Type.ValueType.TInt;
                                            var var1068: Float;
                                            if (typeof3 == var119) {
                                                var1068 = Std.int((var1055 > 0.0 ? var1055 + 0.5 : (var1055 < 0.0 ? var1055 - 0.5 : 0.0)));
                                            } else {
                                                var1068 = var1055;
                                            }
                                            var1010 = var1068;
                                        } else {
                                            var1010 = var117[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1010 = (var117[0] + var117[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var1084: Float;
                                                var1084 = var117[0];
                                                var1010 = var1084 + Math.random() * (var117[1] - var1084);
                                            } else {
                                                var var1099: Float;
                                                var1099 = var117[0];
                                                var36 = null.seed;
                                                var36 = null.seed * 16807.0;
                                                var36 %= 2147483647.0;
                                                null.seed = var36;
                                                var1010 = var1099 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * (var117[1] - var1099);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1010 = 0.0;
                        }
                    }
                    var tier3: Int;
                    tier3 = this.tier;
                    var36 = Const.scaleHeroValueToTier(var1010, this.tier);
                    var item11: tool.InventItem;
                    item11 = this.item;
                    var damageBonus: Float;
                    damageBonus = this.item.getDamageBonus();
                    var36 *= 1.0 + damageBonus;
                    e11.setAffectS(104, 0.66, var36, null);
                    if (a.hasAffix("SuperBump")) {
                        var owner13: Entity;
                        owner13 = this.owner;
                        var var1144: Int;
                        if (e11 == null) {
                            var1144 = owner13.dir;
                        } else {
                            var cx6: Int;
                            cx6 = owner13.cx;
                            var cx7: Float;
                            cx7 = owner13.cx;
                            var xr4: Float;
                            xr4 = owner13.xr;
                            var var1148: Float;
                            var1148 = cx7 + owner13.xr;
                            var e11Cx7: Int;
                            e11Cx7 = e11.cx;
                            var e11Cx8: Float;
                            e11Cx8 = e11.cx;
                            var e11Xr3: Float;
                            e11Xr3 = e11.xr;
                            var1144 = ((e11Cx8 + e11.xr) * 24.0 < var1148 * 24.0 ? -1 : 1);
                        }
                        var var120: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var120 = null;
                        } else {
                            var item12: tool.InventItem;
                            item12 = this.item;
                            if (item12._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem8 = Data.item;
                                var kind9: tool.InventItemKind;
                                kind9 = item12.kind;
                                switch (kind9) {
                                    case Weapon(enumParam1718):
                                        var23 = enumParam1718;
                                    case Active(enumParam1719):
                                        var23 = enumParam1719;
                                    case Talisman(enumParam1720):
                                        var23 = enumParam1720;
                                    case BagItem(enumParam1721):
                                        var23 = enumParam1721;
                                    case __D_Passive:
                                        var23 = null;
                                    case Consumable(enumParam1722):
                                        var23 = enumParam1722;
                                    case PreciousLoot(enumParam1723):
                                        var23 = enumParam1723;
                                    case Meta(enumParam1724):
                                        var23 = enumParam1724;
                                    case Perk(enumParam1725):
                                        var23 = enumParam1725;
                                    case Skin(enumParam1726):
                                        var23 = enumParam1726;
                                    case Head(enumParam1727):
                                        var23 = enumParam1727;
                                    case Aspect(enumParam1728):
                                        var23 = enumParam1728;
                                    case BossRushStatueUnlock(enumParam1729):
                                        var23 = enumParam1729;
                                }
                                var byId6: haxe.ds.StringMap<Dynamic>;
                                byId6 = dataItem8.byId;
                                item12._itemData = dataItem8.byId.get(var23);
                            }
                            var120 = item12._itemData;
                        }
                        var props7: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props7 = var120.props;
                        var var1184: Float;
                        var1184 = var1144 * cast(var120.props.bump, Float);
                        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataAffix = Data.affix;
                        var byId7: haxe.ds.StringMap<Dynamic>;
                        byId7 = dataAffix.byId;
                        var get2: Dynamic;
                        get2 = dataAffix.byId.get("SuperBump");
                        var var122: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                        var122 = get2;
                        var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                        props2 = var122.props;
                        var var1192: Float;
                        var1192 = var1184 * cast(var122.props.multiplier, Float);
                        var random2: Float;
                        random2 = Math.random();
                        var var1200: Float;
                        var1200 = -(0.2 + random2 * 0.2);
                        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataAffix2 = Data.affix;
                        var byId8: haxe.ds.StringMap<Dynamic>;
                        byId8 = dataAffix2.byId;
                        var get3: Dynamic;
                        get3 = dataAffix2.byId.get("SuperBump");
                        var var1206: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                        var1206 = get3;
                        var props8: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                        props8 = var1206.props;
                        e11.bump(var1192 * 1.3, var1200 * cast(var1206.props.radius, Float) * 1.1, null);
                    } else {
                        var owner14: Entity;
                        owner14 = this.owner;
                        var var1215: Int;
                        if (e11 == null) {
                            var1215 = owner14.dir;
                        } else {
                            var cx8: Int;
                            cx8 = owner14.cx;
                            var cx9: Float;
                            cx9 = owner14.cx;
                            var xr5: Float;
                            xr5 = owner14.xr;
                            var var1219: Float;
                            var1219 = cx9 + owner14.xr;
                            var e11Cx9: Int;
                            e11Cx9 = e11.cx;
                            var e11Cx10: Float;
                            e11Cx10 = e11.cx;
                            var e11Xr4: Float;
                            e11Xr4 = e11.xr;
                            var1215 = ((e11Cx10 + e11.xr) * 24.0 < var1219 * 24.0 ? -1 : 1);
                        }
                        var var1229: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var1229 = null;
                        } else {
                            var item13: tool.InventItem;
                            item13 = this.item;
                            if (item13._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem9 = Data.item;
                                var kind10: tool.InventItemKind;
                                kind10 = item13.kind;
                                switch (kind10) {
                                    case Weapon(enumParam1730):
                                        var23 = enumParam1730;
                                    case Active(enumParam1731):
                                        var23 = enumParam1731;
                                    case Talisman(enumParam1732):
                                        var23 = enumParam1732;
                                    case BagItem(enumParam1733):
                                        var23 = enumParam1733;
                                    case __D_Passive:
                                        var23 = null;
                                    case Consumable(enumParam1734):
                                        var23 = enumParam1734;
                                    case PreciousLoot(enumParam1735):
                                        var23 = enumParam1735;
                                    case Meta(enumParam1736):
                                        var23 = enumParam1736;
                                    case Perk(enumParam1737):
                                        var23 = enumParam1737;
                                    case Skin(enumParam1738):
                                        var23 = enumParam1738;
                                    case Head(enumParam1739):
                                        var23 = enumParam1739;
                                    case Aspect(enumParam1740):
                                        var23 = enumParam1740;
                                    case BossRushStatueUnlock(enumParam1741):
                                        var23 = enumParam1741;
                                }
                                var byId9: haxe.ds.StringMap<Dynamic>;
                                byId9 = dataItem9.byId;
                                item13._itemData = dataItem9.byId.get(var23);
                            }
                            var1229 = item13._itemData;
                        }
                        var var1252: Float;
                        var1252 = var1215;
                        var props9: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props9 = var1229.props;
                        var propsBump: Float;
                        propsBump = cast(var1229.props.bump, Float);
                        var random3: Float;
                        random3 = Math.random();
                        e11.bump(var1252 * propsBump, -(0.2 + random3 * 0.2), null);
                    }
                } else {
                    var owner15: Entity;
                    owner15 = this.owner;
                    var var1265: Int;
                    if (e11 == null) {
                        var1265 = owner15.dir;
                    } else {
                        var cx10: Int;
                        cx10 = owner15.cx;
                        var cx11: Float;
                        cx11 = owner15.cx;
                        var xr6: Float;
                        xr6 = owner15.xr;
                        var var1269: Float;
                        var1269 = cx11 + owner15.xr;
                        var e11Cx11: Int;
                        e11Cx11 = e11.cx;
                        var e11Cx12: Float;
                        e11Cx12 = e11.cx;
                        var e11Xr5: Float;
                        e11Xr5 = e11.xr;
                        var1265 = ((e11Cx12 + e11.xr) * 24.0 < var1269 * 24.0 ? -1 : 1);
                    }
                    e11.bump(var1265 * 0.1, 0.0, null);
                }
            }
        }
        if (this.owner._level != null) {
            var var123: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var56 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var56 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var123 != null) {
                        var56 = infosFlagsProps.gameplayFlags & 1 << cast(var123, Int) != 0;
                    } else {
                        if (null != null) {
                            var56 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var56 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var56 = false;
        }
        if (var56) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner4: Entity;
                owner4 = this.owner;
                var var1330: Float;
                if (entity == null) {
                    var1330 = 99999.0;
                } else {
                    var var1332: Float;
                    if (entity == null) {
                        var1332 = 99999.0;
                    } else {
                        var cx12: Int;
                        cx12 = owner4.cx;
                        var cx13: Float;
                        cx13 = owner4.cx;
                        var xr7: Float;
                        xr7 = owner4.xr;
                        var var1337: Float;
                        var1337 = cx13 + owner4.xr;
                        var entityCx: Int;
                        entityCx = entity.cx;
                        var entityCx2: Float;
                        entityCx2 = entity.cx;
                        var entityXr: Float;
                        entityXr = entity.xr;
                        var var1342: Float;
                        var1342 = var1337 - (entityCx2 + entity.xr);
                        var cy6: Int;
                        cy6 = owner4.cy;
                        var cy7: Float;
                        cy7 = owner4.cy;
                        var yr3: Float;
                        yr3 = owner4.yr;
                        var var1346: Float;
                        var1346 = cy7 + owner4.yr;
                        var hei3: Float;
                        hei3 = owner4.hei;
                        var var1349: Float;
                        var1349 = var1346 - 0.020833333333333332 * owner4.hei;
                        var entityCy: Int;
                        entityCy = entity.cy;
                        var entityCy2: Float;
                        entityCy2 = entity.cy;
                        var entityYr: Float;
                        entityYr = entity.yr;
                        var var1353: Float;
                        var1353 = entityCy2 + entity.yr;
                        var entityHei: Float;
                        entityHei = entity.hei;
                        var var1355: Float;
                        var1355 = var1353 - 0.020833333333333332 * entity.hei;
                        var1332 = var1342 * var1342 + (var1349 - var1355) * (var1349 - var1355);
                    }
                    var1330 = Math.sqrt(var1332);
                }
                var var1362: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var1362 = null;
                } else {
                    var item14: tool.InventItem;
                    item14 = this.item;
                    if (item14._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem10 = Data.item;
                        var kind11: tool.InventItemKind;
                        kind11 = item14.kind;
                        switch (kind11) {
                            case Weapon(enumParam1742):
                                var23 = enumParam1742;
                            case Active(enumParam1743):
                                var23 = enumParam1743;
                            case Talisman(enumParam1744):
                                var23 = enumParam1744;
                            case BagItem(enumParam1745):
                                var23 = enumParam1745;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1746):
                                var23 = enumParam1746;
                            case PreciousLoot(enumParam1747):
                                var23 = enumParam1747;
                            case Meta(enumParam1748):
                                var23 = enumParam1748;
                            case Perk(enumParam1749):
                                var23 = enumParam1749;
                            case Skin(enumParam1750):
                                var23 = enumParam1750;
                            case Head(enumParam1751):
                                var23 = enumParam1751;
                            case Aspect(enumParam1752):
                                var23 = enumParam1752;
                            case BossRushStatueUnlock(enumParam1753):
                                var23 = enumParam1753;
                        }
                        var byId10: haxe.ds.StringMap<Dynamic>;
                        byId10 = dataItem10.byId;
                        item14._itemData = dataItem10.byId.get(var23);
                    }
                    var1362 = item14._itemData;
                }
                var props10: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props10 = var1362.props;
                if (cast(var1362.props.distance, Float) >= var1330) {
                    var owner16: Entity;
                    owner16 = this.owner;
                    var owner6: en.Hero;
                    owner6 = (cast this.owner : en.Hero);
                    var var1390: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var1390 = null;
                    } else {
                        var item15: tool.InventItem;
                        item15 = this.item;
                        if (item15._itemData == null) {
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem11 = Data.item;
                            var kind12: tool.InventItemKind;
                            kind12 = item15.kind;
                            switch (kind12) {
                                case Weapon(enumParam1754):
                                    var23 = enumParam1754;
                                case Active(enumParam1755):
                                    var23 = enumParam1755;
                                case Talisman(enumParam1756):
                                    var23 = enumParam1756;
                                case BagItem(enumParam1757):
                                    var23 = enumParam1757;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam1758):
                                    var23 = enumParam1758;
                                case PreciousLoot(enumParam1759):
                                    var23 = enumParam1759;
                                case Meta(enumParam1760):
                                    var23 = enumParam1760;
                                case Perk(enumParam1761):
                                    var23 = enumParam1761;
                                case Skin(enumParam1762):
                                    var23 = enumParam1762;
                                case Head(enumParam1763):
                                    var23 = enumParam1763;
                                case Aspect(enumParam1764):
                                    var23 = enumParam1764;
                                case BossRushStatueUnlock(enumParam1765):
                                    var23 = enumParam1765;
                            }
                            var byId11: haxe.ds.StringMap<Dynamic>;
                            byId11 = dataItem11.byId;
                            item15._itemData = dataItem11.byId.get(var23);
                        }
                        var1390 = item15._itemData;
                    }
                    var props11: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props11 = var1390.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, var1390.props.power, null, entity);
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner) && this.owner.isOpponent(e2)) {
                var item16: tool.InventItem;
                item16 = this.item;
                var tier4: Int;
                tier4 = this.tier;
                for (g in e2.counter(item16, this.tier, false)) {
                    var owner17: Entity;
                    owner17 = this.owner;
                    var var1439: Int;
                    if (e2 == null) {
                        var1439 = owner17.dir;
                    } else {
                        var cx14: Int;
                        cx14 = owner17.cx;
                        var cx15: Float;
                        cx15 = owner17.cx;
                        var xr8: Float;
                        xr8 = owner17.xr;
                        var var1443: Float;
                        var1443 = cx15 + owner17.xr;
                        var e2Cx: Int;
                        e2Cx = e2.cx;
                        var e2Cx2: Float;
                        e2Cx2 = e2.cx;
                        var e2Xr: Float;
                        e2Xr = e2.xr;
                        var1439 = ((e2Cx2 + e2.xr) * 24.0 < var1443 * 24.0 ? -1 : 1);
                    }
                    g.dx = var1439 * (0.4 + Math.random() * 0.19999999999999996);
                }
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var var1538: Bool;
            if (e1.life > 0 && !e1.destroyed && this.owner.isOpponent(e1)) {
                var owner18: Entity;
                owner18 = this.owner;
                var var1477: Float;
                if (e1 == null) {
                    var1477 = 99999.0;
                } else {
                    var var1479: Float;
                    if (e1 == null) {
                        var1479 = 99999.0;
                    } else {
                        var cx16: Int;
                        cx16 = owner18.cx;
                        var cx17: Float;
                        cx17 = owner18.cx;
                        var xr9: Float;
                        xr9 = owner18.xr;
                        var var1484: Float;
                        var1484 = cx17 + owner18.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var1489: Float;
                        var1489 = var1484 - (e1Cx2 + e1.xr);
                        var cy8: Int;
                        cy8 = owner18.cy;
                        var cy9: Float;
                        cy9 = owner18.cy;
                        var yr4: Float;
                        yr4 = owner18.yr;
                        var var1493: Float;
                        var1493 = cy9 + owner18.yr;
                        var hei4: Float;
                        hei4 = owner18.hei;
                        var var1496: Float;
                        var1496 = var1493 - 0.020833333333333332 * owner18.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var1500: Float;
                        var1500 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var1503: Float;
                        var1503 = var1500 - 0.020833333333333332 * e1.hei;
                        var1479 = var1489 * var1489 + (var1496 - var1503) * (var1496 - var1503);
                    }
                    var1477 = Math.sqrt(var1479);
                }
                var var1510: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var1510 = null;
                } else {
                    var item17: tool.InventItem;
                    item17 = this.item;
                    if (item17._itemData == null) {
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem12 = Data.item;
                        var kind13: tool.InventItemKind;
                        kind13 = item17.kind;
                        switch (kind13) {
                            case Weapon(enumParam1766):
                                var23 = enumParam1766;
                            case Active(enumParam1767):
                                var23 = enumParam1767;
                            case Talisman(enumParam1768):
                                var23 = enumParam1768;
                            case BagItem(enumParam1769):
                                var23 = enumParam1769;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1770):
                                var23 = enumParam1770;
                            case PreciousLoot(enumParam1771):
                                var23 = enumParam1771;
                            case Meta(enumParam1772):
                                var23 = enumParam1772;
                            case Perk(enumParam1773):
                                var23 = enumParam1773;
                            case Skin(enumParam1774):
                                var23 = enumParam1774;
                            case Head(enumParam1775):
                                var23 = enumParam1775;
                            case Aspect(enumParam1776):
                                var23 = enumParam1776;
                            case BossRushStatueUnlock(enumParam1777):
                                var23 = enumParam1777;
                        }
                        var byId12: haxe.ds.StringMap<Dynamic>;
                        byId12 = dataItem12.byId;
                        item17._itemData = dataItem12.byId.get(var23);
                    }
                    var1510 = item17._itemData;
                }
                var props12: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props12 = var1510.props;
                var1538 = var1477 <= cast(var1510.props.distance, Float) * 1.5;
            } else {
                var1538 = false;
            }
            if (var1538 && !e1.noCounterBullet) {
                var owner19: Entity;
                owner19 = this.owner;
                if (e1 == null) {
                    ang = 0.0;
                } else {
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    var e1Cy4: Float;
                    e1Cy4 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var1546: Float;
                    var1546 = (e1Cy4 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var1550: Float;
                    var1550 = var1546 - e1.hei * 0.5;
                    var cy10: Int;
                    cy10 = owner19.cy;
                    var cy11: Float;
                    cy11 = owner19.cy;
                    var yr5: Float;
                    yr5 = owner19.yr;
                    var var1554: Float;
                    var1554 = cy11 + owner19.yr;
                    var hei5: Float;
                    hei5 = owner19.hei;
                    var var1561: Float;
                    var1561 = var1550 - (var1554 * 24.0 - owner19.hei * 0.5);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cx4: Float;
                    e1Cx4 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var1565: Float;
                    var1565 = e1Cx4 + e1.xr;
                    var cx18: Int;
                    cx18 = owner19.cx;
                    var cx19: Float;
                    cx19 = owner19.cx;
                    var xr10: Float;
                    xr10 = owner19.xr;
                    ang = Math.atan2(var1561, var1565 * 24.0 - (cx19 + owner19.xr) * 24.0);
                }
                var owner20: Entity;
                owner20 = this.owner;
                var var1577: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var1577 = null;
                } else {
                    var item18: tool.InventItem;
                    item18 = this.item;
                    if (item18._itemData == null) {
                        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem13 = Data.item;
                        var kind14: tool.InventItemKind;
                        kind14 = item18.kind;
                        switch (kind14) {
                            case Weapon(enumParam1778):
                                var23 = enumParam1778;
                            case Active(enumParam1779):
                                var23 = enumParam1779;
                            case Talisman(enumParam1780):
                                var23 = enumParam1780;
                            case BagItem(enumParam1781):
                                var23 = enumParam1781;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1782):
                                var23 = enumParam1782;
                            case PreciousLoot(enumParam1783):
                                var23 = enumParam1783;
                            case Meta(enumParam1784):
                                var23 = enumParam1784;
                            case Perk(enumParam1785):
                                var23 = enumParam1785;
                            case Skin(enumParam1786):
                                var23 = enumParam1786;
                            case Head(enumParam1787):
                                var23 = enumParam1787;
                            case Aspect(enumParam1788):
                                var23 = enumParam1788;
                            case BossRushStatueUnlock(enumParam1789):
                                var23 = enumParam1789;
                        }
                        var byId13: haxe.ds.StringMap<Dynamic>;
                        byId13 = dataItem13.byId;
                        item18._itemData = dataItem13.byId.get(var23);
                    }
                    var1577 = item18._itemData;
                }
                var props13: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props13 = var1577.props;
                var propsPower3: Dynamic;
                propsPower3 = var1577.props.power3;
                var tier5: Int;
                tier5 = this.tier;
                atk = tool.atk.AttackUtils.createFromHero(owner20, propsPower3, this.tier);
                var owner21: Entity;
                owner21 = this.owner;
                var b: en.bu.CounteredBullet;
                b = new en.bu.CounteredBullet(this.owner, e1, atk, ang, 1.0, 4361932);
                b.init();
                var bPierceCount: Int;
                bPierceCount = b.pierceCount;
                var var1609: Int;
                var1609 = b.pierceCount + 1;
                b.pierceCount = var1609;
                e1.destroy();
            }
        }
        FlashLight.create(this.owner._level, this.owner.get_shootX(), this.owner.get_shootY(), 826611, 48.0, 0.8, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_denialwave.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getCLID(): Int {
        return Shockwave.__clid;
    }
}
