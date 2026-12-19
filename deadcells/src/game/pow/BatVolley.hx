// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.Lib;

class BatVolley extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.BatVolley);

    public var leftToThrow: Int;
    public var spawnOrder: Array<Int>;

    public function new(o: Entity, i: tool.InventItem) {
        this.leftToThrow = 0;
        super(o, i);
        var spd: Float = 1.1;
        var play2: AnimManager = this.owner.spr.get_anim().play("AtkBatVolley", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd / 2.0 - 0.05;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var28: String;
        var cdInst: tool.Cooldown.CdInst;
        if (this.item == null) {
            var24 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam115):
                        var28 = enumParam115;
                    case Active(enumParam116):
                        var28 = enumParam116;
                    case Talisman(enumParam117):
                        var28 = enumParam117;
                    case BagItem(enumParam118):
                        var28 = enumParam118;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam119):
                        var28 = enumParam119;
                    case PreciousLoot(enumParam120):
                        var28 = enumParam120;
                    case Meta(enumParam121):
                        var28 = enumParam121;
                    case Perk(enumParam122):
                        var28 = enumParam122;
                    case Skin(enumParam123):
                        var28 = enumParam123;
                    case Head(enumParam124):
                        var28 = enumParam124;
                    case Aspect(enumParam125):
                        var28 = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        var28 = enumParam126;
                }
                item3._itemData = dataItem.byId.get(var28);
            }
            var24 = (cast item3._itemData);
        }
        super.setDurationS(d + cast(var24.props.duration, Float));
        (cast this.owner : en.Hero).lockControlsS(d + 0.05);
        var cd2: tool.Cooldown = this.cd;
        var var87: Float = Math.ffloor(14.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(257949696);
        if (get2 != null && var87 < get2.frames && false) {
        } else {
            if (var87 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var87;
                } else {
                    cdInst = new tool.Cooldown.CdInst(257949696, var87);
                    cd2.fastCheck.set(257949696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var p: HSprite = this.owner._level.fx.playWeaponFx(o, "fxBatVolley", spd, null, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/weapon/purpleDLC_BatFlock.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "casting") {
            this.initThrowBat();
        } else {
            if (k == "bat") {
                this.throwBat();
            }
        }
    }

    public function initThrowBat(): Void {
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var var11: String;
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam222):
                        var11 = enumParam222;
                    case Active(enumParam223):
                        var11 = enumParam223;
                    case Talisman(enumParam224):
                        var11 = enumParam224;
                    case BagItem(enumParam225):
                        var11 = enumParam225;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam226):
                        var11 = enumParam226;
                    case PreciousLoot(enumParam227):
                        var11 = enumParam227;
                    case Meta(enumParam228):
                        var11 = enumParam228;
                    case Perk(enumParam229):
                        var11 = enumParam229;
                    case Skin(enumParam230):
                        var11 = enumParam230;
                    case Head(enumParam231):
                        var11 = enumParam231;
                    case Aspect(enumParam232):
                        var11 = enumParam232;
                    case BossRushStatueUnlock(enumParam233):
                        var11 = enumParam233;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = (cast item3._itemData);
        }
        var propsCount: Null<Int> = var5.props.count;
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var16 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam234):
                        var11 = enumParam234;
                    case Active(enumParam235):
                        var11 = enumParam235;
                    case Talisman(enumParam236):
                        var11 = enumParam236;
                    case BagItem(enumParam237):
                        var11 = enumParam237;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam238):
                        var11 = enumParam238;
                    case PreciousLoot(enumParam239):
                        var11 = enumParam239;
                    case Meta(enumParam240):
                        var11 = enumParam240;
                    case Perk(enumParam241):
                        var11 = enumParam241;
                    case Skin(enumParam242):
                        var11 = enumParam242;
                    case Head(enumParam243):
                        var11 = enumParam243;
                    case Aspect(enumParam244):
                        var11 = enumParam244;
                    case BossRushStatueUnlock(enumParam245):
                        var11 = enumParam245;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var16 = (cast item4._itemData);
        }
        owner2.lockControlsS(cast(propsCount, Int) * cast(var16.props.castTime, Float));
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var21 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam246):
                        var11 = enumParam246;
                    case Active(enumParam247):
                        var11 = enumParam247;
                    case Talisman(enumParam248):
                        var11 = enumParam248;
                    case BagItem(enumParam249):
                        var11 = enumParam249;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam250):
                        var11 = enumParam250;
                    case PreciousLoot(enumParam251):
                        var11 = enumParam251;
                    case Meta(enumParam252):
                        var11 = enumParam252;
                    case Perk(enumParam253):
                        var11 = enumParam253;
                    case Skin(enumParam254):
                        var11 = enumParam254;
                    case Head(enumParam255):
                        var11 = enumParam255;
                    case Aspect(enumParam256):
                        var11 = enumParam256;
                    case BossRushStatueUnlock(enumParam257):
                        var11 = enumParam257;
                }
                item5._itemData = dataItem3.byId.get(var11);
            }
            var21 = (cast item5._itemData);
        }
        this.leftToThrow = cast(var21.props.count, Int);
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var22 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam258):
                        var11 = enumParam258;
                    case Active(enumParam259):
                        var11 = enumParam259;
                    case Talisman(enumParam260):
                        var11 = enumParam260;
                    case BagItem(enumParam261):
                        var11 = enumParam261;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam262):
                        var11 = enumParam262;
                    case PreciousLoot(enumParam263):
                        var11 = enumParam263;
                    case Meta(enumParam264):
                        var11 = enumParam264;
                    case Perk(enumParam265):
                        var11 = enumParam265;
                    case Skin(enumParam266):
                        var11 = enumParam266;
                    case Head(enumParam267):
                        var11 = enumParam267;
                    case Aspect(enumParam268):
                        var11 = enumParam268;
                    case BossRushStatueUnlock(enumParam269):
                        var11 = enumParam269;
                }
                item6._itemData = dataItem4.byId.get(var11);
            }
            var22 = (cast item6._itemData);
        }
        var propsCount2: Int = cast(var22.props.count, Int);
        var var23: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            var23[propsCount2 - 1] = cast(null, Int);
        }
        this.spawnOrder = var23;
        var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var29 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam270):
                        var11 = enumParam270;
                    case Active(enumParam271):
                        var11 = enumParam271;
                    case Talisman(enumParam272):
                        var11 = enumParam272;
                    case BagItem(enumParam273):
                        var11 = enumParam273;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam274):
                        var11 = enumParam274;
                    case PreciousLoot(enumParam275):
                        var11 = enumParam275;
                    case Meta(enumParam276):
                        var11 = enumParam276;
                    case Perk(enumParam277):
                        var11 = enumParam277;
                    case Skin(enumParam278):
                        var11 = enumParam278;
                    case Head(enumParam279):
                        var11 = enumParam279;
                    case Aspect(enumParam280):
                        var11 = enumParam280;
                    case BossRushStatueUnlock(enumParam281):
                        var11 = enumParam281;
                }
                item7._itemData = dataItem5.byId.get(var11);
            }
            var29 = (cast item7._itemData);
        }
        var propsCount3: Null<Int> = var29.props.count;
        for (i in 0...cast(propsCount3, Int)) {
            this.spawnOrder[i] = i;
        }
        Lib.shuffleVector((cast this.spawnOrder : Array<Dynamic>), Std.random);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var174: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var174 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam282):
                        var11 = enumParam282;
                    case Active(enumParam283):
                        var11 = enumParam283;
                    case Talisman(enumParam284):
                        var11 = enumParam284;
                    case BagItem(enumParam285):
                        var11 = enumParam285;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam286):
                        var11 = enumParam286;
                    case PreciousLoot(enumParam287):
                        var11 = enumParam287;
                    case Meta(enumParam288):
                        var11 = enumParam288;
                    case Perk(enumParam289):
                        var11 = enumParam289;
                    case Skin(enumParam290):
                        var11 = enumParam290;
                    case Head(enumParam291):
                        var11 = enumParam291;
                    case Aspect(enumParam292):
                        var11 = enumParam292;
                    case BossRushStatueUnlock(enumParam293):
                        var11 = enumParam293;
                }
                item8._itemData = dataItem6.byId.get(var11);
            }
            var174 = (cast item8._itemData);
        }
        var var205: Float = Math.ffloor(cast(var174.props.castTime, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1954545664);
        if (get2 != null && var205 < get2.frames && false) {
        } else {
            if (var205 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var205;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(-1954545664, var205);
                    cd2.fastCheck.set(-1954545664, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function throwBat(): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var var11: String;
        if (this.item == null) {
            var5 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam397):
                        var11 = enumParam397;
                    case Active(enumParam398):
                        var11 = enumParam398;
                    case Talisman(enumParam399):
                        var11 = enumParam399;
                    case BagItem(enumParam400):
                        var11 = enumParam400;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam401):
                        var11 = enumParam401;
                    case PreciousLoot(enumParam402):
                        var11 = enumParam402;
                    case Meta(enumParam403):
                        var11 = enumParam403;
                    case Perk(enumParam404):
                        var11 = enumParam404;
                    case Skin(enumParam405):
                        var11 = enumParam405;
                    case Head(enumParam406):
                        var11 = enumParam406;
                    case Aspect(enumParam407):
                        var11 = enumParam407;
                    case BossRushStatueUnlock(enumParam408):
                        var11 = enumParam408;
                }
                item4._itemData = dataItem.byId.get(var11);
            }
            var5 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var5.props.power);
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float;
        if (this.owner.dir == 1) {
            ang = 0.0;
        } else {
            ang = Math.PI;
        }
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var21 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam409):
                        var11 = enumParam409;
                    case Active(enumParam410):
                        var11 = enumParam410;
                    case Talisman(enumParam411):
                        var11 = enumParam411;
                    case BagItem(enumParam412):
                        var11 = enumParam412;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam413):
                        var11 = enumParam413;
                    case PreciousLoot(enumParam414):
                        var11 = enumParam414;
                    case Meta(enumParam415):
                        var11 = enumParam415;
                    case Perk(enumParam416):
                        var11 = enumParam416;
                    case Skin(enumParam417):
                        var11 = enumParam417;
                    case Head(enumParam418):
                        var11 = enumParam418;
                    case Aspect(enumParam419):
                        var11 = enumParam419;
                    case BossRushStatueUnlock(enumParam420):
                        var11 = enumParam420;
                }
                item5._itemData = dataItem2.byId.get(var11);
            }
            var21 = (cast item5._itemData);
        }
        var b: en.bu.BatVolleyBullet = new en.bu.BatVolleyBullet(owner3, atk, ang, cast(var21.props.speed, Float), this.owner.dir, this.item.hasAffix("BigBrains"));
        b.init();
        b.sprScaleY *= this.owner.dir;
        b.sprScaleX *= this.owner.dir;
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var28 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam421):
                        var11 = enumParam421;
                    case Active(enumParam422):
                        var11 = enumParam422;
                    case Talisman(enumParam423):
                        var11 = enumParam423;
                    case BagItem(enumParam424):
                        var11 = enumParam424;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam425):
                        var11 = enumParam425;
                    case PreciousLoot(enumParam426):
                        var11 = enumParam426;
                    case Meta(enumParam427):
                        var11 = enumParam427;
                    case Perk(enumParam428):
                        var11 = enumParam428;
                    case Skin(enumParam429):
                        var11 = enumParam429;
                    case Head(enumParam430):
                        var11 = enumParam430;
                    case Aspect(enumParam431):
                        var11 = enumParam431;
                    case BossRushStatueUnlock(enumParam432):
                        var11 = enumParam432;
                }
                item6._itemData = dataItem3.byId.get(var11);
            }
            var28 = (cast item6._itemData);
        }
        var propsRange2: Null<Float> = var28.props.range;
        var var156: Int = this.spawnOrder[this.leftToThrow];
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var31 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam433):
                        var11 = enumParam433;
                    case Active(enumParam434):
                        var11 = enumParam434;
                    case Talisman(enumParam435):
                        var11 = enumParam435;
                    case BagItem(enumParam436):
                        var11 = enumParam436;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam437):
                        var11 = enumParam437;
                    case PreciousLoot(enumParam438):
                        var11 = enumParam438;
                    case Meta(enumParam439):
                        var11 = enumParam439;
                    case Perk(enumParam440):
                        var11 = enumParam440;
                    case Skin(enumParam441):
                        var11 = enumParam441;
                    case Head(enumParam442):
                        var11 = enumParam442;
                    case Aspect(enumParam443):
                        var11 = enumParam443;
                    case BossRushStatueUnlock(enumParam444):
                        var11 = enumParam444;
                }
                item7._itemData = dataItem4.byId.get(var11);
            }
            var31 = (cast item7._itemData);
        }
        var propsRange: Null<Float> = var31.props.range;
        var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var33 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item8.kind;
                switch (kind6) {
                    case Weapon(enumParam445):
                        var11 = enumParam445;
                    case Active(enumParam446):
                        var11 = enumParam446;
                    case Talisman(enumParam447):
                        var11 = enumParam447;
                    case BagItem(enumParam448):
                        var11 = enumParam448;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam449):
                        var11 = enumParam449;
                    case PreciousLoot(enumParam450):
                        var11 = enumParam450;
                    case Meta(enumParam451):
                        var11 = enumParam451;
                    case Perk(enumParam452):
                        var11 = enumParam452;
                    case Skin(enumParam453):
                        var11 = enumParam453;
                    case Head(enumParam454):
                        var11 = enumParam454;
                    case Aspect(enumParam455):
                        var11 = enumParam455;
                    case BossRushStatueUnlock(enumParam456):
                        var11 = enumParam456;
                }
                item8._itemData = dataItem5.byId.get(var11);
            }
            var33 = (cast item8._itemData);
        }
        var var212: Float = cast(propsRange2, Float) - var156 * (cast(propsRange, Float) / cast(var33.props.count, Int));
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var38 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item9.kind;
                switch (kind7) {
                    case Weapon(enumParam457):
                        var11 = enumParam457;
                    case Active(enumParam458):
                        var11 = enumParam458;
                    case Talisman(enumParam459):
                        var11 = enumParam459;
                    case BagItem(enumParam460):
                        var11 = enumParam460;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam461):
                        var11 = enumParam461;
                    case PreciousLoot(enumParam462):
                        var11 = enumParam462;
                    case Meta(enumParam463):
                        var11 = enumParam463;
                    case Perk(enumParam464):
                        var11 = enumParam464;
                    case Skin(enumParam465):
                        var11 = enumParam465;
                    case Head(enumParam466):
                        var11 = enumParam466;
                    case Aspect(enumParam467):
                        var11 = enumParam467;
                    case BossRushStatueUnlock(enumParam468):
                        var11 = enumParam468;
                }
                item9._itemData = dataItem6.byId.get(var11);
            }
            var38 = (cast item9._itemData);
        }
        var diffHeight: Float = (var212 - cast(var38.props.offsetY, Float)) * 24.0;
        var var243: Float = b.cx + b.xr;
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var39 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item10.kind;
                switch (kind8) {
                    case Weapon(enumParam469):
                        var11 = enumParam469;
                    case Active(enumParam470):
                        var11 = enumParam470;
                    case Talisman(enumParam471):
                        var11 = enumParam471;
                    case BagItem(enumParam472):
                        var11 = enumParam472;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam473):
                        var11 = enumParam473;
                    case PreciousLoot(enumParam474):
                        var11 = enumParam474;
                    case Meta(enumParam475):
                        var11 = enumParam475;
                    case Perk(enumParam476):
                        var11 = enumParam476;
                    case Skin(enumParam477):
                        var11 = enumParam477;
                    case Head(enumParam478):
                        var11 = enumParam478;
                    case Aspect(enumParam479):
                        var11 = enumParam479;
                    case BossRushStatueUnlock(enumParam480):
                        var11 = enumParam480;
                }
                item10._itemData = dataItem7.byId.get(var11);
            }
            var39 = (cast item10._itemData);
        }
        b.setPosPixel(var243 * 24.0 + Std.random(Std.int(24.0 * cast(var39.props.offsetX, Float))), (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
        b.pierceCount += 99999;
        b.ignoreWalls = false;
        b.maxDist = 2399976.0;
        var leftToThrow2: Int = this.leftToThrow;
        var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var47 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = item11.kind;
                switch (kind9) {
                    case Weapon(enumParam481):
                        var11 = enumParam481;
                    case Active(enumParam482):
                        var11 = enumParam482;
                    case Talisman(enumParam483):
                        var11 = enumParam483;
                    case BagItem(enumParam484):
                        var11 = enumParam484;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam485):
                        var11 = enumParam485;
                    case PreciousLoot(enumParam486):
                        var11 = enumParam486;
                    case Meta(enumParam487):
                        var11 = enumParam487;
                    case Perk(enumParam488):
                        var11 = enumParam488;
                    case Skin(enumParam489):
                        var11 = enumParam489;
                    case Head(enumParam490):
                        var11 = enumParam490;
                    case Aspect(enumParam491):
                        var11 = enumParam491;
                    case BossRushStatueUnlock(enumParam492):
                        var11 = enumParam492;
                }
                item11._itemData = dataItem8.byId.get(var11);
            }
            var47 = (cast item11._itemData);
        }
        if (leftToThrow2 == var47.props.count || this.leftToThrow == 1) {
            var audioTmp2 = this.owner._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            var e: Event = audioTmp2.playEventOn((cast loaderTmp2.loadCache("sfx/weapon/purpleDLC_BatFlock_Loop.wav", hxd.res.Sound) : hxd.res.Sound), b, 0.3, null, null);
            e.holdWhile(() -> !b.destroyed, true, 0.2, null);
        }
        this.leftToThrow--;
        var dooku: Array<en.mob.boss.Dooku> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 35699);
        if (dooku.length > 0) {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam493):
                    var11 = enumParam493;
                case Active(enumParam494):
                    var11 = enumParam494;
                case Talisman(enumParam495):
                    var11 = enumParam495;
                case BagItem(enumParam496):
                    var11 = enumParam496;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam497):
                    var11 = enumParam497;
                case PreciousLoot(enumParam498):
                    var11 = enumParam498;
                case Meta(enumParam499):
                    var11 = enumParam499;
                case Perk(enumParam500):
                    var11 = enumParam500;
                case Skin(enumParam501):
                    var11 = enumParam501;
                case Head(enumParam502):
                    var11 = enumParam502;
                case Aspect(enumParam503):
                    var11 = enumParam503;
                case BossRushStatueUnlock(enumParam504):
                    var11 = enumParam504;
            }
            dooku[0].onHeroUseSkill(var11);
        }
        if (this.leftToThrow > 0) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var68: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var68 = null;
            } else {
                var item12: tool.InventItem;
                item12 = this.item;
                if (item12._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem9 = Data.item;
                    var kind10: tool.InventItemKind;
                    kind10 = item12.kind;
                    switch (kind10) {
                        case Weapon(enumParam505):
                            var11 = enumParam505;
                        case Active(enumParam506):
                            var11 = enumParam506;
                        case Talisman(enumParam507):
                            var11 = enumParam507;
                        case BagItem(enumParam508):
                            var11 = enumParam508;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam509):
                            var11 = enumParam509;
                        case PreciousLoot(enumParam510):
                            var11 = enumParam510;
                        case Meta(enumParam511):
                            var11 = enumParam511;
                        case Perk(enumParam512):
                            var11 = enumParam512;
                        case Skin(enumParam513):
                            var11 = enumParam513;
                        case Head(enumParam514):
                            var11 = enumParam514;
                        case Aspect(enumParam515):
                            var11 = enumParam515;
                        case BossRushStatueUnlock(enumParam516):
                            var11 = enumParam516;
                    }
                    item12._itemData = dataItem9.byId.get(var11);
                }
                var68 = (cast item12._itemData);
            }
            var var379: Float = Math.ffloor(cast(var68.props.castTime, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1954545664);
            if (get2 != null && var379 < get2.frames && false) {
            } else {
                if (var379 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var379;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(-1954545664, var379);
                        cd2.fastCheck.set(-1954545664, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return pow.BatVolley.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.leftToThrow = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
