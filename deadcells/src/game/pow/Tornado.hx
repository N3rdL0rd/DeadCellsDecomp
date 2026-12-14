// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;

class Tornado extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Tornado);

    public var dir: Int;
    public var dx: Float;
    public var curX: Float;
    public var curY: Float;
    public var onGround: Bool;
    public var speed: Float;
    public var tickRate: Float;
    public var sharknado: Bool;
    public var area: tool.Area;

    public function new(e: Entity, i: tool.InventItem) {
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var17: String = "";
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        this.sharknado = false;
        super(e, i);
        this.onGround = true;
        var owner2: Entity = this.owner;
        this.curX = (owner2.cx + owner2.xr) * 24.0;
        var owner3: Entity = this.owner;
        this.curY = (owner3.cy + owner3.yr) * 24.0;
        this.dir = this.owner.dir;
        this.dx = 0.0;
        if (this.item == null) {
            var12 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam115):
                        var17 = enumParam115;
                    case Active(enumParam116):
                        var17 = enumParam116;
                    case Talisman(enumParam117):
                        var17 = enumParam117;
                    case BagItem(enumParam118):
                        var17 = enumParam118;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam119):
                        var17 = enumParam119;
                    case PreciousLoot(enumParam120):
                        var17 = enumParam120;
                    case Meta(enumParam121):
                        var17 = enumParam121;
                    case Perk(enumParam122):
                        var17 = enumParam122;
                    case Skin(enumParam123):
                        var17 = enumParam123;
                    case Head(enumParam124):
                        var17 = enumParam124;
                    case Aspect(enumParam125):
                        var17 = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        var17 = enumParam126;
                }
                item3._itemData = dataItem.byId.get(var17);
            }
            var12 = item3._itemData;
        }
        super.setDurationS(cast(var12.props.duration, Float));
        if (this.item == null) {
            var22 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam127):
                        var17 = enumParam127;
                    case Active(enumParam128):
                        var17 = enumParam128;
                    case Talisman(enumParam129):
                        var17 = enumParam129;
                    case BagItem(enumParam130):
                        var17 = enumParam130;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam131):
                        var17 = enumParam131;
                    case PreciousLoot(enumParam132):
                        var17 = enumParam132;
                    case Meta(enumParam133):
                        var17 = enumParam133;
                    case Perk(enumParam134):
                        var17 = enumParam134;
                    case Skin(enumParam135):
                        var17 = enumParam135;
                    case Head(enumParam136):
                        var17 = enumParam136;
                    case Aspect(enumParam137):
                        var17 = enumParam137;
                    case BossRushStatueUnlock(enumParam138):
                        var17 = enumParam138;
                }
                item4._itemData = dataItem2.byId.get(var17);
            }
            var22 = item4._itemData;
        }
        var propsSpeed: Null<Float> = var22.props.speed;
        this.speed = cast(propsSpeed, Float);
        if (this.item == null) {
            var23 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam139):
                        var17 = enumParam139;
                    case Active(enumParam140):
                        var17 = enumParam140;
                    case Talisman(enumParam141):
                        var17 = enumParam141;
                    case BagItem(enumParam142):
                        var17 = enumParam142;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam143):
                        var17 = enumParam143;
                    case PreciousLoot(enumParam144):
                        var17 = enumParam144;
                    case Meta(enumParam145):
                        var17 = enumParam145;
                    case Perk(enumParam146):
                        var17 = enumParam146;
                    case Skin(enumParam147):
                        var17 = enumParam147;
                    case Head(enumParam148):
                        var17 = enumParam148;
                    case Aspect(enumParam149):
                        var17 = enumParam149;
                    case BossRushStatueUnlock(enumParam150):
                        var17 = enumParam150;
                }
                item5._itemData = dataItem3.byId.get(var17);
            }
            var23 = item5._itemData;
        }
        this.tickRate = cast(var23.props.tick, Float);
        if (this.item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickRate *= 0.5;
        }
    }

    public function updateSoundPosition(c: hxd.snd.Channel): Void {
        var s: hxd.snd.effect.Spatialization = (cast c.getEffect(hxd.snd.effect.Spatialization) : hxd.snd.effect.Spatialization);
        s.position.x = this.curX / 24.0;
        s.position.y = this.curY / 24.0;
    }

    public override function postUpdate(): Void {
        var var10: Bool;
        var var15: Bool;
        var var78: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var fx2: Fx;
        var curX2: Float;
        var curY2: Float;
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var28: String = "";
        var var117: Float;
        var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var fx3: Fx;
        var curX3: Float;
        var curY3: Float;
        var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var180: Float;
        var var182: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var39: Bool;
        var var224: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var map2: LevelMap;
        var var249: Int;
        var var256: Int;
        var var42: Bool;
        var cd4: tool.Cooldown;
        var var320: Float;
        var var45: Bool;
        var var328: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var348: Bool;
        var hero: en.Hero;
        var sharkW: tool.Cooldown.Weapon;
        var i: Int;
        var var370: Int;
        super.postUpdate();
        var viewport2: Viewport = this.owner._level.viewport;
        var var54: Float = this.curX - viewport2.x;
        if (((viewport2.wid >> 1) + 200 : Float) >= (var54 < 0.0 ? -var54 : var54)) {
            var var62: Float = this.curY - viewport2.y;
            var10 = (var62 < 0.0 ? -var62 : var62) <= ((viewport2.hei >> 1) + 200 : Float);
        } else {
            var10 = false;
        }
        if (var10) {
            var cd2: tool.Cooldown = this.cd;
            var var72: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1937768448)) {
                var15 = true;
            } else {
                var78 = Math.ffloor(var72 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1937768448);
                if (get2 == null || var78 >= get2.frames || !false) {
                    if (var78 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var78;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1937768448, var78);
                            cd2.fastCheck.set(-1937768448, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            if (!var15) {
                if (this.sharknado) {
                    fx2 = this.owner._level.fx;
                    curX2 = this.curX;
                    curY2 = this.curY;
                    if (this.item == null) {
                        var23 = null;
                    } else {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam373):
                                    var28 = enumParam373;
                                case Active(enumParam374):
                                    var28 = enumParam374;
                                case Talisman(enumParam375):
                                    var28 = enumParam375;
                                case BagItem(enumParam376):
                                    var28 = enumParam376;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam377):
                                    var28 = enumParam377;
                                case PreciousLoot(enumParam378):
                                    var28 = enumParam378;
                                case Meta(enumParam379):
                                    var28 = enumParam379;
                                case Perk(enumParam380):
                                    var28 = enumParam380;
                                case Skin(enumParam381):
                                    var28 = enumParam381;
                                case Head(enumParam382):
                                    var28 = enumParam382;
                                case Aspect(enumParam383):
                                    var28 = enumParam383;
                                case BossRushStatueUnlock(enumParam384):
                                    var28 = enumParam384;
                            }
                            item3._itemData = dataItem.byId.get(var28);
                        }
                        var23 = item3._itemData;
                    }
                    var117 = 24.0 * cast(var23.props.width, Float);
                    if (this.item == null) {
                        var33 = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam385):
                                    var28 = enumParam385;
                                case Active(enumParam386):
                                    var28 = enumParam386;
                                case Talisman(enumParam387):
                                    var28 = enumParam387;
                                case BagItem(enumParam388):
                                    var28 = enumParam388;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam389):
                                    var28 = enumParam389;
                                case PreciousLoot(enumParam390):
                                    var28 = enumParam390;
                                case Meta(enumParam391):
                                    var28 = enumParam391;
                                case Perk(enumParam392):
                                    var28 = enumParam392;
                                case Skin(enumParam393):
                                    var28 = enumParam393;
                                case Head(enumParam394):
                                    var28 = enumParam394;
                                case Aspect(enumParam395):
                                    var28 = enumParam395;
                                case BossRushStatueUnlock(enumParam396):
                                    var28 = enumParam396;
                            }
                            item4._itemData = dataItem2.byId.get(var28);
                        }
                        var33 = item4._itemData;
                    }
                    fx2.tornado(curX2, curY2, var117, 24.0 * cast(var33.props.height, Float), this.dx, 3594456, 3048661);
                } else {
                    fx3 = this.owner._level.fx;
                    curX3 = this.curX;
                    curY3 = this.curY;
                    if (this.item == null) {
                        var153 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam397):
                                    var28 = enumParam397;
                                case Active(enumParam398):
                                    var28 = enumParam398;
                                case Talisman(enumParam399):
                                    var28 = enumParam399;
                                case BagItem(enumParam400):
                                    var28 = enumParam400;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam401):
                                    var28 = enumParam401;
                                case PreciousLoot(enumParam402):
                                    var28 = enumParam402;
                                case Meta(enumParam403):
                                    var28 = enumParam403;
                                case Perk(enumParam404):
                                    var28 = enumParam404;
                                case Skin(enumParam405):
                                    var28 = enumParam405;
                                case Head(enumParam406):
                                    var28 = enumParam406;
                                case Aspect(enumParam407):
                                    var28 = enumParam407;
                                case BossRushStatueUnlock(enumParam408):
                                    var28 = enumParam408;
                            }
                            item5._itemData = dataItem3.byId.get(var28);
                        }
                        var153 = item5._itemData;
                    }
                    var180 = 24.0 * cast(var153.props.width, Float);
                    if (this.item == null) {
                        var182 = null;
                    } else {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item6.kind;
                            switch (kind5) {
                                case Weapon(enumParam409):
                                    var28 = enumParam409;
                                case Active(enumParam410):
                                    var28 = enumParam410;
                                case Talisman(enumParam411):
                                    var28 = enumParam411;
                                case BagItem(enumParam412):
                                    var28 = enumParam412;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam413):
                                    var28 = enumParam413;
                                case PreciousLoot(enumParam414):
                                    var28 = enumParam414;
                                case Meta(enumParam415):
                                    var28 = enumParam415;
                                case Perk(enumParam416):
                                    var28 = enumParam416;
                                case Skin(enumParam417):
                                    var28 = enumParam417;
                                case Head(enumParam418):
                                    var28 = enumParam418;
                                case Aspect(enumParam419):
                                    var28 = enumParam419;
                                case BossRushStatueUnlock(enumParam420):
                                    var28 = enumParam420;
                            }
                            item6._itemData = dataItem4.byId.get(var28);
                        }
                        var182 = item6._itemData;
                    }
                    fx3.tornado(curX3, curY3, var180, 24.0 * cast(var182.props.height, Float), this.dx, 12075813, 8078903);
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var216: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(-1935671296)) {
                var39 = true;
            } else {
                var224 = Math.ffloor(var216 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(-1935671296);
                if (get3 == null || var224 >= get3.frames || !false) {
                    if (var224 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var224;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1935671296, var224);
                            cd3.fastCheck.set(-1935671296, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var39 = false;
            }
            if (!var39) {
                map2 = this.owner._level.map;
                var249 = Std.int(this.curX / 24.0);
                var256 = Std.int((this.curY - 5.0) / 24.0) - 2;
                var42 = map2.getGroundY(var249, var256) - var256 <= 4;
            } else {
                var42 = false;
            }
            if (var42) {
                if (this.sharknado) {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 3594456, 3279611);
                } else {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 14179133, 10377799);
                }
            }
            if (this.sharknado && !this.cd.fastCheck.exists(-1933574144)) {
                cd4 = this.cd;
                var320 = 0.7 * this.cd.baseFps;
                if (cd4.fastCheck.exists(-1931476992)) {
                    var45 = true;
                } else {
                    var328 = Math.ffloor(var320 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(-1931476992);
                    if (get4 == null || var328 >= get4.frames || !false) {
                        if (var328 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var328;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-1931476992, var328);
                                cd4.fastCheck.set(-1931476992, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var45 = false;
                }
                var348 = !var45;
            } else {
                var348 = false;
            }
            if (var348) {
                hero = (cast this.owner : en.Hero);
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    i = 0;
                    var370 = Std.int((1.0 - (1.0 - this.cd._getRatio(241172480))) * cast((cast Data.truelle.byId.get("SharkTornado") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0[1], Float)) + 1;
                    while (i < var370) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        var var4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var10: String = "";
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        super.preUpdate();
        if (this.area == null) {
            if (this.item == null) {
                var4 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam84):
                            var10 = enumParam84;
                        case Active(enumParam85):
                            var10 = enumParam85;
                        case Talisman(enumParam86):
                            var10 = enumParam86;
                        case BagItem(enumParam87):
                            var10 = enumParam87;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam88):
                            var10 = enumParam88;
                        case PreciousLoot(enumParam89):
                            var10 = enumParam89;
                        case Meta(enumParam90):
                            var10 = enumParam90;
                        case Perk(enumParam91):
                            var10 = enumParam91;
                        case Skin(enumParam92):
                            var10 = enumParam92;
                        case Head(enumParam93):
                            var10 = enumParam93;
                        case Aspect(enumParam94):
                            var10 = enumParam94;
                        case BossRushStatueUnlock(enumParam95):
                            var10 = enumParam95;
                    }
                    item3._itemData = dataItem.byId.get(var10);
                }
                var4 = item3._itemData;
            }
            var var49: Float = cast(var4.props.width, Float) * 24.0;
            if (this.item == null) {
                var17 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam96):
                            var10 = enumParam96;
                        case Active(enumParam97):
                            var10 = enumParam97;
                        case Talisman(enumParam98):
                            var10 = enumParam98;
                        case BagItem(enumParam99):
                            var10 = enumParam99;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam100):
                            var10 = enumParam100;
                        case PreciousLoot(enumParam101):
                            var10 = enumParam101;
                        case Meta(enumParam102):
                            var10 = enumParam102;
                        case Perk(enumParam103):
                            var10 = enumParam103;
                        case Skin(enumParam104):
                            var10 = enumParam104;
                        case Head(enumParam105):
                            var10 = enumParam105;
                        case Aspect(enumParam106):
                            var10 = enumParam106;
                        case BossRushStatueUnlock(enumParam107):
                            var10 = enumParam107;
                    }
                    item4._itemData = dataItem2.byId.get(var10);
                }
                var17 = item4._itemData;
            }
            this.area = new tool.Area(var49, cast(var17.props.height, Float) * 24.0);
            var sfx: Event = this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_tornado.wav", hxd.res.Sound) : hxd.res.Sound), this.curX, this.curY, 0.4, null, null);
            sfx.holdWhile(() -> !this.destroyed, true, 0.2, this.updateSoundPosition);
        }
    }

    public override function fixedUpdate(): Void {
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var var35: Bool;
        var var217: Int;
        var map4: LevelMap;
        var var228: Int;
        var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var258: Int;
        var var266: Int;
        var var47: Bool;
        var map5: LevelMap;
        var var291: Int;
        var var293: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var322: Int;
        var var330: Int;
        var var49: Bool;
        var map6: LevelMap;
        var var356: Int;
        var var358: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var387: Int;
        var var393: Int;
        var var410: Bool;
        var map7: LevelMap;
        var var420: Int;
        var var422: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var451: Int;
        var var457: Int;
        var var50: Bool;
        var map8: LevelMap;
        var var485: Int;
        var var493: Int;
        var var511: Bool;
        var map9: LevelMap;
        var var523: Int;
        var var531: Int;
        var var549: Bool;
        var var562: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var area2: tool.Area;
        var var611: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var618: Float;
        var relativeTo2: Entity;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var628: Float;
        var eRadius: Float;
        var var630: Float;
        var widPx2: Float;
        var var642: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var649: Float;
        var relativeTo5: Entity;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var660: Float;
        var eRadius2: Float;
        var var662: Float;
        var widPx3: Float;
        var var672: Bool;
        var var674: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var689: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var702: Float;
        var hei2: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var713: Float;
        var eHei: Float;
        var var717: Float;
        var eHei2: Float;
        var var721: Float;
        var widPx4: Float;
        var var733: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var749: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var762: Float;
        var hei3: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var773: Float;
        var eHei3: Float;
        var var777: Float;
        var eHei4: Float;
        var var781: Float;
        var widPx5: Float;
        var var607: Bool;
        var var793: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var800: Float;
        var relativeTo15: Entity;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var811: Float;
        var eRadius3: Float;
        var var813: Float;
        var widPx6: Float;
        var var819: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var826: Float;
        var relativeTo17: Entity;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var var837: Float;
        var eRadius4: Float;
        var var839: Float;
        var widPx7: Float;
        var var844: Bool;
        var var846: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var862: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var875: Float;
        var hei4: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var886: Float;
        var eHei5: Float;
        var var890: Float;
        var eHei6: Float;
        var var894: Float;
        var heiPx2: Float;
        var var900: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var916: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var929: Float;
        var hei5: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr4: Float;
        var var940: Float;
        var eHei7: Float;
        var var944: Float;
        var eHei8: Float;
        var var948: Float;
        var heiPx3: Float;
        var var956: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var961: Float;
        var relativeTo27: Entity;
        var var972: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var986: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var1000: Float;
        var hei6: Float;
        var eCx9: Int;
        var eCx10: Float;
        var eXr5: Float;
        var var1014: Float;
        var eCy9: Int;
        var eCy10: Float;
        var eYr5: Float;
        var var1020: Float;
        var eHei9: Float;
        var var1024: Float;
        var widPx8: Float;
        var var1037: Float;
        var eRadius5: Float;
        var var1039: Float;
        var widPx9: Float;
        var var1041: Float;
        var eRadius6: Float;
        var var1052: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var1057: Float;
        var relativeTo33: Entity;
        var eCx11: Int;
        var eCx12: Float;
        var eXr6: Float;
        var var1071: Float;
        var widPx10: Float;
        var var1075: Float;
        var eRadius7: Float;
        var var1082: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var1087: Float;
        var relativeTo35: Entity;
        var eCx13: Int;
        var eCx14: Float;
        var eXr7: Float;
        var var1099: Float;
        var widPx11: Float;
        var var1105: Float;
        var eRadius8: Float;
        var var1110: Bool;
        var var1113: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var1127: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var1141: Float;
        var hei7: Float;
        var eCy11: Int;
        var eCy12: Float;
        var eYr6: Float;
        var var1155: Float;
        var eHei10: Float;
        var var1159: Float;
        var heiPx4: Float;
        var var1163: Float;
        var eRadius9: Float;
        var var1170: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var1184: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var1198: Float;
        var hei8: Float;
        var eCy13: Int;
        var eCy14: Float;
        var eYr7: Float;
        var var1212: Float;
        var eHei11: Float;
        var var1216: Float;
        var heiPx5: Float;
        var var1220: Float;
        var eRadius10: Float;
        var owner4: Entity;
        var hero: en.Hero;
        var var1230: en.bu.Shark;
        var heroWeaponsManager: tool.hero.HeroWeaponsManager;
        var sharkW: tool.Cooldown.Weapon;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var1237: Float;
        var var1239: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: Dynamic;
        var var70: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var i: Int;
        var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get3: Dynamic;
        var var72: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var value02: Dynamic;
        var dyn: Dynamic;
        var var1265: Int;
        var var1275: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var e1: tool.Team.TeamIterator;
        var var1301: tool.Team;
        var e3: Entity;
        var owner3: Entity;
        var e3CanBeHitBy: Bool;
        var area3: tool.Area;
        var var1314: Float;
        var relativeTo44: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var1321: Float;
        var relativeTo45: Entity;
        var e3Cx: Int;
        var e3Cx2: Float;
        var e3Xr: Float;
        var var1332: Float;
        var e3Radius: Float;
        var var1334: Float;
        var widPx12: Float;
        var var1346: Float;
        var relativeTo46: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1353: Float;
        var relativeTo47: Entity;
        var e3Cx3: Int;
        var e3Cx4: Float;
        var e3Xr2: Float;
        var var1364: Float;
        var e3Radius2: Float;
        var var1366: Float;
        var widPx13: Float;
        var var1378: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var1394: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1407: Float;
        var hei9: Float;
        var e3Cy: Int;
        var e3Cy2: Float;
        var e3Yr: Float;
        var var1418: Float;
        var e3Hei: Float;
        var var1422: Float;
        var e3Hei2: Float;
        var var1426: Float;
        var widPx14: Float;
        var var79: Bool;
        var var1438: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1454: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1467: Float;
        var hei10: Float;
        var e3Cy3: Int;
        var e3Cy4: Float;
        var e3Yr2: Float;
        var var1478: Float;
        var e3Hei3: Float;
        var var1482: Float;
        var e3Hei4: Float;
        var var1486: Float;
        var widPx15: Float;
        var var1311: Bool;
        var var1500: Float;
        var relativeTo56: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var1507: Float;
        var relativeTo57: Entity;
        var e3Cx5: Int;
        var e3Cx6: Float;
        var e3Xr3: Float;
        var var1518: Float;
        var e3Radius3: Float;
        var var1520: Float;
        var widPx16: Float;
        var var1526: Float;
        var relativeTo58: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var1533: Float;
        var relativeTo59: Entity;
        var e3Cx7: Int;
        var e3Cx8: Float;
        var e3Xr4: Float;
        var var1544: Float;
        var e3Radius4: Float;
        var var1546: Float;
        var widPx17: Float;
        var var1552: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1568: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1581: Float;
        var hei11: Float;
        var e3Cy5: Int;
        var e3Cy6: Float;
        var e3Yr3: Float;
        var var1592: Float;
        var e3Hei5: Float;
        var var1596: Float;
        var e3Hei6: Float;
        var var1600: Float;
        var heiPx6: Float;
        var var1605: Bool;
        var var1607: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1623: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1636: Float;
        var hei12: Float;
        var e3Cy7: Int;
        var e3Cy8: Float;
        var e3Yr4: Float;
        var var1647: Float;
        var e3Hei7: Float;
        var var1651: Float;
        var e3Hei8: Float;
        var var1655: Float;
        var heiPx7: Float;
        var var1665: Float;
        var relativeTo68: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1670: Float;
        var relativeTo69: Entity;
        var var1681: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1695: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1709: Float;
        var hei13: Float;
        var e3Cx9: Int;
        var e3Cx10: Float;
        var e3Xr5: Float;
        var var1723: Float;
        var e3Cy9: Int;
        var e3Cy10: Float;
        var e3Yr5: Float;
        var var1729: Float;
        var e3Hei9: Float;
        var var1733: Float;
        var widPx18: Float;
        var var1747: Float;
        var e3Radius5: Float;
        var var1749: Float;
        var widPx19: Float;
        var var1751: Float;
        var e3Radius6: Float;
        var var1762: Float;
        var relativeTo74: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1767: Float;
        var relativeTo75: Entity;
        var e3Cx11: Int;
        var e3Cx12: Float;
        var e3Xr6: Float;
        var var1781: Float;
        var widPx20: Float;
        var var1785: Float;
        var e3Radius7: Float;
        var var1792: Float;
        var relativeTo76: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1797: Float;
        var relativeTo77: Entity;
        var e3Cx13: Int;
        var e3Cx14: Float;
        var e3Xr7: Float;
        var var1809: Float;
        var widPx21: Float;
        var var1815: Float;
        var e3Radius8: Float;
        var var1822: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1836: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1850: Float;
        var hei14: Float;
        var e3Cy11: Int;
        var e3Cy12: Float;
        var e3Yr6: Float;
        var var1864: Float;
        var e3Hei10: Float;
        var var1868: Float;
        var heiPx8: Float;
        var var1872: Float;
        var e3Radius9: Float;
        var var1877: Bool;
        var var1880: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1894: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1908: Float;
        var hei15: Float;
        var e3Cy13: Int;
        var e3Cy14: Float;
        var e3Yr7: Float;
        var var1922: Float;
        var e3Hei11: Float;
        var var1926: Float;
        var heiPx9: Float;
        var var1930: Float;
        var e3Radius10: Float;
        var curX2: Float;
        var var1941: Int;
        var curY2: Float;
        var owner6: Entity;
        var item9: tool.InventItem;
        var var1953: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps: Dynamic;
        var var1979: Float;
        var typeof2: Type.ValueType;
        var var2098: String;
        var var90: Array<Float>;
        var var1997: Float;
        var var2006: Float;
        var seed2: Float;
        var var2011: Float;
        var var2024: Float;
        var typeof3: Type.ValueType;
        var var92: Type.ValueType;
        var var2037: Float;
        var var2055: Float;
        var var2071: Float;
        var seed3: Float;
        var var2079: Float;
        var var93: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var a: tool.atk.AttackData;
        var dx3: Float;
        var var2138: Float;
        var dir2: Int;
        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var var2163: Float;
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsBump: Float;
        var random2: Float;
        var var2184: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var area4: tool.Area;
        var var2226: Float;
        var relativeTo86: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var2233: Float;
        var relativeTo87: Entity;
        var eCx15: Int;
        var eCx16: Float;
        var eXr8: Float;
        var var2244: Float;
        var eRadius11: Float;
        var var2246: Float;
        var widPx22: Float;
        var var2258: Float;
        var relativeTo88: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var2265: Float;
        var relativeTo89: Entity;
        var eCx17: Int;
        var eCx18: Float;
        var eXr9: Float;
        var var2276: Float;
        var eRadius12: Float;
        var var2278: Float;
        var widPx23: Float;
        var var2289: Bool;
        var var2291: Float;
        var relativeTo90: Entity;
        var relativeTo91: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var2307: Float;
        var relativeTo92: Entity;
        var relativeTo93: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var2320: Float;
        var hei16: Float;
        var eCy15: Int;
        var eCy16: Float;
        var eYr8: Float;
        var var2331: Float;
        var eHei12: Float;
        var var2335: Float;
        var eHei13: Float;
        var var2339: Float;
        var widPx24: Float;
        var var2350: Bool;
        var var2352: Float;
        var relativeTo94: Entity;
        var relativeTo95: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var2368: Float;
        var relativeTo96: Entity;
        var relativeTo97: Entity;
        var cy64: Int;
        var cy65: Float;
        var yr33: Float;
        var var2381: Float;
        var hei17: Float;
        var eCy17: Int;
        var eCy18: Float;
        var eYr9: Float;
        var var2392: Float;
        var eHei14: Float;
        var var2396: Float;
        var eHei15: Float;
        var var2400: Float;
        var widPx25: Float;
        var var2224: Bool;
        var var2414: Float;
        var relativeTo98: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var2421: Float;
        var relativeTo99: Entity;
        var eCx19: Int;
        var eCx20: Float;
        var eXr10: Float;
        var var2432: Float;
        var eRadius13: Float;
        var var2434: Float;
        var widPx26: Float;
        var var2440: Float;
        var relativeTo100: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var2447: Float;
        var relativeTo101: Entity;
        var eCx21: Int;
        var eCx22: Float;
        var eXr11: Float;
        var var2458: Float;
        var eRadius14: Float;
        var var2460: Float;
        var widPx27: Float;
        var var2465: Bool;
        var var2467: Float;
        var relativeTo102: Entity;
        var relativeTo103: Entity;
        var cy66: Int;
        var cy67: Float;
        var yr34: Float;
        var var2483: Float;
        var relativeTo104: Entity;
        var relativeTo105: Entity;
        var cy68: Int;
        var cy69: Float;
        var yr35: Float;
        var var2496: Float;
        var hei18: Float;
        var eCy19: Int;
        var eCy20: Float;
        var eYr10: Float;
        var var2507: Float;
        var eHei16: Float;
        var var2511: Float;
        var eHei17: Float;
        var var2515: Float;
        var heiPx10: Float;
        var var2520: Bool;
        var var2522: Float;
        var relativeTo106: Entity;
        var relativeTo107: Entity;
        var cy70: Int;
        var cy71: Float;
        var yr36: Float;
        var var2538: Float;
        var relativeTo108: Entity;
        var relativeTo109: Entity;
        var cy72: Int;
        var cy73: Float;
        var yr37: Float;
        var var2551: Float;
        var hei19: Float;
        var eCy21: Int;
        var eCy22: Float;
        var eYr11: Float;
        var var2562: Float;
        var eHei18: Float;
        var var2566: Float;
        var eHei19: Float;
        var var2570: Float;
        var heiPx11: Float;
        var var2579: Float;
        var relativeTo110: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var2584: Float;
        var relativeTo111: Entity;
        var var2595: Float;
        var relativeTo112: Entity;
        var relativeTo113: Entity;
        var cy74: Int;
        var cy75: Float;
        var yr38: Float;
        var var2609: Float;
        var relativeTo114: Entity;
        var relativeTo115: Entity;
        var cy76: Int;
        var cy77: Float;
        var yr39: Float;
        var var2623: Float;
        var hei20: Float;
        var eCx23: Int;
        var eCx24: Float;
        var eXr12: Float;
        var var2637: Float;
        var eCy23: Int;
        var eCy24: Float;
        var eYr12: Float;
        var var2643: Float;
        var eHei20: Float;
        var var2647: Float;
        var widPx28: Float;
        var var2661: Float;
        var eRadius15: Float;
        var var2663: Float;
        var widPx29: Float;
        var var2665: Float;
        var eRadius16: Float;
        var var2675: Float;
        var relativeTo116: Entity;
        var cx40: Int;
        var cx41: Float;
        var xr21: Float;
        var var2680: Float;
        var relativeTo117: Entity;
        var eCx25: Int;
        var eCx26: Float;
        var eXr13: Float;
        var var2694: Float;
        var widPx30: Float;
        var var2698: Float;
        var eRadius17: Float;
        var var2705: Float;
        var relativeTo118: Entity;
        var cx42: Int;
        var cx43: Float;
        var xr22: Float;
        var var2710: Float;
        var relativeTo119: Entity;
        var eCx27: Int;
        var eCx28: Float;
        var eXr14: Float;
        var var2722: Float;
        var widPx31: Float;
        var var2728: Float;
        var eRadius18: Float;
        var var2733: Bool;
        var var2736: Float;
        var relativeTo120: Entity;
        var relativeTo121: Entity;
        var cy78: Int;
        var cy79: Float;
        var yr40: Float;
        var var2750: Float;
        var relativeTo122: Entity;
        var relativeTo123: Entity;
        var cy80: Int;
        var cy81: Float;
        var yr41: Float;
        var var2764: Float;
        var hei21: Float;
        var eCy25: Int;
        var eCy26: Float;
        var eYr13: Float;
        var var2778: Float;
        var eHei21: Float;
        var var2782: Float;
        var heiPx12: Float;
        var var2786: Float;
        var eRadius19: Float;
        var var2791: Bool;
        var var2794: Float;
        var relativeTo124: Entity;
        var relativeTo125: Entity;
        var cy82: Int;
        var cy83: Float;
        var yr42: Float;
        var var2808: Float;
        var relativeTo126: Entity;
        var relativeTo127: Entity;
        var cy84: Int;
        var cy85: Float;
        var yr43: Float;
        var var2822: Float;
        var hei22: Float;
        var eCy27: Int;
        var eCy28: Float;
        var eYr14: Float;
        var var2836: Float;
        var eHei22: Float;
        var var2840: Float;
        var heiPx13: Float;
        var var2844: Float;
        var eRadius20: Float;
        var area5: tool.Area;
        var var2869: Float;
        var relativeTo128: Entity;
        var cx44: Int;
        var cx45: Float;
        var xr23: Float;
        var var2876: Float;
        var relativeTo129: Entity;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var2887: Float;
        var e2Radius: Float;
        var var2889: Float;
        var widPx32: Float;
        var var2901: Float;
        var relativeTo130: Entity;
        var cx46: Int;
        var cx47: Float;
        var xr24: Float;
        var var2908: Float;
        var relativeTo131: Entity;
        var e2Cx3: Int;
        var e2Cx4: Float;
        var e2Xr2: Float;
        var var2919: Float;
        var e2Radius2: Float;
        var var2921: Float;
        var widPx33: Float;
        var var2932: Bool;
        var var2934: Float;
        var relativeTo132: Entity;
        var relativeTo133: Entity;
        var cy86: Int;
        var cy87: Float;
        var yr44: Float;
        var var2950: Float;
        var relativeTo134: Entity;
        var relativeTo135: Entity;
        var cy88: Int;
        var cy89: Float;
        var yr45: Float;
        var var2963: Float;
        var hei23: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var2974: Float;
        var e2Hei: Float;
        var var2978: Float;
        var e2Hei2: Float;
        var var2982: Float;
        var widPx34: Float;
        var var2993: Bool;
        var var2995: Float;
        var relativeTo136: Entity;
        var relativeTo137: Entity;
        var cy90: Int;
        var cy91: Float;
        var yr46: Float;
        var var3011: Float;
        var relativeTo138: Entity;
        var relativeTo139: Entity;
        var cy92: Int;
        var cy93: Float;
        var yr47: Float;
        var var3024: Float;
        var hei24: Float;
        var e2Cy3: Int;
        var e2Cy4: Float;
        var e2Yr2: Float;
        var var3035: Float;
        var e2Hei3: Float;
        var var3039: Float;
        var e2Hei4: Float;
        var var3043: Float;
        var widPx35: Float;
        var var2867: Bool;
        var var3057: Float;
        var relativeTo140: Entity;
        var cx48: Int;
        var cx49: Float;
        var xr25: Float;
        var var3064: Float;
        var relativeTo141: Entity;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr3: Float;
        var var3075: Float;
        var e2Radius3: Float;
        var var3077: Float;
        var widPx36: Float;
        var var3083: Float;
        var relativeTo142: Entity;
        var cx50: Int;
        var cx51: Float;
        var xr26: Float;
        var var3090: Float;
        var relativeTo143: Entity;
        var e2Cx7: Int;
        var e2Cx8: Float;
        var e2Xr4: Float;
        var var3101: Float;
        var e2Radius4: Float;
        var var3103: Float;
        var widPx37: Float;
        var var3108: Bool;
        var var3110: Float;
        var relativeTo144: Entity;
        var relativeTo145: Entity;
        var cy94: Int;
        var cy95: Float;
        var yr48: Float;
        var var3126: Float;
        var relativeTo146: Entity;
        var relativeTo147: Entity;
        var cy96: Int;
        var cy97: Float;
        var yr49: Float;
        var var3139: Float;
        var hei25: Float;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr3: Float;
        var var3150: Float;
        var e2Hei5: Float;
        var var3154: Float;
        var e2Hei6: Float;
        var var3158: Float;
        var heiPx14: Float;
        var var3163: Bool;
        var var3165: Float;
        var relativeTo148: Entity;
        var relativeTo149: Entity;
        var cy98: Int;
        var cy99: Float;
        var yr50: Float;
        var var3181: Float;
        var relativeTo150: Entity;
        var relativeTo151: Entity;
        var cy100: Int;
        var cy101: Float;
        var yr51: Float;
        var var3194: Float;
        var hei26: Float;
        var e2Cy7: Int;
        var e2Cy8: Float;
        var e2Yr4: Float;
        var var3205: Float;
        var e2Hei7: Float;
        var var3209: Float;
        var e2Hei8: Float;
        var var3213: Float;
        var heiPx15: Float;
        var var3222: Float;
        var relativeTo152: Entity;
        var cx52: Int;
        var cx53: Float;
        var xr27: Float;
        var var3227: Float;
        var relativeTo153: Entity;
        var var3238: Float;
        var relativeTo154: Entity;
        var relativeTo155: Entity;
        var cy102: Int;
        var cy103: Float;
        var yr52: Float;
        var var3252: Float;
        var relativeTo156: Entity;
        var relativeTo157: Entity;
        var cy104: Int;
        var cy105: Float;
        var yr53: Float;
        var var3266: Float;
        var hei27: Float;
        var e2Cx9: Int;
        var e2Cx10: Float;
        var e2Xr5: Float;
        var var3280: Float;
        var e2Cy9: Int;
        var e2Cy10: Float;
        var e2Yr5: Float;
        var var3286: Float;
        var e2Hei9: Float;
        var var3290: Float;
        var widPx38: Float;
        var var3304: Float;
        var e2Radius5: Float;
        var var3306: Float;
        var widPx39: Float;
        var var3309: Float;
        var e2Radius6: Float;
        var var3319: Float;
        var relativeTo158: Entity;
        var cx54: Int;
        var cx55: Float;
        var xr28: Float;
        var var3324: Float;
        var relativeTo159: Entity;
        var e2Cx11: Int;
        var e2Cx12: Float;
        var e2Xr6: Float;
        var var3338: Float;
        var widPx40: Float;
        var var3342: Float;
        var e2Radius7: Float;
        var var3349: Float;
        var relativeTo160: Entity;
        var cx56: Int;
        var cx57: Float;
        var xr29: Float;
        var var3354: Float;
        var relativeTo161: Entity;
        var e2Cx13: Int;
        var e2Cx14: Float;
        var e2Xr7: Float;
        var var3366: Float;
        var widPx41: Float;
        var var3372: Float;
        var e2Radius8: Float;
        var var3377: Bool;
        var var3380: Float;
        var relativeTo162: Entity;
        var relativeTo163: Entity;
        var cy106: Int;
        var cy107: Float;
        var yr54: Float;
        var var3394: Float;
        var relativeTo164: Entity;
        var relativeTo165: Entity;
        var cy108: Int;
        var cy109: Float;
        var yr55: Float;
        var var3408: Float;
        var hei28: Float;
        var e2Cy11: Int;
        var e2Cy12: Float;
        var e2Yr6: Float;
        var var3422: Float;
        var e2Hei10: Float;
        var var3426: Float;
        var heiPx16: Float;
        var var3430: Float;
        var e2Radius9: Float;
        var var3435: Bool;
        var var3438: Float;
        var relativeTo166: Entity;
        var relativeTo167: Entity;
        var cy110: Int;
        var cy111: Float;
        var yr56: Float;
        var var3452: Float;
        var relativeTo168: Entity;
        var relativeTo169: Entity;
        var cy112: Int;
        var cy113: Float;
        var yr57: Float;
        var var3466: Float;
        var hei29: Float;
        var e2Cy13: Int;
        var e2Cy14: Float;
        var e2Yr7: Float;
        var var3480: Float;
        var e2Hei11: Float;
        var var3484: Float;
        var heiPx17: Float;
        var var3488: Float;
        var e2Radius10: Float;
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var var101: Float = Std.int(this.curX / 24.0);
        var var107: Float = Std.int((this.curY - 5.0) / 24.0) - 2;
        var var109: Float = owner2.cx + owner2.xr;
        var var115: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei;
        var var117: Float = var101 + 0.5;
        var var124: Float = Math.sqrt((var109 - var117) * (var109 - var117) + (var115 - (var107 + 0.5)) * (var115 - (var107 + 0.5)));
        if (this.item == null) {
            var19 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam3504):
                        var25 = enumParam3504;
                    case Active(enumParam3505):
                        var25 = enumParam3505;
                    case Talisman(enumParam3506):
                        var25 = enumParam3506;
                    case BagItem(enumParam3507):
                        var25 = enumParam3507;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam3508):
                        var25 = enumParam3508;
                    case PreciousLoot(enumParam3509):
                        var25 = enumParam3509;
                    case Meta(enumParam3510):
                        var25 = enumParam3510;
                    case Perk(enumParam3511):
                        var25 = enumParam3511;
                    case Skin(enumParam3512):
                        var25 = enumParam3512;
                    case Head(enumParam3513):
                        var25 = enumParam3513;
                    case Aspect(enumParam3514):
                        var25 = enumParam3514;
                    case BossRushStatueUnlock(enumParam3515):
                        var25 = enumParam3515;
                }
                item3._itemData = dataItem.byId.get(var25);
            }
            var19 = item3._itemData;
        }
        if (cast(var19.props.width, Float) * 0.5 >= var124) {
            (cast this.owner : en.Hero).pushScarf(Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        }
        var map2: LevelMap = this.owner._level.map;
        var var158: Int = Std.int(this.curX / 24.0);
        var var165: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
        if (var158 >= 0 && var158 < map2.wid && var165 >= 0 && var165 < map2.hei) {
            var35 = map2.collisions[var158 + var165 * map2.wid] & 1 != 0;
        } else {
            var35 = true;
        }
        if (!var35) {
            this.onGround = false;
        }
        if (!this.onGround) {
            this.curY += 10.0;
            var map3: LevelMap = this.owner._level.map;
            var var187: Int = Std.int(this.curX / 24.0);
            var var192: Int = Std.int((this.curY - 5.0) / 24.0);
            if (var187 < 0 || var187 >= map3.wid || var192 < 0 || var192 >= map3.hei || map3.collisions[var187 + var192 * map3.wid] & 1 != 0) {
                this.onGround = true;
                var217 = Std.int((this.curY - 5.0) / 24.0) * 24 - 1;
                this.curY = var217;
            }
        }
        if (this.onGround) {
            if (this.dir == 1) {
                map4 = this.owner._level.map;
                var228 = Std.int(this.curX / 24.0);
                if (this.item == null) {
                    var46 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam3516):
                                var25 = enumParam3516;
                            case Active(enumParam3517):
                                var25 = enumParam3517;
                            case Talisman(enumParam3518):
                                var25 = enumParam3518;
                            case BagItem(enumParam3519):
                                var25 = enumParam3519;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam3520):
                                var25 = enumParam3520;
                            case PreciousLoot(enumParam3521):
                                var25 = enumParam3521;
                            case Meta(enumParam3522):
                                var25 = enumParam3522;
                            case Perk(enumParam3523):
                                var25 = enumParam3523;
                            case Skin(enumParam3524):
                                var25 = enumParam3524;
                            case Head(enumParam3525):
                                var25 = enumParam3525;
                            case Aspect(enumParam3526):
                                var25 = enumParam3526;
                            case BossRushStatueUnlock(enumParam3527):
                                var25 = enumParam3527;
                        }
                        item4._itemData = dataItem2.byId.get(var25);
                    }
                    var46 = item4._itemData;
                }
                var258 = var228 + Std.int(cast(var46.props.width, Float) * 0.5);
                var266 = Std.int((this.curY - 5.0) / 24.0) + -1;
                var47 = var258 < 0 || var258 >= map4.wid || var266 < 0 || var266 >= map4.hei || map4.collisions[var258 + var266 * map4.wid] & 1 != 0;
            } else {
                var47 = false;
            }
            if (var47) {
                this.dir = -1;
            } else {
                if (this.dir == -1) {
                    map5 = this.owner._level.map;
                    var291 = Std.int(this.curX / 24.0);
                    if (this.item == null) {
                        var293 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam3528):
                                    var25 = enumParam3528;
                                case Active(enumParam3529):
                                    var25 = enumParam3529;
                                case Talisman(enumParam3530):
                                    var25 = enumParam3530;
                                case BagItem(enumParam3531):
                                    var25 = enumParam3531;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3532):
                                    var25 = enumParam3532;
                                case PreciousLoot(enumParam3533):
                                    var25 = enumParam3533;
                                case Meta(enumParam3534):
                                    var25 = enumParam3534;
                                case Perk(enumParam3535):
                                    var25 = enumParam3535;
                                case Skin(enumParam3536):
                                    var25 = enumParam3536;
                                case Head(enumParam3537):
                                    var25 = enumParam3537;
                                case Aspect(enumParam3538):
                                    var25 = enumParam3538;
                                case BossRushStatueUnlock(enumParam3539):
                                    var25 = enumParam3539;
                            }
                            item5._itemData = dataItem3.byId.get(var25);
                        }
                        var293 = item5._itemData;
                    }
                    var322 = var291 - Std.int(cast(var293.props.width, Float) * 0.5);
                    var330 = Std.int((this.curY - 5.0) / 24.0) + -1;
                    var49 = var322 < 0 || var322 >= map5.wid || var330 < 0 || var330 >= map5.hei || map5.collisions[var322 + var330 * map5.wid] & 1 != 0;
                } else {
                    var49 = false;
                }
                if (var49) {
                    this.dir = 1;
                }
            }
            if (this.dir == 1) {
                map6 = this.owner._level.map;
                var356 = Std.int(this.curX / 24.0);
                if (this.item == null) {
                    var358 = null;
                } else {
                    item6 = this.item;
                    if (item6._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = item6.kind;
                        switch (kind5) {
                            case Weapon(enumParam3540):
                                var25 = enumParam3540;
                            case Active(enumParam3541):
                                var25 = enumParam3541;
                            case Talisman(enumParam3542):
                                var25 = enumParam3542;
                            case BagItem(enumParam3543):
                                var25 = enumParam3543;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam3544):
                                var25 = enumParam3544;
                            case PreciousLoot(enumParam3545):
                                var25 = enumParam3545;
                            case Meta(enumParam3546):
                                var25 = enumParam3546;
                            case Perk(enumParam3547):
                                var25 = enumParam3547;
                            case Skin(enumParam3548):
                                var25 = enumParam3548;
                            case Head(enumParam3549):
                                var25 = enumParam3549;
                            case Aspect(enumParam3550):
                                var25 = enumParam3550;
                            case BossRushStatueUnlock(enumParam3551):
                                var25 = enumParam3551;
                        }
                        item6._itemData = dataItem4.byId.get(var25);
                    }
                    var358 = item6._itemData;
                }
                var387 = var356 + Std.int(cast(var358.props.width, Float) * 0.5);
                var393 = Std.int((this.curY - 5.0) / 24.0);
                var410 = var387 < 0 || var387 >= map6.wid || var393 < 0 || var393 >= map6.hei || map6.collisions[var387 + var393 * map6.wid] & 1 != 0;
            } else {
                var410 = false;
            }
            if (var410) {
                this.dir = -1;
            } else {
                if (this.dir == -1) {
                    map7 = this.owner._level.map;
                    var420 = Std.int(this.curX / 24.0);
                    if (this.item == null) {
                        var422 = null;
                    } else {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item7.kind;
                            switch (kind6) {
                                case Weapon(enumParam3552):
                                    var25 = enumParam3552;
                                case Active(enumParam3553):
                                    var25 = enumParam3553;
                                case Talisman(enumParam3554):
                                    var25 = enumParam3554;
                                case BagItem(enumParam3555):
                                    var25 = enumParam3555;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3556):
                                    var25 = enumParam3556;
                                case PreciousLoot(enumParam3557):
                                    var25 = enumParam3557;
                                case Meta(enumParam3558):
                                    var25 = enumParam3558;
                                case Perk(enumParam3559):
                                    var25 = enumParam3559;
                                case Skin(enumParam3560):
                                    var25 = enumParam3560;
                                case Head(enumParam3561):
                                    var25 = enumParam3561;
                                case Aspect(enumParam3562):
                                    var25 = enumParam3562;
                                case BossRushStatueUnlock(enumParam3563):
                                    var25 = enumParam3563;
                            }
                            item7._itemData = dataItem5.byId.get(var25);
                        }
                        var422 = item7._itemData;
                    }
                    var451 = var420 - Std.int(cast(var422.props.width, Float) * 0.5);
                    var457 = Std.int((this.curY - 5.0) / 24.0);
                    var50 = var451 < 0 || var451 >= map7.wid || var457 < 0 || var457 >= map7.hei || map7.collisions[var451 + var457 * map7.wid] & 1 != 0;
                } else {
                    var50 = false;
                }
                if (var50) {
                    this.dir = 1;
                }
            }
            if (this.dir == 1) {
                map8 = this.owner._level.map;
                var485 = Std.int(this.curX / 24.0) + this.dir;
                var493 = Std.int((this.curY - 5.0) / 24.0) + 1;
                var511 = !(var485 < 0 || var485 >= map8.wid || var493 < 0 || var493 >= map8.hei || map8.collisions[var485 + var493 * map8.wid] & 1 != 0);
            } else {
                var511 = false;
            }
            if (var511) {
                this.dir = -1;
            }
            if (this.dir == -1) {
                map9 = this.owner._level.map;
                var523 = Std.int(this.curX / 24.0) + this.dir;
                var531 = Std.int((this.curY - 5.0) / 24.0) + 1;
                var549 = !(var523 < 0 || var523 >= map9.wid || var531 < 0 || var531 >= map9.hei || map9.collisions[var523 + var531 * map9.wid] & 1 != 0);
            } else {
                var549 = false;
            }
            if (var549) {
                this.dir = 1;
            }
            this.dx += this.dir * this.speed;
            this.curX += this.dx;
            var dx2: Float = this.dx;
            if (this.item == null) {
                var562 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam3564):
                            var25 = enumParam3564;
                        case Active(enumParam3565):
                            var25 = enumParam3565;
                        case Talisman(enumParam3566):
                            var25 = enumParam3566;
                        case BagItem(enumParam3567):
                            var25 = enumParam3567;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam3568):
                            var25 = enumParam3568;
                        case PreciousLoot(enumParam3569):
                            var25 = enumParam3569;
                        case Meta(enumParam3570):
                            var25 = enumParam3570;
                        case Perk(enumParam3571):
                            var25 = enumParam3571;
                        case Skin(enumParam3572):
                            var25 = enumParam3572;
                        case Head(enumParam3573):
                            var25 = enumParam3573;
                        case Aspect(enumParam3574):
                            var25 = enumParam3574;
                        case BossRushStatueUnlock(enumParam3575):
                            var25 = enumParam3575;
                    }
                    item8._itemData = dataItem6.byId.get(var25);
                }
                var562 = item8._itemData;
            }
            this.dx = dx2 * cast(var562.props.frict, Float);
            this.area.setAbsolutePos(this.curX, this.curY - this.area.heiPx * 0.5);
        }
        var e: en.Bullet = null;
        for (e_it in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e = e_it;
            area2 = this.area;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var611 = area2.x;
                        } else {
                            relativeTo3 = area2.relativeTo;
                            cx2 = relativeTo3.cx;
                            cx3 = relativeTo3.cx;
                            xr2 = relativeTo3.xr;
                            var618 = (cx3 + relativeTo3.xr) * 24.0;
                            relativeTo2 = area2.relativeTo;
                            var611 = var618 + area2.x * area2.relativeTo.dir;
                        }
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var628 = (eCx2 + e.xr) * 24.0;
                        eRadius = e.radius;
                        var630 = var628 - e.radius;
                        widPx2 = area2.widPx;
                        if (var611 >= var630 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area2.relativeTo == null) {
                                var642 = area2.x;
                            } else {
                                relativeTo4 = area2.relativeTo;
                                cx4 = relativeTo4.cx;
                                cx5 = relativeTo4.cx;
                                xr3 = relativeTo4.xr;
                                var649 = (cx5 + relativeTo4.xr) * 24.0;
                                relativeTo5 = area2.relativeTo;
                                var642 = var649 + area2.x * area2.relativeTo.dir;
                            }
                            eCx3 = e.cx;
                            eCx4 = e.cx;
                            eXr2 = e.xr;
                            var660 = (eCx4 + e.xr) * 24.0;
                            eRadius2 = e.radius;
                            var662 = var660 + e.radius;
                            widPx3 = area2.widPx;
                            var672 = var642 < var662 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var672 = false;
                        }
                        if (var672) {
                            if (area2.relativeTo == null) {
                                var674 = area2.y;
                            } else {
                                relativeTo6 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo7 = area2.relativeTo;
                                    cy2 = relativeTo7.cy;
                                    cy3 = relativeTo7.cy;
                                    yr2 = relativeTo7.yr;
                                    var689 = (cy3 + relativeTo7.yr) * 24.0;
                                    relativeTo8 = area2.relativeTo;
                                    var674 = var689 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo9 = area2.relativeTo;
                                    cy4 = relativeTo9.cy;
                                    cy5 = relativeTo9.cy;
                                    yr3 = relativeTo9.yr;
                                    var702 = (cy5 + relativeTo9.yr) * 24.0;
                                    hei2 = relativeTo9.hei;
                                    var674 = var702 - relativeTo9.hei * 0.5 + area2.y;
                                }
                            }
                            eCy = e.cy;
                            eCy2 = e.cy;
                            eYr = e.yr;
                            var713 = (eCy2 + e.yr) * 24.0;
                            eHei = e.hei;
                            var717 = var713 - e.hei * 0.5;
                            eHei2 = e.hei;
                            var721 = var717 - e.hei * 0.5;
                            widPx4 = area2.widPx;
                            var50 = var674 >= var721 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            if (area2.relativeTo == null) {
                                var733 = area2.y;
                            } else {
                                relativeTo10 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo11 = area2.relativeTo;
                                    cy6 = relativeTo11.cy;
                                    cy7 = relativeTo11.cy;
                                    yr4 = relativeTo11.yr;
                                    var749 = (cy7 + relativeTo11.yr) * 24.0;
                                    relativeTo12 = area2.relativeTo;
                                    var733 = var749 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo13 = area2.relativeTo;
                                    cy8 = relativeTo13.cy;
                                    cy9 = relativeTo13.cy;
                                    yr5 = relativeTo13.yr;
                                    var762 = (cy9 + relativeTo13.yr) * 24.0;
                                    hei3 = relativeTo13.hei;
                                    var733 = var762 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            eCy3 = e.cy;
                            eCy4 = e.cy;
                            eYr2 = e.yr;
                            var773 = (eCy4 + e.yr) * 24.0;
                            eHei3 = e.hei;
                            var777 = var773 - e.hei * 0.5;
                            eHei4 = e.hei;
                            var781 = var777 + e.hei * 0.5;
                            widPx5 = area2.widPx;
                            var50 = var733 < var781 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    } else {
                        if (area2.relativeTo == null) {
                            var793 = area2.x;
                        } else {
                            relativeTo14 = area2.relativeTo;
                            cx6 = relativeTo14.cx;
                            cx7 = relativeTo14.cx;
                            xr4 = relativeTo14.xr;
                            var800 = (cx7 + relativeTo14.xr) * 24.0;
                            relativeTo15 = area2.relativeTo;
                            var793 = var800 + area2.x * area2.relativeTo.dir;
                        }
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr3 = e.xr;
                        var811 = (eCx6 + e.xr) * 24.0;
                        eRadius3 = e.radius;
                        var813 = var811 - e.radius;
                        widPx6 = area2.widPx;
                        if (var793 >= var813 - area2.widPx * 0.5) {
                            if (area2.relativeTo == null) {
                                var819 = area2.x;
                            } else {
                                relativeTo16 = area2.relativeTo;
                                cx8 = relativeTo16.cx;
                                cx9 = relativeTo16.cx;
                                xr5 = relativeTo16.xr;
                                var826 = (cx9 + relativeTo16.xr) * 24.0;
                                relativeTo17 = area2.relativeTo;
                                var819 = var826 + area2.x * area2.relativeTo.dir;
                            }
                            eCx7 = e.cx;
                            eCx8 = e.cx;
                            eXr4 = e.xr;
                            var837 = (eCx8 + e.xr) * 24.0;
                            eRadius4 = e.radius;
                            var839 = var837 + e.radius;
                            widPx7 = area2.widPx;
                            var844 = var819 < var839 + area2.widPx * 0.5;
                        } else {
                            var844 = false;
                        }
                        if (var844) {
                            if (area2.relativeTo == null) {
                                var846 = area2.y;
                            } else {
                                relativeTo18 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area2.relativeTo;
                                    cy10 = relativeTo19.cy;
                                    cy11 = relativeTo19.cy;
                                    yr6 = relativeTo19.yr;
                                    var862 = (cy11 + relativeTo19.yr) * 24.0;
                                    relativeTo20 = area2.relativeTo;
                                    var846 = var862 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo21 = area2.relativeTo;
                                    cy12 = relativeTo21.cy;
                                    cy13 = relativeTo21.cy;
                                    yr7 = relativeTo21.yr;
                                    var875 = (cy13 + relativeTo21.yr) * 24.0;
                                    hei4 = relativeTo21.hei;
                                    var846 = var875 - relativeTo21.hei * 0.5 + area2.y;
                                }
                            }
                            eCy5 = e.cy;
                            eCy6 = e.cy;
                            eYr3 = e.yr;
                            var886 = (eCy6 + e.yr) * 24.0;
                            eHei5 = e.hei;
                            var890 = var886 - e.hei * 0.5;
                            eHei6 = e.hei;
                            var894 = var890 - e.hei * 0.5;
                            heiPx2 = area2.heiPx;
                            var50 = var846 >= var894 - area2.heiPx * 0.5;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            if (area2.relativeTo == null) {
                                var900 = area2.y;
                            } else {
                                relativeTo22 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo23 = area2.relativeTo;
                                    cy14 = relativeTo23.cy;
                                    cy15 = relativeTo23.cy;
                                    yr8 = relativeTo23.yr;
                                    var916 = (cy15 + relativeTo23.yr) * 24.0;
                                    relativeTo24 = area2.relativeTo;
                                    var900 = var916 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo25 = area2.relativeTo;
                                    cy16 = relativeTo25.cy;
                                    cy17 = relativeTo25.cy;
                                    yr9 = relativeTo25.yr;
                                    var929 = (cy17 + relativeTo25.yr) * 24.0;
                                    hei5 = relativeTo25.hei;
                                    var900 = var929 - relativeTo25.hei * 0.5 + area2.y;
                                }
                            }
                            eCy7 = e.cy;
                            eCy8 = e.cy;
                            eYr4 = e.yr;
                            var940 = (eCy8 + e.yr) * 24.0;
                            eHei7 = e.hei;
                            var944 = var940 - e.hei * 0.5;
                            eHei8 = e.hei;
                            var948 = var944 + e.hei * 0.5;
                            heiPx3 = area2.heiPx;
                            var50 = var900 < var948 + area2.heiPx * 0.5;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var956 = area2.x;
                        } else {
                            relativeTo26 = area2.relativeTo;
                            cx10 = relativeTo26.cx;
                            cx11 = relativeTo26.cx;
                            xr6 = relativeTo26.xr;
                            var961 = cx11 + relativeTo26.xr;
                            relativeTo27 = area2.relativeTo;
                            var956 = var961 * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (area2.relativeTo == null) {
                            var972 = area2.y;
                        } else {
                            relativeTo28 = area2.relativeTo;
                            if (area2.relativeTo.affects[0].length > 0) {
                                relativeTo29 = area2.relativeTo;
                                cy18 = relativeTo29.cy;
                                cy19 = relativeTo29.cy;
                                yr10 = relativeTo29.yr;
                                var986 = cy19 + relativeTo29.yr;
                                relativeTo30 = area2.relativeTo;
                                var972 = var986 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                relativeTo31 = area2.relativeTo;
                                cy20 = relativeTo31.cy;
                                cy21 = relativeTo31.cy;
                                yr11 = relativeTo31.yr;
                                var1000 = cy21 + relativeTo31.yr;
                                hei6 = relativeTo31.hei;
                                var972 = var1000 * 24.0 - relativeTo31.hei * 0.5 + area2.y;
                            }
                        }
                        eCx9 = e.cx;
                        eCx10 = e.cx;
                        eXr5 = e.xr;
                        var1014 = (eCx10 + e.xr) * 24.0;
                        eCy9 = e.cy;
                        eCy10 = e.cy;
                        eYr5 = e.yr;
                        var1020 = (eCy10 + e.yr) * 24.0;
                        eHei9 = e.hei;
                        var1024 = var1020 - e.hei * 0.5;
                        widPx8 = area2.widPx;
                        var1037 = area2.widPx / 24.0 * 24.0 * 0.5;
                        eRadius5 = e.radius;
                        var1039 = var1037 + e.radius;
                        widPx9 = area2.widPx;
                        var1041 = area2.widPx / 24.0;
                        eRadius6 = e.radius;
                        var607 = (var956 - var1014) * (var956 - var1014) + (var972 - var1024) * (var972 - var1024) <= var1039 * (var1041 * 24.0 * 0.5 + e.radius);
                    } else {
                        if (area2.relativeTo == null) {
                            var1052 = area2.x;
                        } else {
                            relativeTo32 = area2.relativeTo;
                            cx12 = relativeTo32.cx;
                            cx13 = relativeTo32.cx;
                            xr7 = relativeTo32.xr;
                            var1057 = cx13 + relativeTo32.xr;
                            relativeTo33 = area2.relativeTo;
                            var1052 = var1057 * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        eCx11 = e.cx;
                        eCx12 = e.cx;
                        eXr6 = e.xr;
                        var1071 = (eCx12 + e.xr) * 24.0;
                        widPx10 = area2.widPx;
                        var1075 = var1052 - area2.widPx * 0.5;
                        eRadius7 = e.radius;
                        if (var1071 >= var1075 - e.radius * 0.75) {
                            if (area2.relativeTo == null) {
                                var1082 = area2.x;
                            } else {
                                relativeTo34 = area2.relativeTo;
                                cx14 = relativeTo34.cx;
                                cx15 = relativeTo34.cx;
                                xr8 = relativeTo34.xr;
                                var1087 = cx15 + relativeTo34.xr;
                                relativeTo35 = area2.relativeTo;
                                var1082 = var1087 * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            eCx13 = e.cx;
                            eCx14 = e.cx;
                            eXr7 = e.xr;
                            var1099 = eCx14 + e.xr;
                            widPx11 = area2.widPx;
                            var1105 = var1082 + area2.widPx * 0.5;
                            eRadius8 = e.radius;
                            var1110 = var1099 * 24.0 < var1105 + e.radius * 0.75;
                        } else {
                            var1110 = false;
                        }
                        if (var1110) {
                            if (area2.relativeTo == null) {
                                var1113 = area2.y;
                            } else {
                                relativeTo36 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo37 = area2.relativeTo;
                                    cy22 = relativeTo37.cy;
                                    cy23 = relativeTo37.cy;
                                    yr12 = relativeTo37.yr;
                                    var1127 = cy23 + relativeTo37.yr;
                                    relativeTo38 = area2.relativeTo;
                                    var1113 = var1127 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo39 = area2.relativeTo;
                                    cy24 = relativeTo39.cy;
                                    cy25 = relativeTo39.cy;
                                    yr13 = relativeTo39.yr;
                                    var1141 = cy25 + relativeTo39.yr;
                                    hei7 = relativeTo39.hei;
                                    var1113 = var1141 * 24.0 - relativeTo39.hei * 0.5 + area2.y;
                                }
                            }
                            eCy11 = e.cy;
                            eCy12 = e.cy;
                            eYr6 = e.yr;
                            var1155 = (eCy12 + e.yr) * 24.0;
                            eHei10 = e.hei;
                            var1159 = var1155 - e.hei * 0.5;
                            heiPx4 = area2.heiPx;
                            var1163 = var1113 - area2.heiPx * 0.5;
                            eRadius9 = e.radius;
                            var50 = var1159 >= var1163 - e.radius * 0.75;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            if (area2.relativeTo == null) {
                                var1170 = area2.y;
                            } else {
                                relativeTo40 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo41 = area2.relativeTo;
                                    cy26 = relativeTo41.cy;
                                    cy27 = relativeTo41.cy;
                                    yr14 = relativeTo41.yr;
                                    var1184 = cy27 + relativeTo41.yr;
                                    relativeTo42 = area2.relativeTo;
                                    var1170 = var1184 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo43 = area2.relativeTo;
                                    cy28 = relativeTo43.cy;
                                    cy29 = relativeTo43.cy;
                                    yr15 = relativeTo43.yr;
                                    var1198 = cy29 + relativeTo43.yr;
                                    hei8 = relativeTo43.hei;
                                    var1170 = var1198 * 24.0 - relativeTo43.hei * 0.5 + area2.y;
                                }
                            }
                            eCy13 = e.cy;
                            eCy14 = e.cy;
                            eYr7 = e.yr;
                            var1212 = (eCy14 + e.yr) * 24.0;
                            eHei11 = e.hei;
                            var1216 = var1212 - e.hei * 0.5;
                            heiPx5 = area2.heiPx;
                            var1220 = var1170 + area2.heiPx * 0.5;
                            eRadius10 = e.radius;
                            var50 = var1216 < var1220 + e.radius * 0.75;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    }
                }
            } else {
                var607 = false;
            }
            if (var607 && Std.is(e, en.bu.Shark) && (cast e : en.bu.Shark).sharknadoed == false) {
                this.sharknado = true;
                owner4 = this.owner;
                hero = (cast this.owner : en.Hero);
                var1230 = (cast e : en.bu.Shark);
                var1230.sharknadoed = true;
                heroWeaponsManager = hero.weaponsManager;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    var1237 = Math.ffloor(0.8 * this.cd.baseFps * 1000.0);
                    var1239 = var1237 / 1000.0;
                    fastCheck2 = cd2.fastCheck;
                    get2 = cd2.fastCheck.get(-1933574144);
                    var70 = get2;
                    if (var70 == null || var1239 >= var70.frames || !false) {
                        if (var1239 <= 0.0 && var70 != null) {
                            if (var70 != null) {
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var70);
                                var70.frames = 0.0;
                                cd2.fastCheck.remove(var70.k);
                            }
                        } else {
                            if (var70 != null) {
                                var70.frames = var1239;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1933574144, var1239);
                                fastCheck3 = cd2.fastCheck;
                                cd2.fastCheck.set(-1933574144, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    i = 0;
                    dataTruelle = Data.truelle;
                    byId2 = dataTruelle.byId;
                    get3 = dataTruelle.byId.get("SharkTornado");
                    var72 = get3;
                    value02 = var72.value0;
                    dyn = var72.value0[0];
                    var1265 = cast(dyn, Int);
                    while (i < var1265) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var1271: Float = this.tickRate * this.cd.baseFps;
        if (cd4.fastCheck.exists(1463812096)) {
            var1275 = true;
        } else {
            var var1280: Float = Math.ffloor(var1271 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1463812096);
            if (get4 == null || var1280 >= get4.frames || !false) {
                if (var1280 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var1280;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1463812096, var1280);
                        cd4.fastCheck.set(1463812096, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            var1275 = false;
        }
        if (!var1275) {
            var owner5: Entity = this.owner;
            if (owner5._team == null) {
                e1 = null;
            } else {
                var1301 = owner5._team;
                e1 = var1301.opponentsIterator.reset(var1301);
            }
            while (e1.hasNext()) {
                e3 = e1.next();
                owner3 = this.owner;
                e3CanBeHitBy = e3.canBeHitBy(this.owner);
                if (e3CanBeHitBy) {
                    area3 = this.area;
                    if (e3.life > 0 && !e3.destroyed) {
                        if (e3.useRectHitbox) {
                            if (area3.isCircle) {
                                if (area3.relativeTo == null) {
                                    var1314 = area3.x;
                                } else {
                                    relativeTo44 = area3.relativeTo;
                                    cx16 = relativeTo44.cx;
                                    cx17 = relativeTo44.cx;
                                    xr9 = relativeTo44.xr;
                                    var1321 = (cx17 + relativeTo44.xr) * 24.0;
                                    relativeTo45 = area3.relativeTo;
                                    var1314 = var1321 + area3.x * area3.relativeTo.dir;
                                }
                                e3Cx = e3.cx;
                                e3Cx2 = e3.cx;
                                e3Xr = e3.xr;
                                var1332 = (e3Cx2 + e3.xr) * 24.0;
                                e3Radius = e3.radius;
                                var1334 = var1332 - e3.radius;
                                widPx12 = area3.widPx;
                                if (var1314 >= var1334 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (area3.relativeTo == null) {
                                        var1346 = area3.x;
                                    } else {
                                        relativeTo46 = area3.relativeTo;
                                        cx18 = relativeTo46.cx;
                                        cx19 = relativeTo46.cx;
                                        xr10 = relativeTo46.xr;
                                        var1353 = (cx19 + relativeTo46.xr) * 24.0;
                                        relativeTo47 = area3.relativeTo;
                                        var1346 = var1353 + area3.x * area3.relativeTo.dir;
                                    }
                                    e3Cx3 = e3.cx;
                                    e3Cx4 = e3.cx;
                                    e3Xr2 = e3.xr;
                                    var1364 = (e3Cx4 + e3.xr) * 24.0;
                                    e3Radius2 = e3.radius;
                                    var1366 = var1364 + e3.radius;
                                    widPx13 = area3.widPx;
                                    var50 = var1346 < var1366 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var50 = false;
                                }
                                if (var50) {
                                    if (area3.relativeTo == null) {
                                        var1378 = area3.y;
                                    } else {
                                        relativeTo48 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo49 = area3.relativeTo;
                                            cy30 = relativeTo49.cy;
                                            cy31 = relativeTo49.cy;
                                            yr16 = relativeTo49.yr;
                                            var1394 = (cy31 + relativeTo49.yr) * 24.0;
                                            relativeTo50 = area3.relativeTo;
                                            var1378 = var1394 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo51 = area3.relativeTo;
                                            cy32 = relativeTo51.cy;
                                            cy33 = relativeTo51.cy;
                                            yr17 = relativeTo51.yr;
                                            var1407 = (cy33 + relativeTo51.yr) * 24.0;
                                            hei9 = relativeTo51.hei;
                                            var1378 = var1407 - relativeTo51.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy = e3.cy;
                                    e3Cy2 = e3.cy;
                                    e3Yr = e3.yr;
                                    var1418 = (e3Cy2 + e3.yr) * 24.0;
                                    e3Hei = e3.hei;
                                    var1422 = var1418 - e3.hei * 0.5;
                                    e3Hei2 = e3.hei;
                                    var1426 = var1422 - e3.hei * 0.5;
                                    widPx14 = area3.widPx;
                                    var79 = var1378 >= var1426 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var79 = false;
                                }
                                if (var79) {
                                    if (area3.relativeTo == null) {
                                        var1438 = area3.y;
                                    } else {
                                        relativeTo52 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo53 = area3.relativeTo;
                                            cy34 = relativeTo53.cy;
                                            cy35 = relativeTo53.cy;
                                            yr18 = relativeTo53.yr;
                                            var1454 = (cy35 + relativeTo53.yr) * 24.0;
                                            relativeTo54 = area3.relativeTo;
                                            var1438 = var1454 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo55 = area3.relativeTo;
                                            cy36 = relativeTo55.cy;
                                            cy37 = relativeTo55.cy;
                                            yr19 = relativeTo55.yr;
                                            var1467 = (cy37 + relativeTo55.yr) * 24.0;
                                            hei10 = relativeTo55.hei;
                                            var1438 = var1467 - relativeTo55.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy3 = e3.cy;
                                    e3Cy4 = e3.cy;
                                    e3Yr2 = e3.yr;
                                    var1478 = (e3Cy4 + e3.yr) * 24.0;
                                    e3Hei3 = e3.hei;
                                    var1482 = var1478 - e3.hei * 0.5;
                                    e3Hei4 = e3.hei;
                                    var1486 = var1482 + e3.hei * 0.5;
                                    widPx15 = area3.widPx;
                                    var1311 = var1438 < var1486 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            } else {
                                if (area3.relativeTo == null) {
                                    var1500 = area3.x;
                                } else {
                                    relativeTo56 = area3.relativeTo;
                                    cx20 = relativeTo56.cx;
                                    cx21 = relativeTo56.cx;
                                    xr11 = relativeTo56.xr;
                                    var1507 = (cx21 + relativeTo56.xr) * 24.0;
                                    relativeTo57 = area3.relativeTo;
                                    var1500 = var1507 + area3.x * area3.relativeTo.dir;
                                }
                                e3Cx5 = e3.cx;
                                e3Cx6 = e3.cx;
                                e3Xr3 = e3.xr;
                                var1518 = (e3Cx6 + e3.xr) * 24.0;
                                e3Radius3 = e3.radius;
                                var1520 = var1518 - e3.radius;
                                widPx16 = area3.widPx;
                                if (var1500 >= var1520 - area3.widPx * 0.5) {
                                    if (area3.relativeTo == null) {
                                        var1526 = area3.x;
                                    } else {
                                        relativeTo58 = area3.relativeTo;
                                        cx22 = relativeTo58.cx;
                                        cx23 = relativeTo58.cx;
                                        xr12 = relativeTo58.xr;
                                        var1533 = (cx23 + relativeTo58.xr) * 24.0;
                                        relativeTo59 = area3.relativeTo;
                                        var1526 = var1533 + area3.x * area3.relativeTo.dir;
                                    }
                                    e3Cx7 = e3.cx;
                                    e3Cx8 = e3.cx;
                                    e3Xr4 = e3.xr;
                                    var1544 = (e3Cx8 + e3.xr) * 24.0;
                                    e3Radius4 = e3.radius;
                                    var1546 = var1544 + e3.radius;
                                    widPx17 = area3.widPx;
                                    var50 = var1526 < var1546 + area3.widPx * 0.5;
                                } else {
                                    var50 = false;
                                }
                                if (var50) {
                                    if (area3.relativeTo == null) {
                                        var1552 = area3.y;
                                    } else {
                                        relativeTo60 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo61 = area3.relativeTo;
                                            cy38 = relativeTo61.cy;
                                            cy39 = relativeTo61.cy;
                                            yr20 = relativeTo61.yr;
                                            var1568 = (cy39 + relativeTo61.yr) * 24.0;
                                            relativeTo62 = area3.relativeTo;
                                            var1552 = var1568 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo63 = area3.relativeTo;
                                            cy40 = relativeTo63.cy;
                                            cy41 = relativeTo63.cy;
                                            yr21 = relativeTo63.yr;
                                            var1581 = (cy41 + relativeTo63.yr) * 24.0;
                                            hei11 = relativeTo63.hei;
                                            var1552 = var1581 - relativeTo63.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy5 = e3.cy;
                                    e3Cy6 = e3.cy;
                                    e3Yr3 = e3.yr;
                                    var1592 = (e3Cy6 + e3.yr) * 24.0;
                                    e3Hei5 = e3.hei;
                                    var1596 = var1592 - e3.hei * 0.5;
                                    e3Hei6 = e3.hei;
                                    var1600 = var1596 - e3.hei * 0.5;
                                    heiPx6 = area3.heiPx;
                                    var1605 = var1552 >= var1600 - area3.heiPx * 0.5;
                                } else {
                                    var1605 = false;
                                }
                                if (var1605) {
                                    if (area3.relativeTo == null) {
                                        var1607 = area3.y;
                                    } else {
                                        relativeTo64 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo65 = area3.relativeTo;
                                            cy42 = relativeTo65.cy;
                                            cy43 = relativeTo65.cy;
                                            yr22 = relativeTo65.yr;
                                            var1623 = (cy43 + relativeTo65.yr) * 24.0;
                                            relativeTo66 = area3.relativeTo;
                                            var1607 = var1623 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo67 = area3.relativeTo;
                                            cy44 = relativeTo67.cy;
                                            cy45 = relativeTo67.cy;
                                            yr23 = relativeTo67.yr;
                                            var1636 = (cy45 + relativeTo67.yr) * 24.0;
                                            hei12 = relativeTo67.hei;
                                            var1607 = var1636 - relativeTo67.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy7 = e3.cy;
                                    e3Cy8 = e3.cy;
                                    e3Yr4 = e3.yr;
                                    var1647 = (e3Cy8 + e3.yr) * 24.0;
                                    e3Hei7 = e3.hei;
                                    var1651 = var1647 - e3.hei * 0.5;
                                    e3Hei8 = e3.hei;
                                    var1655 = var1651 + e3.hei * 0.5;
                                    heiPx7 = area3.heiPx;
                                    var1311 = var1607 < var1655 + area3.heiPx * 0.5;
                                } else {
                                    var1311 = false;
                                }
                            }
                        } else {
                            if (area3.isCircle) {
                                if (area3.relativeTo == null) {
                                    var1665 = area3.x;
                                } else {
                                    relativeTo68 = area3.relativeTo;
                                    cx24 = relativeTo68.cx;
                                    cx25 = relativeTo68.cx;
                                    xr13 = relativeTo68.xr;
                                    var1670 = cx25 + relativeTo68.xr;
                                    relativeTo69 = area3.relativeTo;
                                    var1665 = var1670 * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                if (area3.relativeTo == null) {
                                    var1681 = area3.y;
                                } else {
                                    relativeTo70 = area3.relativeTo;
                                    if (area3.relativeTo.affects[0].length > 0) {
                                        relativeTo71 = area3.relativeTo;
                                        cy46 = relativeTo71.cy;
                                        cy47 = relativeTo71.cy;
                                        yr24 = relativeTo71.yr;
                                        var1695 = cy47 + relativeTo71.yr;
                                        relativeTo72 = area3.relativeTo;
                                        var1681 = var1695 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                    } else {
                                        relativeTo73 = area3.relativeTo;
                                        cy48 = relativeTo73.cy;
                                        cy49 = relativeTo73.cy;
                                        yr25 = relativeTo73.yr;
                                        var1709 = cy49 + relativeTo73.yr;
                                        hei13 = relativeTo73.hei;
                                        var1681 = var1709 * 24.0 - relativeTo73.hei * 0.5 + area3.y;
                                    }
                                }
                                e3Cx9 = e3.cx;
                                e3Cx10 = e3.cx;
                                e3Xr5 = e3.xr;
                                var1723 = (e3Cx10 + e3.xr) * 24.0;
                                e3Cy9 = e3.cy;
                                e3Cy10 = e3.cy;
                                e3Yr5 = e3.yr;
                                var1729 = (e3Cy10 + e3.yr) * 24.0;
                                e3Hei9 = e3.hei;
                                var1733 = var1729 - e3.hei * 0.5;
                                widPx18 = area3.widPx;
                                var1747 = area3.widPx / 24.0 * 24.0 * 0.5;
                                e3Radius5 = e3.radius;
                                var1749 = var1747 + e3.radius;
                                widPx19 = area3.widPx;
                                var1751 = area3.widPx / 24.0;
                                e3Radius6 = e3.radius;
                                var1311 = (var1665 - var1723) * (var1665 - var1723) + (var1681 - var1733) * (var1681 - var1733) <= var1749 * (var1751 * 24.0 * 0.5 + e3.radius);
                            } else {
                                if (area3.relativeTo == null) {
                                    var1762 = area3.x;
                                } else {
                                    relativeTo74 = area3.relativeTo;
                                    cx26 = relativeTo74.cx;
                                    cx27 = relativeTo74.cx;
                                    xr14 = relativeTo74.xr;
                                    var1767 = cx27 + relativeTo74.xr;
                                    relativeTo75 = area3.relativeTo;
                                    var1762 = var1767 * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                e3Cx11 = e3.cx;
                                e3Cx12 = e3.cx;
                                e3Xr6 = e3.xr;
                                var1781 = (e3Cx12 + e3.xr) * 24.0;
                                widPx20 = area3.widPx;
                                var1785 = var1762 - area3.widPx * 0.5;
                                e3Radius7 = e3.radius;
                                if (var1781 >= var1785 - e3.radius * 0.75) {
                                    if (area3.relativeTo == null) {
                                        var1792 = area3.x;
                                    } else {
                                        relativeTo76 = area3.relativeTo;
                                        cx28 = relativeTo76.cx;
                                        cx29 = relativeTo76.cx;
                                        xr15 = relativeTo76.xr;
                                        var1797 = cx29 + relativeTo76.xr;
                                        relativeTo77 = area3.relativeTo;
                                        var1792 = var1797 * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    e3Cx13 = e3.cx;
                                    e3Cx14 = e3.cx;
                                    e3Xr7 = e3.xr;
                                    var1809 = e3Cx14 + e3.xr;
                                    widPx21 = area3.widPx;
                                    var1815 = var1792 + area3.widPx * 0.5;
                                    e3Radius8 = e3.radius;
                                    var50 = var1809 * 24.0 < var1815 + e3.radius * 0.75;
                                } else {
                                    var50 = false;
                                }
                                if (var50) {
                                    if (area3.relativeTo == null) {
                                        var1822 = area3.y;
                                    } else {
                                        relativeTo78 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo79 = area3.relativeTo;
                                            cy50 = relativeTo79.cy;
                                            cy51 = relativeTo79.cy;
                                            yr26 = relativeTo79.yr;
                                            var1836 = cy51 + relativeTo79.yr;
                                            relativeTo80 = area3.relativeTo;
                                            var1822 = var1836 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo81 = area3.relativeTo;
                                            cy52 = relativeTo81.cy;
                                            cy53 = relativeTo81.cy;
                                            yr27 = relativeTo81.yr;
                                            var1850 = cy53 + relativeTo81.yr;
                                            hei14 = relativeTo81.hei;
                                            var1822 = var1850 * 24.0 - relativeTo81.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy11 = e3.cy;
                                    e3Cy12 = e3.cy;
                                    e3Yr6 = e3.yr;
                                    var1864 = (e3Cy12 + e3.yr) * 24.0;
                                    e3Hei10 = e3.hei;
                                    var1868 = var1864 - e3.hei * 0.5;
                                    heiPx8 = area3.heiPx;
                                    var1872 = var1822 - area3.heiPx * 0.5;
                                    e3Radius9 = e3.radius;
                                    var1877 = var1868 >= var1872 - e3.radius * 0.75;
                                } else {
                                    var1877 = false;
                                }
                                if (var1877) {
                                    if (area3.relativeTo == null) {
                                        var1880 = area3.y;
                                    } else {
                                        relativeTo82 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            relativeTo83 = area3.relativeTo;
                                            cy54 = relativeTo83.cy;
                                            cy55 = relativeTo83.cy;
                                            yr28 = relativeTo83.yr;
                                            var1894 = cy55 + relativeTo83.yr;
                                            relativeTo84 = area3.relativeTo;
                                            var1880 = var1894 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            relativeTo85 = area3.relativeTo;
                                            cy56 = relativeTo85.cy;
                                            cy57 = relativeTo85.cy;
                                            yr29 = relativeTo85.yr;
                                            var1908 = cy57 + relativeTo85.yr;
                                            hei15 = relativeTo85.hei;
                                            var1880 = var1908 * 24.0 - relativeTo85.hei * 0.5 + area3.y;
                                        }
                                    }
                                    e3Cy13 = e3.cy;
                                    e3Cy14 = e3.cy;
                                    e3Yr7 = e3.yr;
                                    var1922 = (e3Cy14 + e3.yr) * 24.0;
                                    e3Hei11 = e3.hei;
                                    var1926 = var1922 - e3.hei * 0.5;
                                    heiPx9 = area3.heiPx;
                                    var1930 = var1880 + area3.heiPx * 0.5;
                                    e3Radius10 = e3.radius;
                                    var1311 = var1926 < var1930 + e3.radius * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            }
                        }
                    } else {
                        var1311 = false;
                    }
                } else {
                    var1311 = false;
                }
                if (var1311) {
                    curX2 = this.curX;
                    var1941 = Std.int(this.curX / 24.0);
                    curY2 = this.curY;
                    var50 = e3.sightCheckCase(var1941, Std.int((this.curY - 5.0) / 24.0) - 2, false, null);
                } else {
                    var50 = false;
                }
                if (var50) {
                    owner6 = this.owner;
                    item9 = this.item;
                    if (this.item == null) {
                        var1953 = null;
                    } else {
                        item10 = this.item;
                        if (item10._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = item10.kind;
                            switch (kind8) {
                                case Weapon(enumParam3576):
                                    var25 = enumParam3576;
                                case Active(enumParam3577):
                                    var25 = enumParam3577;
                                case Talisman(enumParam3578):
                                    var25 = enumParam3578;
                                case BagItem(enumParam3579):
                                    var25 = enumParam3579;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3580):
                                    var25 = enumParam3580;
                                case PreciousLoot(enumParam3581):
                                    var25 = enumParam3581;
                                case Meta(enumParam3582):
                                    var25 = enumParam3582;
                                case Perk(enumParam3583):
                                    var25 = enumParam3583;
                                case Skin(enumParam3584):
                                    var25 = enumParam3584;
                                case Head(enumParam3585):
                                    var25 = enumParam3585;
                                case Aspect(enumParam3586):
                                    var25 = enumParam3586;
                                case BossRushStatueUnlock(enumParam3587):
                                    var25 = enumParam3587;
                            }
                            byId3 = dataItem7.byId;
                            item10._itemData = dataItem7.byId.get(var25);
                        }
                        var1953 = item10._itemData;
                    }
                    props2 = var1953.props;
                    propsDps = var1953.props.dps;
                    var50 = false;
                    if (propsDps == null) {
                        var1979 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1979 = cast(propsDps, Float);
                            case TBool:
                                var1979 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var87):
                                if (var87 != hl.types.ArrayBase) {
                                    if (var87 != String) {
                                        var1979 = 0.0;
                                    } else {
                                        if (propsDps == null) {
                                            var2098 = null;
                                        } else {
                                            var2098 = Std.string(propsDps);
                                        }
                                        var25 = var2098.substr(1, 999);
                                        var1979 = cast(Std.parseInt("0x" + var25), Int);
                                    }
                                } else {
                                    var90 = propsDps;
                                    if (var90.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1997 = var90[0];
                                            if (null == null) {
                                                var2006 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed2 = null.seed;
                                                var2011 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var2011;
                                                var2006 = 0.9 + ((Std.int(var2011) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var2024 = var1997 * var2006;
                                            typeof3 = Type.typeof(var90[0]);
                                            var92 = Type.ValueType.TInt;
                                            if (typeof3 == var92) {
                                                var2037 = Std.int((var2024 > 0.0 ? var2024 + 0.5 : (var2024 < 0.0 ? var2024 - 0.5 : 0.0)));
                                            } else {
                                                var2037 = var2024;
                                            }
                                            var1979 = var2037;
                                        } else {
                                            var1979 = var90[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1979 = (var90[0] + var90[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var2055 = var90[0];
                                                var1979 = var2055 + Math.random() * (var90[1] - var2055);
                                            } else {
                                                var2071 = var90[0];
                                                seed3 = null.seed;
                                                var2079 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var2079;
                                                var1979 = var2071 + ((Std.int(var2079) & 1073741823) : Int) % 10007 / 10007.0 * (var90[1] - var2071);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1979 = 0.0;
                        }
                    }
                    if (this.item == null) {
                        var93 = null;
                    } else {
                        item11 = this.item;
                        if (item11._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = item11.kind;
                            switch (kind9) {
                                case Weapon(enumParam3588):
                                    var25 = enumParam3588;
                                case Active(enumParam3589):
                                    var25 = enumParam3589;
                                case Talisman(enumParam3590):
                                    var25 = enumParam3590;
                                case BagItem(enumParam3591):
                                    var25 = enumParam3591;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3592):
                                    var25 = enumParam3592;
                                case PreciousLoot(enumParam3593):
                                    var25 = enumParam3593;
                                case Meta(enumParam3594):
                                    var25 = enumParam3594;
                                case Perk(enumParam3595):
                                    var25 = enumParam3595;
                                case Skin(enumParam3596):
                                    var25 = enumParam3596;
                                case Head(enumParam3597):
                                    var25 = enumParam3597;
                                case Aspect(enumParam3598):
                                    var25 = enumParam3598;
                                case BossRushStatueUnlock(enumParam3599):
                                    var25 = enumParam3599;
                            }
                            byId4 = dataItem8.byId;
                            item11._itemData = dataItem8.byId.get(var25);
                        }
                        var93 = item11._itemData;
                    }
                    props3 = var93.props;
                    a = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, var1979 * cast(var93.props.tick, Float));
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e3);
                    if (a.isSuccess()) {
                        dx3 = this.dx;
                        var2138 = this.dx * 0.4;
                        this.dx = var2138;
                        dir2 = this.dir;
                        if (this.item == null) {
                            var95 = null;
                        } else {
                            item12 = this.item;
                            if (item12._itemData == null) {
                                dataItem9 = Data.item;
                                kind10 = item12.kind;
                                switch (kind10) {
                                    case Weapon(enumParam3600):
                                        var25 = enumParam3600;
                                    case Active(enumParam3601):
                                        var25 = enumParam3601;
                                    case Talisman(enumParam3602):
                                        var25 = enumParam3602;
                                    case BagItem(enumParam3603):
                                        var25 = enumParam3603;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam3604):
                                        var25 = enumParam3604;
                                    case PreciousLoot(enumParam3605):
                                        var25 = enumParam3605;
                                    case Meta(enumParam3606):
                                        var25 = enumParam3606;
                                    case Perk(enumParam3607):
                                        var25 = enumParam3607;
                                    case Skin(enumParam3608):
                                        var25 = enumParam3608;
                                    case Head(enumParam3609):
                                        var25 = enumParam3609;
                                    case Aspect(enumParam3610):
                                        var25 = enumParam3610;
                                    case BossRushStatueUnlock(enumParam3611):
                                        var25 = enumParam3611;
                                }
                                byId5 = dataItem9.byId;
                                item12._itemData = dataItem9.byId.get(var25);
                            }
                            var95 = item12._itemData;
                        }
                        var2163 = dir2;
                        props4 = var95.props;
                        propsBump = cast(var95.props.bump, Float);
                        random2 = Math.random();
                        e3.bump(var2163 * propsBump * (0.75 + random2 * 0.25), 0.0, null);
                    }
                }
            }
        }
        var cd5: tool.Cooldown = this.cd;
        var var2180: Float = this.tickRate * 2.0 * this.cd.baseFps;
        if (cd5.fastCheck.exists(-1929379840)) {
            var2184 = true;
        } else {
            var var2189: Float = Math.ffloor(var2180 * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(-1929379840);
            if (get5 == null || var2189 >= get5.frames || !false) {
                if (var2189 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var2189;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(-1929379840, var2189);
                        cd5.fastCheck.set(-1929379840, cdInst3);
                        cd5.cdList.push(cdInst3);
                    }
                }
            }
            var2184 = false;
        }
        if (!var2184) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                area4 = this.area;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area4.isCircle) {
                            if (area4.relativeTo == null) {
                                var2226 = area4.x;
                            } else {
                                relativeTo86 = area4.relativeTo;
                                cx30 = relativeTo86.cx;
                                cx31 = relativeTo86.cx;
                                xr16 = relativeTo86.xr;
                                var2233 = (cx31 + relativeTo86.xr) * 24.0;
                                relativeTo87 = area4.relativeTo;
                                var2226 = var2233 + area4.x * area4.relativeTo.dir;
                            }
                            eCx15 = e.cx;
                            eCx16 = e.cx;
                            eXr8 = e.xr;
                            var2244 = (eCx16 + e.xr) * 24.0;
                            eRadius11 = e.radius;
                            var2246 = var2244 - e.radius;
                            widPx22 = area4.widPx;
                            if (var2226 >= var2246 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area4.relativeTo == null) {
                                    var2258 = area4.x;
                                } else {
                                    relativeTo88 = area4.relativeTo;
                                    cx32 = relativeTo88.cx;
                                    cx33 = relativeTo88.cx;
                                    xr17 = relativeTo88.xr;
                                    var2265 = (cx33 + relativeTo88.xr) * 24.0;
                                    relativeTo89 = area4.relativeTo;
                                    var2258 = var2265 + area4.x * area4.relativeTo.dir;
                                }
                                eCx17 = e.cx;
                                eCx18 = e.cx;
                                eXr9 = e.xr;
                                var2276 = (eCx18 + e.xr) * 24.0;
                                eRadius12 = e.radius;
                                var2278 = var2276 + e.radius;
                                widPx23 = area4.widPx;
                                var2289 = var2258 < var2278 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2289 = false;
                            }
                            if (var2289) {
                                if (area4.relativeTo == null) {
                                    var2291 = area4.y;
                                } else {
                                    relativeTo90 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo91 = area4.relativeTo;
                                        cy58 = relativeTo91.cy;
                                        cy59 = relativeTo91.cy;
                                        yr30 = relativeTo91.yr;
                                        var2307 = (cy59 + relativeTo91.yr) * 24.0;
                                        relativeTo92 = area4.relativeTo;
                                        var2291 = var2307 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo93 = area4.relativeTo;
                                        cy60 = relativeTo93.cy;
                                        cy61 = relativeTo93.cy;
                                        yr31 = relativeTo93.yr;
                                        var2320 = (cy61 + relativeTo93.yr) * 24.0;
                                        hei16 = relativeTo93.hei;
                                        var2291 = var2320 - relativeTo93.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy15 = e.cy;
                                eCy16 = e.cy;
                                eYr8 = e.yr;
                                var2331 = (eCy16 + e.yr) * 24.0;
                                eHei12 = e.hei;
                                var2335 = var2331 - e.hei * 0.5;
                                eHei13 = e.hei;
                                var2339 = var2335 - e.hei * 0.5;
                                widPx24 = area4.widPx;
                                var2350 = var2291 >= var2339 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2350 = false;
                            }
                            if (var2350) {
                                if (area4.relativeTo == null) {
                                    var2352 = area4.y;
                                } else {
                                    relativeTo94 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo95 = area4.relativeTo;
                                        cy62 = relativeTo95.cy;
                                        cy63 = relativeTo95.cy;
                                        yr32 = relativeTo95.yr;
                                        var2368 = (cy63 + relativeTo95.yr) * 24.0;
                                        relativeTo96 = area4.relativeTo;
                                        var2352 = var2368 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo97 = area4.relativeTo;
                                        cy64 = relativeTo97.cy;
                                        cy65 = relativeTo97.cy;
                                        yr33 = relativeTo97.yr;
                                        var2381 = (cy65 + relativeTo97.yr) * 24.0;
                                        hei17 = relativeTo97.hei;
                                        var2352 = var2381 - relativeTo97.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy17 = e.cy;
                                eCy18 = e.cy;
                                eYr9 = e.yr;
                                var2392 = (eCy18 + e.yr) * 24.0;
                                eHei14 = e.hei;
                                var2396 = var2392 - e.hei * 0.5;
                                eHei15 = e.hei;
                                var2400 = var2396 + e.hei * 0.5;
                                widPx25 = area4.widPx;
                                var2224 = var2352 < var2400 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2224 = false;
                            }
                        } else {
                            if (area4.relativeTo == null) {
                                var2414 = area4.x;
                            } else {
                                relativeTo98 = area4.relativeTo;
                                cx34 = relativeTo98.cx;
                                cx35 = relativeTo98.cx;
                                xr18 = relativeTo98.xr;
                                var2421 = (cx35 + relativeTo98.xr) * 24.0;
                                relativeTo99 = area4.relativeTo;
                                var2414 = var2421 + area4.x * area4.relativeTo.dir;
                            }
                            eCx19 = e.cx;
                            eCx20 = e.cx;
                            eXr10 = e.xr;
                            var2432 = (eCx20 + e.xr) * 24.0;
                            eRadius13 = e.radius;
                            var2434 = var2432 - e.radius;
                            widPx26 = area4.widPx;
                            if (var2414 >= var2434 - area4.widPx * 0.5) {
                                if (area4.relativeTo == null) {
                                    var2440 = area4.x;
                                } else {
                                    relativeTo100 = area4.relativeTo;
                                    cx36 = relativeTo100.cx;
                                    cx37 = relativeTo100.cx;
                                    xr19 = relativeTo100.xr;
                                    var2447 = (cx37 + relativeTo100.xr) * 24.0;
                                    relativeTo101 = area4.relativeTo;
                                    var2440 = var2447 + area4.x * area4.relativeTo.dir;
                                }
                                eCx21 = e.cx;
                                eCx22 = e.cx;
                                eXr11 = e.xr;
                                var2458 = (eCx22 + e.xr) * 24.0;
                                eRadius14 = e.radius;
                                var2460 = var2458 + e.radius;
                                widPx27 = area4.widPx;
                                var2465 = var2440 < var2460 + area4.widPx * 0.5;
                            } else {
                                var2465 = false;
                            }
                            if (var2465) {
                                if (area4.relativeTo == null) {
                                    var2467 = area4.y;
                                } else {
                                    relativeTo102 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo103 = area4.relativeTo;
                                        cy66 = relativeTo103.cy;
                                        cy67 = relativeTo103.cy;
                                        yr34 = relativeTo103.yr;
                                        var2483 = (cy67 + relativeTo103.yr) * 24.0;
                                        relativeTo104 = area4.relativeTo;
                                        var2467 = var2483 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo105 = area4.relativeTo;
                                        cy68 = relativeTo105.cy;
                                        cy69 = relativeTo105.cy;
                                        yr35 = relativeTo105.yr;
                                        var2496 = (cy69 + relativeTo105.yr) * 24.0;
                                        hei18 = relativeTo105.hei;
                                        var2467 = var2496 - relativeTo105.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy19 = e.cy;
                                eCy20 = e.cy;
                                eYr10 = e.yr;
                                var2507 = (eCy20 + e.yr) * 24.0;
                                eHei16 = e.hei;
                                var2511 = var2507 - e.hei * 0.5;
                                eHei17 = e.hei;
                                var2515 = var2511 - e.hei * 0.5;
                                heiPx10 = area4.heiPx;
                                var2520 = var2467 >= var2515 - area4.heiPx * 0.5;
                            } else {
                                var2520 = false;
                            }
                            if (var2520) {
                                if (area4.relativeTo == null) {
                                    var2522 = area4.y;
                                } else {
                                    relativeTo106 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo107 = area4.relativeTo;
                                        cy70 = relativeTo107.cy;
                                        cy71 = relativeTo107.cy;
                                        yr36 = relativeTo107.yr;
                                        var2538 = (cy71 + relativeTo107.yr) * 24.0;
                                        relativeTo108 = area4.relativeTo;
                                        var2522 = var2538 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo109 = area4.relativeTo;
                                        cy72 = relativeTo109.cy;
                                        cy73 = relativeTo109.cy;
                                        yr37 = relativeTo109.yr;
                                        var2551 = (cy73 + relativeTo109.yr) * 24.0;
                                        hei19 = relativeTo109.hei;
                                        var2522 = var2551 - relativeTo109.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy21 = e.cy;
                                eCy22 = e.cy;
                                eYr11 = e.yr;
                                var2562 = (eCy22 + e.yr) * 24.0;
                                eHei18 = e.hei;
                                var2566 = var2562 - e.hei * 0.5;
                                eHei19 = e.hei;
                                var2570 = var2566 + e.hei * 0.5;
                                heiPx11 = area4.heiPx;
                                var2224 = var2522 < var2570 + area4.heiPx * 0.5;
                            } else {
                                var2224 = false;
                            }
                        }
                    } else {
                        if (area4.isCircle) {
                            if (area4.relativeTo == null) {
                                var2579 = area4.x;
                            } else {
                                relativeTo110 = area4.relativeTo;
                                cx38 = relativeTo110.cx;
                                cx39 = relativeTo110.cx;
                                xr20 = relativeTo110.xr;
                                var2584 = cx39 + relativeTo110.xr;
                                relativeTo111 = area4.relativeTo;
                                var2579 = var2584 * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            if (area4.relativeTo == null) {
                                var2595 = area4.y;
                            } else {
                                relativeTo112 = area4.relativeTo;
                                if (area4.relativeTo.affects[0].length > 0) {
                                    relativeTo113 = area4.relativeTo;
                                    cy74 = relativeTo113.cy;
                                    cy75 = relativeTo113.cy;
                                    yr38 = relativeTo113.yr;
                                    var2609 = cy75 + relativeTo113.yr;
                                    relativeTo114 = area4.relativeTo;
                                    var2595 = var2609 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                } else {
                                    relativeTo115 = area4.relativeTo;
                                    cy76 = relativeTo115.cy;
                                    cy77 = relativeTo115.cy;
                                    yr39 = relativeTo115.yr;
                                    var2623 = cy77 + relativeTo115.yr;
                                    hei20 = relativeTo115.hei;
                                    var2595 = var2623 * 24.0 - relativeTo115.hei * 0.5 + area4.y;
                                }
                            }
                            eCx23 = e.cx;
                            eCx24 = e.cx;
                            eXr12 = e.xr;
                            var2637 = (eCx24 + e.xr) * 24.0;
                            eCy23 = e.cy;
                            eCy24 = e.cy;
                            eYr12 = e.yr;
                            var2643 = (eCy24 + e.yr) * 24.0;
                            eHei20 = e.hei;
                            var2647 = var2643 - e.hei * 0.5;
                            widPx28 = area4.widPx;
                            var2661 = area4.widPx / 24.0 * 24.0 * 0.5;
                            eRadius15 = e.radius;
                            var2663 = var2661 + e.radius;
                            widPx29 = area4.widPx;
                            var2665 = area4.widPx / 24.0;
                            eRadius16 = e.radius;
                            var2224 = (var2579 - var2637) * (var2579 - var2637) + (var2595 - var2647) * (var2595 - var2647) <= var2663 * (var2665 * 24.0 * 0.5 + e.radius);
                        } else {
                            if (area4.relativeTo == null) {
                                var2675 = area4.x;
                            } else {
                                relativeTo116 = area4.relativeTo;
                                cx40 = relativeTo116.cx;
                                cx41 = relativeTo116.cx;
                                xr21 = relativeTo116.xr;
                                var2680 = cx41 + relativeTo116.xr;
                                relativeTo117 = area4.relativeTo;
                                var2675 = var2680 * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            eCx25 = e.cx;
                            eCx26 = e.cx;
                            eXr13 = e.xr;
                            var2694 = (eCx26 + e.xr) * 24.0;
                            widPx30 = area4.widPx;
                            var2698 = var2675 - area4.widPx * 0.5;
                            eRadius17 = e.radius;
                            if (var2694 >= var2698 - e.radius * 0.75) {
                                if (area4.relativeTo == null) {
                                    var2705 = area4.x;
                                } else {
                                    relativeTo118 = area4.relativeTo;
                                    cx42 = relativeTo118.cx;
                                    cx43 = relativeTo118.cx;
                                    xr22 = relativeTo118.xr;
                                    var2710 = cx43 + relativeTo118.xr;
                                    relativeTo119 = area4.relativeTo;
                                    var2705 = var2710 * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                eCx27 = e.cx;
                                eCx28 = e.cx;
                                eXr14 = e.xr;
                                var2722 = eCx28 + e.xr;
                                widPx31 = area4.widPx;
                                var2728 = var2705 + area4.widPx * 0.5;
                                eRadius18 = e.radius;
                                var2733 = var2722 * 24.0 < var2728 + e.radius * 0.75;
                            } else {
                                var2733 = false;
                            }
                            if (var2733) {
                                if (area4.relativeTo == null) {
                                    var2736 = area4.y;
                                } else {
                                    relativeTo120 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo121 = area4.relativeTo;
                                        cy78 = relativeTo121.cy;
                                        cy79 = relativeTo121.cy;
                                        yr40 = relativeTo121.yr;
                                        var2750 = cy79 + relativeTo121.yr;
                                        relativeTo122 = area4.relativeTo;
                                        var2736 = var2750 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo123 = area4.relativeTo;
                                        cy80 = relativeTo123.cy;
                                        cy81 = relativeTo123.cy;
                                        yr41 = relativeTo123.yr;
                                        var2764 = cy81 + relativeTo123.yr;
                                        hei21 = relativeTo123.hei;
                                        var2736 = var2764 * 24.0 - relativeTo123.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy25 = e.cy;
                                eCy26 = e.cy;
                                eYr13 = e.yr;
                                var2778 = (eCy26 + e.yr) * 24.0;
                                eHei21 = e.hei;
                                var2782 = var2778 - e.hei * 0.5;
                                heiPx12 = area4.heiPx;
                                var2786 = var2736 - area4.heiPx * 0.5;
                                eRadius19 = e.radius;
                                var2791 = var2782 >= var2786 - e.radius * 0.75;
                            } else {
                                var2791 = false;
                            }
                            if (var2791) {
                                if (area4.relativeTo == null) {
                                    var2794 = area4.y;
                                } else {
                                    relativeTo124 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        relativeTo125 = area4.relativeTo;
                                        cy82 = relativeTo125.cy;
                                        cy83 = relativeTo125.cy;
                                        yr42 = relativeTo125.yr;
                                        var2808 = cy83 + relativeTo125.yr;
                                        relativeTo126 = area4.relativeTo;
                                        var2794 = var2808 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        relativeTo127 = area4.relativeTo;
                                        cy84 = relativeTo127.cy;
                                        cy85 = relativeTo127.cy;
                                        yr43 = relativeTo127.yr;
                                        var2822 = cy85 + relativeTo127.yr;
                                        hei22 = relativeTo127.hei;
                                        var2794 = var2822 * 24.0 - relativeTo127.hei * 0.5 + area4.y;
                                    }
                                }
                                eCy27 = e.cy;
                                eCy28 = e.cy;
                                eYr14 = e.yr;
                                var2836 = (eCy28 + e.yr) * 24.0;
                                eHei22 = e.hei;
                                var2840 = var2836 - e.hei * 0.5;
                                heiPx13 = area4.heiPx;
                                var2844 = var2794 + area4.heiPx * 0.5;
                                eRadius20 = e.radius;
                                var2224 = var2840 < var2844 + e.radius * 0.75;
                            } else {
                                var2224 = false;
                            }
                        }
                    }
                } else {
                    var2224 = false;
                }
                if (var2224 && this.owner.isOpponent(e)) {
                    e.block(true);
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                area5 = this.area;
                if (e2.life > 0 && !e2.destroyed) {
                    if (e2.useRectHitbox) {
                        if (area5.isCircle) {
                            if (area5.relativeTo == null) {
                                var2869 = area5.x;
                            } else {
                                relativeTo128 = area5.relativeTo;
                                cx44 = relativeTo128.cx;
                                cx45 = relativeTo128.cx;
                                xr23 = relativeTo128.xr;
                                var2876 = (cx45 + relativeTo128.xr) * 24.0;
                                relativeTo129 = area5.relativeTo;
                                var2869 = var2876 + area5.x * area5.relativeTo.dir;
                            }
                            e2Cx = e2.cx;
                            e2Cx2 = e2.cx;
                            e2Xr = e2.xr;
                            var2887 = (e2Cx2 + e2.xr) * 24.0;
                            e2Radius = e2.radius;
                            var2889 = var2887 - e2.radius;
                            widPx32 = area5.widPx;
                            if (var2869 >= var2889 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area5.relativeTo == null) {
                                    var2901 = area5.x;
                                } else {
                                    relativeTo130 = area5.relativeTo;
                                    cx46 = relativeTo130.cx;
                                    cx47 = relativeTo130.cx;
                                    xr24 = relativeTo130.xr;
                                    var2908 = (cx47 + relativeTo130.xr) * 24.0;
                                    relativeTo131 = area5.relativeTo;
                                    var2901 = var2908 + area5.x * area5.relativeTo.dir;
                                }
                                e2Cx3 = e2.cx;
                                e2Cx4 = e2.cx;
                                e2Xr2 = e2.xr;
                                var2919 = (e2Cx4 + e2.xr) * 24.0;
                                e2Radius2 = e2.radius;
                                var2921 = var2919 + e2.radius;
                                widPx33 = area5.widPx;
                                var2932 = var2901 < var2921 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2932 = false;
                            }
                            if (var2932) {
                                if (area5.relativeTo == null) {
                                    var2934 = area5.y;
                                } else {
                                    relativeTo132 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo133 = area5.relativeTo;
                                        cy86 = relativeTo133.cy;
                                        cy87 = relativeTo133.cy;
                                        yr44 = relativeTo133.yr;
                                        var2950 = (cy87 + relativeTo133.yr) * 24.0;
                                        relativeTo134 = area5.relativeTo;
                                        var2934 = var2950 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo135 = area5.relativeTo;
                                        cy88 = relativeTo135.cy;
                                        cy89 = relativeTo135.cy;
                                        yr45 = relativeTo135.yr;
                                        var2963 = (cy89 + relativeTo135.yr) * 24.0;
                                        hei23 = relativeTo135.hei;
                                        var2934 = var2963 - relativeTo135.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy = e2.cy;
                                e2Cy2 = e2.cy;
                                e2Yr = e2.yr;
                                var2974 = (e2Cy2 + e2.yr) * 24.0;
                                e2Hei = e2.hei;
                                var2978 = var2974 - e2.hei * 0.5;
                                e2Hei2 = e2.hei;
                                var2982 = var2978 - e2.hei * 0.5;
                                widPx34 = area5.widPx;
                                var2993 = var2934 >= var2982 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2993 = false;
                            }
                            if (var2993) {
                                if (area5.relativeTo == null) {
                                    var2995 = area5.y;
                                } else {
                                    relativeTo136 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo137 = area5.relativeTo;
                                        cy90 = relativeTo137.cy;
                                        cy91 = relativeTo137.cy;
                                        yr46 = relativeTo137.yr;
                                        var3011 = (cy91 + relativeTo137.yr) * 24.0;
                                        relativeTo138 = area5.relativeTo;
                                        var2995 = var3011 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo139 = area5.relativeTo;
                                        cy92 = relativeTo139.cy;
                                        cy93 = relativeTo139.cy;
                                        yr47 = relativeTo139.yr;
                                        var3024 = (cy93 + relativeTo139.yr) * 24.0;
                                        hei24 = relativeTo139.hei;
                                        var2995 = var3024 - relativeTo139.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy3 = e2.cy;
                                e2Cy4 = e2.cy;
                                e2Yr2 = e2.yr;
                                var3035 = (e2Cy4 + e2.yr) * 24.0;
                                e2Hei3 = e2.hei;
                                var3039 = var3035 - e2.hei * 0.5;
                                e2Hei4 = e2.hei;
                                var3043 = var3039 + e2.hei * 0.5;
                                widPx35 = area5.widPx;
                                var2867 = var2995 < var3043 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2867 = false;
                            }
                        } else {
                            if (area5.relativeTo == null) {
                                var3057 = area5.x;
                            } else {
                                relativeTo140 = area5.relativeTo;
                                cx48 = relativeTo140.cx;
                                cx49 = relativeTo140.cx;
                                xr25 = relativeTo140.xr;
                                var3064 = (cx49 + relativeTo140.xr) * 24.0;
                                relativeTo141 = area5.relativeTo;
                                var3057 = var3064 + area5.x * area5.relativeTo.dir;
                            }
                            e2Cx5 = e2.cx;
                            e2Cx6 = e2.cx;
                            e2Xr3 = e2.xr;
                            var3075 = (e2Cx6 + e2.xr) * 24.0;
                            e2Radius3 = e2.radius;
                            var3077 = var3075 - e2.radius;
                            widPx36 = area5.widPx;
                            if (var3057 >= var3077 - area5.widPx * 0.5) {
                                if (area5.relativeTo == null) {
                                    var3083 = area5.x;
                                } else {
                                    relativeTo142 = area5.relativeTo;
                                    cx50 = relativeTo142.cx;
                                    cx51 = relativeTo142.cx;
                                    xr26 = relativeTo142.xr;
                                    var3090 = (cx51 + relativeTo142.xr) * 24.0;
                                    relativeTo143 = area5.relativeTo;
                                    var3083 = var3090 + area5.x * area5.relativeTo.dir;
                                }
                                e2Cx7 = e2.cx;
                                e2Cx8 = e2.cx;
                                e2Xr4 = e2.xr;
                                var3101 = (e2Cx8 + e2.xr) * 24.0;
                                e2Radius4 = e2.radius;
                                var3103 = var3101 + e2.radius;
                                widPx37 = area5.widPx;
                                var3108 = var3083 < var3103 + area5.widPx * 0.5;
                            } else {
                                var3108 = false;
                            }
                            if (var3108) {
                                if (area5.relativeTo == null) {
                                    var3110 = area5.y;
                                } else {
                                    relativeTo144 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo145 = area5.relativeTo;
                                        cy94 = relativeTo145.cy;
                                        cy95 = relativeTo145.cy;
                                        yr48 = relativeTo145.yr;
                                        var3126 = (cy95 + relativeTo145.yr) * 24.0;
                                        relativeTo146 = area5.relativeTo;
                                        var3110 = var3126 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo147 = area5.relativeTo;
                                        cy96 = relativeTo147.cy;
                                        cy97 = relativeTo147.cy;
                                        yr49 = relativeTo147.yr;
                                        var3139 = (cy97 + relativeTo147.yr) * 24.0;
                                        hei25 = relativeTo147.hei;
                                        var3110 = var3139 - relativeTo147.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy5 = e2.cy;
                                e2Cy6 = e2.cy;
                                e2Yr3 = e2.yr;
                                var3150 = (e2Cy6 + e2.yr) * 24.0;
                                e2Hei5 = e2.hei;
                                var3154 = var3150 - e2.hei * 0.5;
                                e2Hei6 = e2.hei;
                                var3158 = var3154 - e2.hei * 0.5;
                                heiPx14 = area5.heiPx;
                                var3163 = var3110 >= var3158 - area5.heiPx * 0.5;
                            } else {
                                var3163 = false;
                            }
                            if (var3163) {
                                if (area5.relativeTo == null) {
                                    var3165 = area5.y;
                                } else {
                                    relativeTo148 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo149 = area5.relativeTo;
                                        cy98 = relativeTo149.cy;
                                        cy99 = relativeTo149.cy;
                                        yr50 = relativeTo149.yr;
                                        var3181 = (cy99 + relativeTo149.yr) * 24.0;
                                        relativeTo150 = area5.relativeTo;
                                        var3165 = var3181 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo151 = area5.relativeTo;
                                        cy100 = relativeTo151.cy;
                                        cy101 = relativeTo151.cy;
                                        yr51 = relativeTo151.yr;
                                        var3194 = (cy101 + relativeTo151.yr) * 24.0;
                                        hei26 = relativeTo151.hei;
                                        var3165 = var3194 - relativeTo151.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy7 = e2.cy;
                                e2Cy8 = e2.cy;
                                e2Yr4 = e2.yr;
                                var3205 = (e2Cy8 + e2.yr) * 24.0;
                                e2Hei7 = e2.hei;
                                var3209 = var3205 - e2.hei * 0.5;
                                e2Hei8 = e2.hei;
                                var3213 = var3209 + e2.hei * 0.5;
                                heiPx15 = area5.heiPx;
                                var2867 = var3165 < var3213 + area5.heiPx * 0.5;
                            } else {
                                var2867 = false;
                            }
                        }
                    } else {
                        if (area5.isCircle) {
                            if (area5.relativeTo == null) {
                                var3222 = area5.x;
                            } else {
                                relativeTo152 = area5.relativeTo;
                                cx52 = relativeTo152.cx;
                                cx53 = relativeTo152.cx;
                                xr27 = relativeTo152.xr;
                                var3227 = cx53 + relativeTo152.xr;
                                relativeTo153 = area5.relativeTo;
                                var3222 = var3227 * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            if (area5.relativeTo == null) {
                                var3238 = area5.y;
                            } else {
                                relativeTo154 = area5.relativeTo;
                                if (area5.relativeTo.affects[0].length > 0) {
                                    relativeTo155 = area5.relativeTo;
                                    cy102 = relativeTo155.cy;
                                    cy103 = relativeTo155.cy;
                                    yr52 = relativeTo155.yr;
                                    var3252 = cy103 + relativeTo155.yr;
                                    relativeTo156 = area5.relativeTo;
                                    var3238 = var3252 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                } else {
                                    relativeTo157 = area5.relativeTo;
                                    cy104 = relativeTo157.cy;
                                    cy105 = relativeTo157.cy;
                                    yr53 = relativeTo157.yr;
                                    var3266 = cy105 + relativeTo157.yr;
                                    hei27 = relativeTo157.hei;
                                    var3238 = var3266 * 24.0 - relativeTo157.hei * 0.5 + area5.y;
                                }
                            }
                            e2Cx9 = e2.cx;
                            e2Cx10 = e2.cx;
                            e2Xr5 = e2.xr;
                            var3280 = (e2Cx10 + e2.xr) * 24.0;
                            e2Cy9 = e2.cy;
                            e2Cy10 = e2.cy;
                            e2Yr5 = e2.yr;
                            var3286 = (e2Cy10 + e2.yr) * 24.0;
                            e2Hei9 = e2.hei;
                            var3290 = var3286 - e2.hei * 0.5;
                            widPx38 = area5.widPx;
                            var3304 = area5.widPx / 24.0 * 24.0 * 0.5;
                            e2Radius5 = e2.radius;
                            var3306 = var3304 + e2.radius;
                            widPx39 = area5.widPx;
                            var3309 = area5.widPx / 24.0;
                            e2Radius6 = e2.radius;
                            var2867 = (var3222 - var3280) * (var3222 - var3280) + (var3238 - var3290) * (var3238 - var3290) <= var3306 * (var3309 * 24.0 * 0.5 + e2.radius);
                        } else {
                            if (area5.relativeTo == null) {
                                var3319 = area5.x;
                            } else {
                                relativeTo158 = area5.relativeTo;
                                cx54 = relativeTo158.cx;
                                cx55 = relativeTo158.cx;
                                xr28 = relativeTo158.xr;
                                var3324 = cx55 + relativeTo158.xr;
                                relativeTo159 = area5.relativeTo;
                                var3319 = var3324 * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            e2Cx11 = e2.cx;
                            e2Cx12 = e2.cx;
                            e2Xr6 = e2.xr;
                            var3338 = (e2Cx12 + e2.xr) * 24.0;
                            widPx40 = area5.widPx;
                            var3342 = var3319 - area5.widPx * 0.5;
                            e2Radius7 = e2.radius;
                            if (var3338 >= var3342 - e2.radius * 0.75) {
                                if (area5.relativeTo == null) {
                                    var3349 = area5.x;
                                } else {
                                    relativeTo160 = area5.relativeTo;
                                    cx56 = relativeTo160.cx;
                                    cx57 = relativeTo160.cx;
                                    xr29 = relativeTo160.xr;
                                    var3354 = cx57 + relativeTo160.xr;
                                    relativeTo161 = area5.relativeTo;
                                    var3349 = var3354 * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                e2Cx13 = e2.cx;
                                e2Cx14 = e2.cx;
                                e2Xr7 = e2.xr;
                                var3366 = e2Cx14 + e2.xr;
                                widPx41 = area5.widPx;
                                var3372 = var3349 + area5.widPx * 0.5;
                                e2Radius8 = e2.radius;
                                var3377 = var3366 * 24.0 < var3372 + e2.radius * 0.75;
                            } else {
                                var3377 = false;
                            }
                            if (var3377) {
                                if (area5.relativeTo == null) {
                                    var3380 = area5.y;
                                } else {
                                    relativeTo162 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo163 = area5.relativeTo;
                                        cy106 = relativeTo163.cy;
                                        cy107 = relativeTo163.cy;
                                        yr54 = relativeTo163.yr;
                                        var3394 = cy107 + relativeTo163.yr;
                                        relativeTo164 = area5.relativeTo;
                                        var3380 = var3394 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo165 = area5.relativeTo;
                                        cy108 = relativeTo165.cy;
                                        cy109 = relativeTo165.cy;
                                        yr55 = relativeTo165.yr;
                                        var3408 = cy109 + relativeTo165.yr;
                                        hei28 = relativeTo165.hei;
                                        var3380 = var3408 * 24.0 - relativeTo165.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy11 = e2.cy;
                                e2Cy12 = e2.cy;
                                e2Yr6 = e2.yr;
                                var3422 = (e2Cy12 + e2.yr) * 24.0;
                                e2Hei10 = e2.hei;
                                var3426 = var3422 - e2.hei * 0.5;
                                heiPx16 = area5.heiPx;
                                var3430 = var3380 - area5.heiPx * 0.5;
                                e2Radius9 = e2.radius;
                                var3435 = var3426 >= var3430 - e2.radius * 0.75;
                            } else {
                                var3435 = false;
                            }
                            if (var3435) {
                                if (area5.relativeTo == null) {
                                    var3438 = area5.y;
                                } else {
                                    relativeTo166 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        relativeTo167 = area5.relativeTo;
                                        cy110 = relativeTo167.cy;
                                        cy111 = relativeTo167.cy;
                                        yr56 = relativeTo167.yr;
                                        var3452 = cy111 + relativeTo167.yr;
                                        relativeTo168 = area5.relativeTo;
                                        var3438 = var3452 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        relativeTo169 = area5.relativeTo;
                                        cy112 = relativeTo169.cy;
                                        cy113 = relativeTo169.cy;
                                        yr57 = relativeTo169.yr;
                                        var3466 = cy113 + relativeTo169.yr;
                                        hei29 = relativeTo169.hei;
                                        var3438 = var3466 * 24.0 - relativeTo169.hei * 0.5 + area5.y;
                                    }
                                }
                                e2Cy13 = e2.cy;
                                e2Cy14 = e2.cy;
                                e2Yr7 = e2.yr;
                                var3480 = (e2Cy14 + e2.yr) * 24.0;
                                e2Hei11 = e2.hei;
                                var3484 = var3480 - e2.hei * 0.5;
                                heiPx17 = area5.heiPx;
                                var3488 = var3438 + area5.heiPx * 0.5;
                                e2Radius10 = e2.radius;
                                var2867 = var3484 < var3488 + e2.radius * 0.75;
                            } else {
                                var2867 = false;
                            }
                        }
                    }
                } else {
                    var2867 = false;
                }
                if (var2867 && this.owner.isOpponent(e2)) {
                    e2.counter(this.item, this.tier, false);
                }
            }
        }
    }

    public function spawnShark(sharkW: tool.Cooldown.Weapon): en.bu.Shark {
        var var12: String = "";
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(sharkW, null);
        var sharkWItem: tool.InventItem = sharkW.item;
        if (sharkWItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = sharkWItem.kind;
            switch (kind2) {
                case Weapon(enumParam84):
                    var12 = enumParam84;
                case Active(enumParam85):
                    var12 = enumParam85;
                case Talisman(enumParam86):
                    var12 = enumParam86;
                case BagItem(enumParam87):
                    var12 = enumParam87;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam88):
                    var12 = enumParam88;
                case PreciousLoot(enumParam89):
                    var12 = enumParam89;
                case Meta(enumParam90):
                    var12 = enumParam90;
                case Perk(enumParam91):
                    var12 = enumParam91;
                case Skin(enumParam92):
                    var12 = enumParam92;
                case Head(enumParam93):
                    var12 = enumParam93;
                case Aspect(enumParam94):
                    var12 = enumParam94;
                case BossRushStatueUnlock(enumParam95):
                    var12 = enumParam95;
            }
            sharkWItem._itemData = dataItem.byId.get(var12);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = sharkWItem._itemData;
        var sharknadoInf: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("SharkTornado");
        var owner2: Entity = this.owner;
        var var50: Float = -Math.PI / 3.0;
        var var56: Float = -Math.PI + Math.PI / 3.0;
        var var59: Float = var50 + Math.random() * (var56 - var50);
        var dyn: Float = cast(sharknadoInf.value1[0], Float);
        var dyn2: Float = cast(sharknadoInf.value1[1], Float);
        var b: en.bu.Shark = new en.bu.Shark(owner2, atk, var59, dyn + Math.random() * (dyn2 - dyn));
        b.init();
        b.sharknadoed = true;
        b.setPosPixel(this.curX + (-48.0 + Math.random() * 96.0), this.curY - (50.0 + Math.random() * 100.0));
        return b;
    }

    public override function getCLID(): Int {
        return pow.Tornado.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var dir2: Int = this.dir;
        if (dir2 >= 0 && dir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = dir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), dir2);
            @:privateAccess out4.pos += 4;
        }
        var dx2: Float = this.dx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), dx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var curX2: Float = this.curX;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), curX2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, curX2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var curY2: Float = this.curY;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), curY2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, curY2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var var116: Int = (this.onGround ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out8.b);
        var pos4: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos4 + 1;
        b4[pos4] = var116;
        var speed2: Float = this.speed;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), speed2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, speed2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var tickRate2: Float = this.tickRate;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), tickRate2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, tickRate2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var var180: Int = (this.sharknado ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out11.b);
        var pos5: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos5 + 1;
        b5[pos5] = var180;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("onGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tickRate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sharknado");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.Tornado.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sharknado = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dir = var14;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curX = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curY = float3;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.onGround = input3.get(inPos3) != 0;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tickRate = float5;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.sharknado = input4.get(inPos4) != 0;
    }
}
