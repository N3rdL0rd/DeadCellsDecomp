// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.HParticle;

class GiantWhistle extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.GiantWhistle);

    public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam114):
                        var12 = enumParam114;
                    case Active(enumParam115):
                        var12 = enumParam115;
                    case Talisman(enumParam116):
                        var12 = enumParam116;
                    case BagItem(enumParam117):
                        var12 = enumParam117;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam118):
                        var12 = enumParam118;
                    case PreciousLoot(enumParam119):
                        var12 = enumParam119;
                    case Meta(enumParam120):
                        var12 = enumParam120;
                    case Perk(enumParam121):
                        var12 = enumParam121;
                    case Skin(enumParam122):
                        var12 = enumParam122;
                    case Head(enumParam123):
                        var12 = enumParam123;
                    case Aspect(enumParam124):
                        var12 = enumParam124;
                    case BossRushStatueUnlock(enumParam125):
                        var12 = enumParam125;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        super.setDurationS(cast(var6.props.duration, Float) + 0.1);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_giant_whistle_call.wav", hxd.res.Sound) : hxd.res.Sound), this.owner.get_headX(), this.owner.get_headY(), null, null, null);
        this.owner._level.fx.wakeUp(this.owner, 16777215);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            var31 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam126):
                        var12 = enumParam126;
                    case Active(enumParam127):
                        var12 = enumParam127;
                    case Talisman(enumParam128):
                        var12 = enumParam128;
                    case BagItem(enumParam129):
                        var12 = enumParam129;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam130):
                        var12 = enumParam130;
                    case PreciousLoot(enumParam131):
                        var12 = enumParam131;
                    case Meta(enumParam132):
                        var12 = enumParam132;
                    case Perk(enumParam133):
                        var12 = enumParam133;
                    case Skin(enumParam134):
                        var12 = enumParam134;
                    case Head(enumParam135):
                        var12 = enumParam135;
                    case Aspect(enumParam136):
                        var12 = enumParam136;
                    case BossRushStatueUnlock(enumParam137):
                        var12 = enumParam137;
                }
                item4._itemData = dataItem2.byId.get(var12);
            }
            var31 = item4._itemData;
        }
        var var98: Float = Math.ffloor(cast(var31.props.duration, Float) * 0.5 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1971322880);
        if (get2 != null && var98 < get2.frames && false) {
        } else {
            if (var98 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var98;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1971322880, var98);
                    cd2.fastCheck.set(-1971322880, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var target3: Entity;
        var var11: Bool;
        var fx2: Fx;
        var target4: Entity;
        var var79: Float;
        var target2: Entity;
        var var84: Float;
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String;
        var e: en.Mob;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var53: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var163: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var target5: Entity;
        var fx3: Fx;
        var target6: Entity;
        var var193: Float;
        var target7: Entity;
        var var200: Float;
        var var204: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var278: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var312: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "answer":
                if (this.target != null) {
                    target3 = this.target;
                    var11 = target3.life > 0 && !target3.destroyed;
                } else {
                    var11 = false;
                }
                if (var11) {
                    fx2 = this.owner._level.fx;
                    target4 = this.target;
                    var79 = target4.cx + target4.xr;
                    target2 = this.target;
                    var84 = target2.cy + target2.yr;
                    if (this.item == null) {
                        var20 = null;
                    } else {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam319):
                                    var25 = enumParam319;
                                case Active(enumParam320):
                                    var25 = enumParam320;
                                case Talisman(enumParam321):
                                    var25 = enumParam321;
                                case BagItem(enumParam322):
                                    var25 = enumParam322;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam323):
                                    var25 = enumParam323;
                                case PreciousLoot(enumParam324):
                                    var25 = enumParam324;
                                case Meta(enumParam325):
                                    var25 = enumParam325;
                                case Perk(enumParam326):
                                    var25 = enumParam326;
                                case Skin(enumParam327):
                                    var25 = enumParam327;
                                case Head(enumParam328):
                                    var25 = enumParam328;
                                case Aspect(enumParam329):
                                    var25 = enumParam329;
                                case BossRushStatueUnlock(enumParam330):
                                    var25 = enumParam330;
                            }
                            item3._itemData = dataItem.byId.get(var25);
                        }
                        var20 = item3._itemData;
                    }
                    fx2.giantShoryuken(var79 * 24.0, var84 * 24.0, cast(var20.props.duration, Float) / 2.0, this.target);
                    this.shoryuken(this.target);
                    (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
                    if (this.item.hasAffix("Echo")) {
                        e = this.lockTarget();
                        if (e != null && !pr.Game.ME.hasCinematic()) {
                            e.interruptSkills();
                            if (e._infos == null) {
                                e._infos = Data.mob.byId.get(e.type);
                            }
                            if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                                e.lockAiS(0.3);
                            }
                            this.owner._level.fx.wakeUp(e);
                            var audioTmp2 = this.owner._level.lAudio;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                            cd2 = this.cd;
                            cd3 = this.cd;
                            if (this.item == null) {
                                var53 = null;
                            } else {
                                item4 = this.item;
                                if (item4._itemData == null) {
                                    dataItem2 = Data.item;
                                    kind3 = item4.kind;
                                    switch (kind3) {
                                        case Weapon(enumParam331):
                                            var25 = enumParam331;
                                        case Active(enumParam332):
                                            var25 = enumParam332;
                                        case Talisman(enumParam333):
                                            var25 = enumParam333;
                                        case BagItem(enumParam334):
                                            var25 = enumParam334;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam335):
                                            var25 = enumParam335;
                                        case PreciousLoot(enumParam336):
                                            var25 = enumParam336;
                                        case Meta(enumParam337):
                                            var25 = enumParam337;
                                        case Perk(enumParam338):
                                            var25 = enumParam338;
                                        case Skin(enumParam339):
                                            var25 = enumParam339;
                                        case Head(enumParam340):
                                            var25 = enumParam340;
                                        case Aspect(enumParam341):
                                            var25 = enumParam341;
                                        case BossRushStatueUnlock(enumParam342):
                                            var25 = enumParam342;
                                    }
                                    item4._itemData = dataItem2.byId.get(var25);
                                }
                                var53 = item4._itemData;
                            }
                            var163 = Math.ffloor(cast(var53.props.duration, Float) / 8.0 * cd3.baseFps * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(-1948254208);
                            if (get2 != null && var163 < get2.frames && false) {
                            } else {
                                if (var163 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var163;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(-1948254208, var163);
                                        cd2.fastCheck.set(-1948254208, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            this.target = e;
                        } else {
                            if (!this.destroyed) {
                                this.destroyed = true;
                                if (!this.owner.destroyed && this.owner._level != null) {
                                    super.onEnd();
                                }
                            }
                        }
                    } else {
                        if (!this.destroyed) {
                            this.destroyed = true;
                            if (!this.owner.destroyed && this.owner._level != null) {
                                super.onEnd();
                            }
                        }
                    }
                } else {
                    this.fail();
                }
            case "answerEcho":
                if (this.target != null) {
                    target5 = this.target;
                    var11 = target5.life > 0 && !target5.destroyed;
                } else {
                    var11 = false;
                }
                if (var11) {
                    fx3 = this.owner._level.fx;
                    target6 = this.target;
                    var193 = target6.cx + target6.xr;
                    target7 = this.target;
                    var200 = target7.cy + target7.yr;
                    if (this.item == null) {
                        var204 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam343):
                                    var25 = enumParam343;
                                case Active(enumParam344):
                                    var25 = enumParam344;
                                case Talisman(enumParam345):
                                    var25 = enumParam345;
                                case BagItem(enumParam346):
                                    var25 = enumParam346;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam347):
                                    var25 = enumParam347;
                                case PreciousLoot(enumParam348):
                                    var25 = enumParam348;
                                case Meta(enumParam349):
                                    var25 = enumParam349;
                                case Perk(enumParam350):
                                    var25 = enumParam350;
                                case Skin(enumParam351):
                                    var25 = enumParam351;
                                case Head(enumParam352):
                                    var25 = enumParam352;
                                case Aspect(enumParam353):
                                    var25 = enumParam353;
                                case BossRushStatueUnlock(enumParam354):
                                    var25 = enumParam354;
                            }
                            item5._itemData = dataItem3.byId.get(var25);
                        }
                        var204 = item5._itemData;
                    }
                    fx3.giantShoryuken(var193 * 24.0, var200 * 24.0, cast(var204.props.duration, Float) / 2.0, this.target, true);
                    this.shoryuken(this.target);
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                } else {
                    this.fail();
                }
            case "calling":
                e = this.lockTarget();
                if (e != null && !pr.Game.ME.hasCinematic()) {
                    e.interruptSkills();
                    if (e._infos == null) {
                        e._infos = Data.mob.byId.get(e.type);
                    }
                    if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                        e.lockAiS(0.3);
                    }
                    this.owner._level.fx.wakeUp(e);
                    var audioTmp3 = this.owner._level.lAudio;
                    var loaderTmp3 = hxd.Res.get_loader();
                    audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    cd4 = this.cd;
                    cd5 = this.cd;
                    if (this.item == null) {
                        var278 = null;
                    } else {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item6.kind;
                            switch (kind5) {
                                case Weapon(enumParam355):
                                    var25 = enumParam355;
                                case Active(enumParam356):
                                    var25 = enumParam356;
                                case Talisman(enumParam357):
                                    var25 = enumParam357;
                                case BagItem(enumParam358):
                                    var25 = enumParam358;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam359):
                                    var25 = enumParam359;
                                case PreciousLoot(enumParam360):
                                    var25 = enumParam360;
                                case Meta(enumParam361):
                                    var25 = enumParam361;
                                case Perk(enumParam362):
                                    var25 = enumParam362;
                                case Skin(enumParam363):
                                    var25 = enumParam363;
                                case Head(enumParam364):
                                    var25 = enumParam364;
                                case Aspect(enumParam365):
                                    var25 = enumParam365;
                                case BossRushStatueUnlock(enumParam366):
                                    var25 = enumParam366;
                            }
                            item6._itemData = dataItem4.byId.get(var25);
                        }
                        var278 = item6._itemData;
                    }
                    var312 = Math.ffloor(cast(var278.props.duration, Float) / 8.0 * cd5.baseFps * 1000.0) / 1000.0;
                    get3 = cd4.fastCheck.get(-1950351360);
                    if (get3 != null && var312 < get3.frames && false) {
                    } else {
                        if (var312 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd4.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd4.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var312;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-1950351360, var312);
                                cd4.fastCheck.set(-1950351360, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.target = e;
                } else {
                    this.fail();
                }
        }
    }

    public function fail(): Void {
        (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function lockTarget(): en.Mob {
        var item2: en.Mob;
        var viewport2: Viewport;
        var var73: Float;
        var var89: Float;
        var var24: Bool;
        var var96: Bool;
        var var101: Bool;
        var item3: en.Mob;
        var owner2: Entity;
        var var128: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dir2: Int;
        var var133: Int;
        var item4: en.Mob;
        var owner3: Entity;
        var var167: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dir3: Int;
        var var172: Int;
        var var198: tool.DecisionHelper.DecisionElement;
        var var223: tool.DecisionHelper.DecisionElement;
        var var248: tool.DecisionHelper.DecisionElement;
        var var273: tool.DecisionHelper.DecisionElement;
        var var298: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item5: en.Mob;
        var life2: Dynamic;
        var var315: Float;
        var typeof2: Type.ValueType;
        var var49: String;
        var var40: Array<Float>;
        var var333: Float;
        var var339: Float;
        var var344: Float;
        var var356: Float;
        var var369: Float;
        var var387: Float;
        var var403: Float;
        var var411: Float;
        var var451: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var item6: en.Mob;
        var owner4: Entity;
        var var464: Float;
        var var466: Float;
        var var476: Float;
        var var490: Float;
        var item7: en.Mob;
        var var517: tool.DecisionHelper.DecisionElement;
        var score6: Float;
        var var537: Float;
        var item8: en.Mob;
        var var557: tool.DecisionHelper.DecisionElement;
        var score7: Float;
        var var577: Float;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var12 in 0...dhElementsCount) {
            if (!dh.all[var12].out) {
                item2 = dh.all[var12].item;
                if (item2.life > 0 && !item2.destroyed && item2._targetable && this.owner.isOpponent(item2) && item2.canBeDetected()) {
                    viewport2 = this.owner._level.viewport;
                    var73 = (item2.cx + item2.xr) * 24.0 - viewport2.x;
                    if ((viewport2.wid >> 1 : Float) >= (var73 < 0.0 ? -var73 : var73)) {
                        var89 = (item2.cy + item2.yr) * 24.0 - item2.hei * 0.5 - viewport2.y;
                        var24 = (var89 < 0.0 ? -var89 : var89) <= (viewport2.hei >> 1 : Float);
                    } else {
                        var24 = false;
                    }
                    var96 = !var24;
                } else {
                    var96 = true;
                }
                var101 = var96 || !item2.canBeHitBy(this.owner);
            } else {
                var101 = false;
            }
            if (var101) {
                dh.all[var12].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var111 in 0...dhElementsCount2) {
            if (!dh.all[var111].out) {
                item3 = dh.all[var111].item;
                owner2 = this.owner;
                var128 = dh.all[var111];
                score2 = var128.score;
                dir2 = owner2.dir;
                if (item3 == null) {
                    var133 = owner2.dir;
                } else {
                    var133 = ((item3.cx + item3.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
                }
                var128.score = score2 + (dir2 == var133 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var150 in 0...dhElementsCount3) {
            if (!dh.all[var150].out) {
                item4 = dh.all[var150].item;
                owner3 = this.owner;
                var167 = dh.all[var150];
                score3 = var167.score;
                dir3 = item4.dir;
                if (owner3 == null) {
                    var172 = item4.dir;
                } else {
                    var172 = ((owner3.cx + owner3.xr) * 24.0 < (item4.cx + item4.xr) * 24.0 ? -1 : 1);
                }
                var167.score = score3 + (dir3 == var172 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var189 in 0...dhElementsCount4) {
            if (!dh.all[var189].out) {
                var198 = dh.all[var189];
                var198.score += (dh.all[var189].item : en.Mob).getLifeRatio() * 3.0;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var214 in 0...dhElementsCount5) {
            if (!dh.all[var214].out) {
                var223 = dh.all[var214];
                var223.score += ((dh.all[var214].item : en.Mob).isSideKick() ? -10.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var239 in 0...dhElementsCount6) {
            if (!dh.all[var239].out) {
                var248 = dh.all[var239];
                var248.score += ((dh.all[var239].item : en.Mob).elite ? 10.0 : 0.0);
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var264 in 0...dhElementsCount7) {
            if (!dh.all[var264].out) {
                var273 = dh.all[var264];
                var273.score += ((dh.all[var264].item : en.Mob).aTarget == this.owner ? 5.0 : 0.0);
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var289 in 0...dhElementsCount8) {
            if (!dh.all[var289].out) {
                var298 = dh.all[var289];
                score4 = var298.score;
                item5 = dh.all[var289].item;
                if (item5._infos == null) {
                    item5._infos = Data.mob.byId.get(item5.type);
                }
                life2 = item5._infos.life;
                if (life2 == null) {
                    var315 = 0.0;
                } else {
                    typeof2 = Type.typeof(life2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var315 = cast(life2, Float);
                        case TBool:
                            var315 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var37):
                            if (var37 != hl.types.ArrayBase) {
                                if (var37 != String) {
                                    var315 = 0.0;
                                } else {
                                    if (life2 == null) {
                                        var49 = null;
                                    } else {
                                        var49 = Std.string(life2);
                                    }
                                    var315 = cast(Std.parseInt("0x" + var49.substr(1, 999)), Int);
                                }
                            } else {
                                var40 = life2;
                                if (var40.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var333 = var40[0];
                                        if (null == null) {
                                            var339 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var344 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var344;
                                            var339 = 0.9 + ((Std.int(var344) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var356 = var333 * var339;
                                        if (Type.typeof(var40[0]) == Type.ValueType.TInt) {
                                            var369 = Std.int((var356 > 0.0 ? var356 + 0.5 : (var356 < 0.0 ? var356 - 0.5 : 0.0)));
                                        } else {
                                            var369 = var356;
                                        }
                                        var315 = var369;
                                    } else {
                                        var315 = var40[0];
                                    }
                                } else {
                                    if (false) {
                                        var315 = (var40[0] + var40[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var387 = var40[0];
                                            var315 = var387 + Math.random() * (var40[1] - var387);
                                        } else {
                                            var403 = var40[0];
                                            var411 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var411;
                                            var315 = var403 + ((Std.int(var411) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var403);
                                        }
                                    }
                                }
                            }
                        default:
                            var315 = 0.0;
                    }
                }
                var298.score = score4 + var315 / 50.0;
            }
        }
        var dhElementsCount9: Int = dh.elementsCount;
        for (var442 in 0...dhElementsCount9) {
            if (!dh.all[var442].out) {
                var451 = dh.all[var442];
                score5 = var451.score;
                item6 = dh.all[var442].item;
                owner4 = this.owner;
                if (owner4 == null) {
                    var464 = 99999.0;
                } else {
                    if (owner4 == null) {
                        var466 = 99999.0;
                    } else {
                        var476 = item6.cx + item6.xr - (owner4.cx + owner4.xr);
                        var490 = item6.cy + item6.yr - 0.020833333333333332 * item6.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                        var466 = var476 * var476 + var490 * var490;
                    }
                    var464 = Math.sqrt(var466);
                }
                var451.score = score5 + -var464 / 4.0;
            }
        }
        var dhElementsCount10: Int = dh.elementsCount;
        for (var501 in 0...dhElementsCount10) {
            if (!dh.all[var501].out) {
                item7 = dh.all[var501].item;
                var517 = dh.all[var501];
                score6 = var517.score;
                if (item7.affects[28].length <= 0) {
                    var537 = (item7.affects[5].length > 0 ? -100.0 : 0.0);
                } else {
                    var537 = -100.0;
                }
                var517.score = score6 + var537;
            }
        }
        var dhElementsCount11: Int = dh.elementsCount;
        for (var541 in 0...dhElementsCount11) {
            if (!dh.all[var541].out) {
                item8 = dh.all[var541].item;
                var557 = dh.all[var541];
                score7 = var557.score;
                if (item8.affects[23].length <= 0) {
                    var577 = (item8.affects[8].length > 0 ? -2.0 : 0.0);
                } else {
                    var577 = -2.0;
                }
                var557.score = score7 + var577;
            }
        }
        return dh.getBest();
    }

    public function shoryuken(e: Entity): Void {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var var20: Float;
        var var221: String;
        var var29: Array<Float>;
        var var131: Float;
        var var34: Float;
        var var141: Float;
        var var153: Float;
        var var166: Float;
        var var182: Float;
        var var197: Float;
        var var45: LevelMap;
        var var235: LevelMap;
        var eCx: Int;
        var var239: Int;
        var eYr: Float;
        var var48: LevelMap;
        var var285: Bool;
        var var267: LevelMap;
        var var269: Int;
        var var270: Int;
        var map2: LevelMap;
        var eCx2: Int;
        var var291: Int;
        var var55: Bool;
        var var345: Bool;
        var var72: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var76: (Void -> Event);
        var var77: (Void -> Void);
        var oth: tool.Team.TeamIterator;
        var var468: tool.Team;
        var oth1: Entity;
        var var473: Float;
        var var475: Float;
        var var483: Float;
        var var496: Float;
        var var87: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var88: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var propsBump: Float;
        var var553: Int;
        var var573: Float;
        var var89: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var91: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var625: Bool;
        var var657: Float;
        var var659: Float;
        var var669: Float;
        var var684: Float;
        var var690: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var owner4: Entity;
        var item11: tool.InventItem;
        var var717: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var propsPower2: Dynamic;
        var var744: Float;
        var typeof3: Type.ValueType;
        var var870: String;
        var var754: Array<Float>;
        var var767: Float;
        var var776: Float;
        var var781: Float;
        var var794: Float;
        var var809: Float;
        var var827: Float;
        var var843: Float;
        var var851: Float;
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        if (this.item == null) {
            var6 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam881):
                        var13 = enumParam881;
                    case Active(enumParam882):
                        var13 = enumParam882;
                    case Talisman(enumParam883):
                        var13 = enumParam883;
                    case BagItem(enumParam884):
                        var13 = enumParam884;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam885):
                        var13 = enumParam885;
                    case PreciousLoot(enumParam886):
                        var13 = enumParam886;
                    case Meta(enumParam887):
                        var13 = enumParam887;
                    case Perk(enumParam888):
                        var13 = enumParam888;
                    case Skin(enumParam889):
                        var13 = enumParam889;
                    case Head(enumParam890):
                        var13 = enumParam890;
                    case Aspect(enumParam891):
                        var13 = enumParam891;
                    case BossRushStatueUnlock(enumParam892):
                        var13 = enumParam892;
                }
                item4._itemData = dataItem.byId.get(var13);
            }
            var6 = item4._itemData;
        }
        var propsPower: Dynamic = var6.props.power;
        if (propsPower == null) {
            var20 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var20 = cast(propsPower, Float);
                case TBool:
                    var20 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var26):
                    if (var26 != hl.types.ArrayBase) {
                        if (var26 != String) {
                            var20 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var221 = null;
                            } else {
                                var221 = Std.string(propsPower);
                            }
                            var13 = var221.substr(1, 999);
                            var20 = cast(Std.parseInt("0x" + var13), Int);
                        }
                    } else {
                        var29 = propsPower;
                        if (var29.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var131 = var29[0];
                                if (null == null) {
                                    var34 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var141 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var141;
                                    var34 = 0.9 + ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var153 = var131 * var34;
                                if (Type.typeof(var29[0]) == Type.ValueType.TInt) {
                                    var166 = Std.int((var153 > 0.0 ? var153 + 0.5 : (var153 < 0.0 ? var153 - 0.5 : 0.0)));
                                } else {
                                    var166 = var153;
                                }
                                var20 = var166;
                            } else {
                                var20 = var29[0];
                            }
                        } else {
                            if (false) {
                                var20 = (var29[0] + var29[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var182 = var29[0];
                                    var20 = var182 + Math.random() * (var29[1] - var182);
                                } else {
                                    var197 = var29[0];
                                    var34 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var34;
                                    var20 = var197 + ((Std.int(var34) & 1073741823) : Int) % 10007 / 10007.0 * (var29[1] - var197);
                                }
                            }
                        }
                    }
                default:
                    var20 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var20);
        a.addTag(14);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        var isSuccess2: Bool = a.isSuccess();
        if (isSuccess2) {
            if (e._level != null) {
                if (e._level == null) {
                    var45 = null;
                } else {
                    var45 = e._level.map;
                }
                if (var45 != null) {
                    if (e._level == null) {
                        var235 = null;
                    } else {
                        var235 = e._level.map;
                    }
                    eCx = e.cx;
                    var239 = e.cy + 1;
                    if (eCx < 0 || eCx >= var235.wid || var239 < 0 || var239 >= var235.hei || var235.collisions[eCx + var239 * var235.wid] & 1 != 0) {
                        eYr = e.yr;
                        if (e._level == null) {
                            var48 = null;
                        } else {
                            var48 = e._level.map;
                        }
                        var34 = var48.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= var34 && e.dy == 0.0) {
                            var285 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var267 = null;
                                } else {
                                    var267 = e._level.map;
                                }
                                var269 = e.cx;
                                var270 = e.cy;
                                var285 = var269 >= 0 && var269 < var267.wid && var270 >= 0 && var270 < var267.hei && var267.collisions[var269 + var270 * var267.wid] & 512 != 0;
                            } else {
                                var285 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var267 = null;
                            } else {
                                var267 = e._level.map;
                            }
                            var269 = e.cx;
                            var270 = e.cy;
                            var285 = var269 >= 0 && var269 < var267.wid && var270 >= 0 && var270 < var267.hei && var267.collisions[var269 + var270 * var267.wid] & 512 != 0;
                        } else {
                            var285 = false;
                        }
                    }
                } else {
                    var285 = false;
                }
            } else {
                var285 = false;
            }
            if (var285) {
                map2 = this.owner._level.map;
                eCx2 = e.cx;
                var291 = e.cy + 1;
                if (eCx2 >= 0 && eCx2 < map2.wid && var291 >= 0 && var291 < map2.hei) {
                    if (map2.collisions[eCx2 + var291 * map2.wid] & 8 != 0) {
                        if (eCx2 < 0 || eCx2 >= map2.wid || var291 + 1 < 0 || var291 + 1 >= map2.hei || map2.collisions[eCx2 + (var291 + 1) * map2.wid] & 1 != 0) {
                            var55 = eCx2 >= 0 && eCx2 < map2.wid && var291 - 1 >= 0 && var291 - 1 < map2.hei && map2.collisions[eCx2 + (var291 - 1) * map2.wid] & 512 != 0;
                        } else {
                            var55 = true;
                        }
                    } else {
                        var55 = false;
                    }
                } else {
                    var55 = false;
                }
                var345 = !var55;
            } else {
                var345 = false;
            }
            if (var345) {
                this.owner._level.fx.groundStones((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, null, 1.5);
            }
            var p: HParticle = this.owner._level.fx.playAnimOld("fxGiantFist", (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1, cast 1, 1.5, true);
            var audioTmp4 = this.owner._level.lAudio;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/active/active_giant_whistle_hit.wav", hxd.res.Sound) : hxd.res.Sound), e.get_headX(), e.get_headY(), null, null, null);
            this.owner._level.viewport.shakeS(0.0, 4.0, 0.5);
            var var70: Boot = Boot.ME;
            if (this.item == null) {
                var72 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam893):
                            var13 = enumParam893;
                        case Active(enumParam894):
                            var13 = enumParam894;
                        case Talisman(enumParam895):
                            var13 = enumParam895;
                        case BagItem(enumParam896):
                            var13 = enumParam896;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam897):
                            var13 = enumParam897;
                        case PreciousLoot(enumParam898):
                            var13 = enumParam898;
                        case Meta(enumParam899):
                            var13 = enumParam899;
                        case Perk(enumParam900):
                            var13 = enumParam900;
                        case Skin(enumParam901):
                            var13 = enumParam901;
                        case Head(enumParam902):
                            var13 = enumParam902;
                        case Aspect(enumParam903):
                            var13 = enumParam903;
                        case BossRushStatueUnlock(enumParam904):
                            var13 = enumParam904;
                    }
                    item5._itemData = dataItem2.byId.get(var13);
                }
                var72 = item5._itemData;
            }
            var70.slowMo(cast(var72.props.duration2, Float), 0.35, true, null);
            if (this.item == null) {
                var74 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam905):
                            var13 = enumParam905;
                        case Active(enumParam906):
                            var13 = enumParam906;
                        case Talisman(enumParam907):
                            var13 = enumParam907;
                        case BagItem(enumParam908):
                            var13 = enumParam908;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam909):
                            var13 = enumParam909;
                        case PreciousLoot(enumParam910):
                            var13 = enumParam910;
                        case Meta(enumParam911):
                            var13 = enumParam911;
                        case Perk(enumParam912):
                            var13 = enumParam912;
                        case Skin(enumParam913):
                            var13 = enumParam913;
                        case Head(enumParam914):
                            var13 = enumParam914;
                        case Aspect(enumParam915):
                            var13 = enumParam915;
                        case BossRushStatueUnlock(enumParam916):
                            var13 = enumParam916;
                    }
                    item6._itemData = dataItem3.byId.get(var13);
                }
                var74 = item6._itemData;
            }
            e.bump(0.0, -cast(var74.props.bump, Float), null);
            if ((e.life <= 0 || e.destroyed) && Std.random(100) <= 5) {
                var76 = () -> this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/rtc_giant_laugh.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                var77 = var76;
                haxe.Timer.delay(var77, 2);
            }
            var owner3: en.Hero = (cast this.owner : en.Hero);
            if (owner3._team == null) {
                oth = null;
            } else {
                var468 = owner3._team;
                oth = var468.opponentsIterator.reset(var468);
            }
            while (oth.hasNext()) {
                oth1 = oth.next();
                if (oth1 == e) {
                    continue;
                }
                if (e == null) {
                    var473 = 99999.0;
                } else {
                    if (e == null) {
                        var475 = 99999.0;
                    } else {
                        var483 = oth1.cx + oth1.xr - (e.cx + e.xr);
                        var496 = oth1.cy + oth1.yr - 0.020833333333333332 * oth1.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var475 = var483 * var483 + var496 * var496;
                    }
                    var473 = Math.sqrt(var475);
                }
                if (this.item == null) {
                    var87 = null;
                } else {
                    item7 = this.item;
                    if (item7._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = item7.kind;
                        switch (kind5) {
                            case Weapon(enumParam917):
                                var13 = enumParam917;
                            case Active(enumParam918):
                                var13 = enumParam918;
                            case Talisman(enumParam919):
                                var13 = enumParam919;
                            case BagItem(enumParam920):
                                var13 = enumParam920;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam921):
                                var13 = enumParam921;
                            case PreciousLoot(enumParam922):
                                var13 = enumParam922;
                            case Meta(enumParam923):
                                var13 = enumParam923;
                            case Perk(enumParam924):
                                var13 = enumParam924;
                            case Skin(enumParam925):
                                var13 = enumParam925;
                            case Head(enumParam926):
                                var13 = enumParam926;
                            case Aspect(enumParam927):
                                var13 = enumParam927;
                            case BossRushStatueUnlock(enumParam928):
                                var13 = enumParam928;
                        }
                        item7._itemData = dataItem4.byId.get(var13);
                    }
                    var87 = item7._itemData;
                }
                if (cast(var87.props.distance, Float) >= var473) {
                    if (this.item == null) {
                        var88 = null;
                    } else {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam929):
                                    var13 = enumParam929;
                                case Active(enumParam930):
                                    var13 = enumParam930;
                                case Talisman(enumParam931):
                                    var13 = enumParam931;
                                case BagItem(enumParam932):
                                    var13 = enumParam932;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam933):
                                    var13 = enumParam933;
                                case PreciousLoot(enumParam934):
                                    var13 = enumParam934;
                                case Meta(enumParam935):
                                    var13 = enumParam935;
                                case Perk(enumParam936):
                                    var13 = enumParam936;
                                case Skin(enumParam937):
                                    var13 = enumParam937;
                                case Head(enumParam938):
                                    var13 = enumParam938;
                                case Aspect(enumParam939):
                                    var13 = enumParam939;
                                case BossRushStatueUnlock(enumParam940):
                                    var13 = enumParam940;
                            }
                            item8._itemData = dataItem5.byId.get(var13);
                        }
                        var88 = item8._itemData;
                    }
                    propsBump = cast(var88.props.bump, Float);
                    if (oth1 == null) {
                        var553 = e.dir;
                    } else {
                        var553 = ((oth1.cx + oth1.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1);
                    }
                    var573 = propsBump * var553 * (0.8 + Math.random() * 0.3999999999999999);
                    if (this.item == null) {
                        var89 = null;
                    } else {
                        item9 = this.item;
                        if (item9._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = item9.kind;
                            switch (kind7) {
                                case Weapon(enumParam941):
                                    var13 = enumParam941;
                                case Active(enumParam942):
                                    var13 = enumParam942;
                                case Talisman(enumParam943):
                                    var13 = enumParam943;
                                case BagItem(enumParam944):
                                    var13 = enumParam944;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam945):
                                    var13 = enumParam945;
                                case PreciousLoot(enumParam946):
                                    var13 = enumParam946;
                                case Meta(enumParam947):
                                    var13 = enumParam947;
                                case Perk(enumParam948):
                                    var13 = enumParam948;
                                case Skin(enumParam949):
                                    var13 = enumParam949;
                                case Head(enumParam950):
                                    var13 = enumParam950;
                                case Aspect(enumParam951):
                                    var13 = enumParam951;
                                case BossRushStatueUnlock(enumParam952):
                                    var13 = enumParam952;
                            }
                            item9._itemData = dataItem6.byId.get(var13);
                        }
                        var89 = item9._itemData;
                    }
                    oth1.bump(var573, -cast(var89.props.bump, Float) * (0.4 + Math.random() * 0.19999999999999996), null);
                    oth1.setAffectS(8, 0.5);
                }
            }
            if (this.owner._level != null) {
                var91 = 5;
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (null != null) {
                    var625 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var625 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var91 != null) {
                            var625 = infosFlagsProps.gameplayFlags & 1 << cast(var91, Int) != 0;
                        } else {
                            if (null != null) {
                                var625 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var625 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                var625 = false;
            }
            if (var625) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    if (entity == null) {
                        var657 = 99999.0;
                    } else {
                        if (entity == null) {
                            var659 = 99999.0;
                        } else {
                            var669 = e.cx + e.xr - (entity.cx + entity.xr);
                            var684 = e.cy + e.yr - 0.020833333333333332 * e.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                            var659 = var669 * var669 + var684 * var684;
                        }
                        var657 = Math.sqrt(var659);
                    }
                    if (this.item == null) {
                        var690 = null;
                    } else {
                        item10 = this.item;
                        if (item10._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = item10.kind;
                            switch (kind8) {
                                case Weapon(enumParam953):
                                    var13 = enumParam953;
                                case Active(enumParam954):
                                    var13 = enumParam954;
                                case Talisman(enumParam955):
                                    var13 = enumParam955;
                                case BagItem(enumParam956):
                                    var13 = enumParam956;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam957):
                                    var13 = enumParam957;
                                case PreciousLoot(enumParam958):
                                    var13 = enumParam958;
                                case Meta(enumParam959):
                                    var13 = enumParam959;
                                case Perk(enumParam960):
                                    var13 = enumParam960;
                                case Skin(enumParam961):
                                    var13 = enumParam961;
                                case Head(enumParam962):
                                    var13 = enumParam962;
                                case Aspect(enumParam963):
                                    var13 = enumParam963;
                                case BossRushStatueUnlock(enumParam964):
                                    var13 = enumParam964;
                            }
                            item10._itemData = dataItem7.byId.get(var13);
                        }
                        var690 = item10._itemData;
                    }
                    if (var657 < cast(var690.props.distance, Float)) {
                        owner4 = this.owner;
                        item11 = this.item;
                        if (this.item == null) {
                            var717 = null;
                        } else {
                            item12 = this.item;
                            if (item12._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = item12.kind;
                                switch (kind9) {
                                    case Weapon(enumParam965):
                                        var13 = enumParam965;
                                    case Active(enumParam966):
                                        var13 = enumParam966;
                                    case Talisman(enumParam967):
                                        var13 = enumParam967;
                                    case BagItem(enumParam968):
                                        var13 = enumParam968;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam969):
                                        var13 = enumParam969;
                                    case PreciousLoot(enumParam970):
                                        var13 = enumParam970;
                                    case Meta(enumParam971):
                                        var13 = enumParam971;
                                    case Perk(enumParam972):
                                        var13 = enumParam972;
                                    case Skin(enumParam973):
                                        var13 = enumParam973;
                                    case Head(enumParam974):
                                        var13 = enumParam974;
                                    case Aspect(enumParam975):
                                        var13 = enumParam975;
                                    case BossRushStatueUnlock(enumParam976):
                                        var13 = enumParam976;
                                }
                                item12._itemData = dataItem8.byId.get(var13);
                            }
                            var717 = item12._itemData;
                        }
                        propsPower2 = var717.props.power;
                        if (propsPower2 == null) {
                            var744 = 0.0;
                        } else {
                            typeof3 = Type.typeof(propsPower2);
                            switch (typeof3) {
                                case TInt, TFloat:
                                    var744 = cast(propsPower2, Float);
                                case TBool:
                                    var744 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                                case TClass(var750):
                                    if (var750 != hl.types.ArrayBase) {
                                        if (var750 != String) {
                                            var744 = 0.0;
                                        } else {
                                            if (propsPower2 == null) {
                                                var870 = null;
                                            } else {
                                                var870 = Std.string(propsPower2);
                                            }
                                            var744 = cast(Std.parseInt("0x" + var870.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var754 = propsPower2;
                                        if (var754.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var767 = var754[0];
                                                if (null == null) {
                                                    var776 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var781 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var781;
                                                    var776 = 0.9 + ((Std.int(var781) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var794 = var767 * var776;
                                                if (Type.typeof(var754[0]) == Type.ValueType.TInt) {
                                                    var809 = Std.int((var794 > 0.0 ? var794 + 0.5 : (var794 < 0.0 ? var794 - 0.5 : 0.0)));
                                                } else {
                                                    var809 = var794;
                                                }
                                                var744 = var809;
                                            } else {
                                                var744 = var754[0];
                                            }
                                        } else {
                                            if (false) {
                                                var744 = (var754[0] + var754[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var827 = var754[0];
                                                    var744 = var827 + Math.random() * (var754[1] - var827);
                                                } else {
                                                    var843 = var754[0];
                                                    var851 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var851;
                                                    var744 = var843 + ((Std.int(var851) & 1073741823) : Int) % 10007 / 10007.0 * (var754[1] - var843);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var744 = 0.0;
                            }
                        }
                        a = tool.atk.AttackUtils.createFromHeroItem(owner4, item11, var744);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
        } else {
            this.fail();
        }
    }

    public override function getCLID(): Int {
        return pow.GiantWhistle.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.GiantWhistle.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }
}
