// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class Wings extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Wings);

    public var targetCy: Int;
    public var isHovering: Bool;
    public var lastFrameDy: Int;

    public function new(owner: Entity, i: tool.InventItem) {
        this.lastFrameDy = 0;
        this.isHovering = true;
        super(owner, i);
        this.targetCy = owner.cy;
        (cast this.owner : en.Hero).airControl();
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String;
        if (this.item == null) {
            var9 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam155):
                        var14 = enumParam155;
                    case Active(enumParam156):
                        var14 = enumParam156;
                    case Talisman(enumParam157):
                        var14 = enumParam157;
                    case BagItem(enumParam158):
                        var14 = enumParam158;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam159):
                        var14 = enumParam159;
                    case PreciousLoot(enumParam160):
                        var14 = enumParam160;
                    case Meta(enumParam161):
                        var14 = enumParam161;
                    case Perk(enumParam162):
                        var14 = enumParam162;
                    case Skin(enumParam163):
                        var14 = enumParam163;
                    case Head(enumParam164):
                        var14 = enumParam164;
                    case Aspect(enumParam165):
                        var14 = enumParam165;
                    case BossRushStatueUnlock(enumParam166):
                        var14 = enumParam166;
                }
                item3._itemData = dataItem.byId.get(var14);
            }
            var9 = item3._itemData;
        }
        var d: Float = super.getModifiedDuration(cast(var9.props.duration, Float));
        owner.setAffectS(61, d);
        owner.setAffectS(13, d);
        super.setDurationS(d);
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        Boot.ME.slowMo(0.4, 0.3, null, null);
        this.owner._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(owner._level, owner.get_shootX(), owner.get_shootY(), 826611, 48.0, 0.8, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_feather_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var audioTmp2 = this.owner._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_feather_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(() -> !this.destroyed, true, 0.0, null);
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.cleanSignal.add(this.destroy, true, null, null);
        heroSignals.startHoldPullSignal.add(this.destroy, true, null, null);
        heroSignals.startClimbingSignal.add(this.onOwnerStartClimbing, true, null, null);
        heroSignals.jumpSignal.add(this.onOwnerJump, null, null, null);
        heroSignals.touchGroundSignal.add(this.onOwnerTouchGround, null, null, null);
        heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
        heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        heroSignals.diveAttackLandSignal.add(this.onOwnerDiveAttackLand, null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (!atk.hasTag(17)) {
            return;
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var18: String;
        if (this.item == null) {
            var12 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam967):
                        var18 = enumParam967;
                    case Active(enumParam968):
                        var18 = enumParam968;
                    case Talisman(enumParam969):
                        var18 = enumParam969;
                    case BagItem(enumParam970):
                        var18 = enumParam970;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam971):
                        var18 = enumParam971;
                    case PreciousLoot(enumParam972):
                        var18 = enumParam972;
                    case Meta(enumParam973):
                        var18 = enumParam973;
                    case Perk(enumParam974):
                        var18 = enumParam974;
                    case Skin(enumParam975):
                        var18 = enumParam975;
                    case Head(enumParam976):
                        var18 = enumParam976;
                    case Aspect(enumParam977):
                        var18 = enumParam977;
                    case BossRushStatueUnlock(enumParam978):
                        var18 = enumParam978;
                }
                item4._itemData = dataItem.byId.get(var18);
            }
            var12 = item4._itemData;
        }
        var dotDmg: Float = owner2.getDoTValue(item3, var12.props.dps2, target, null);
        target.setAffectS(91, cast 3, dotDmg, null);
        var owner4: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var var128: tool.Team = owner4._team;
            e = var128.opponentsIterator.reset(var128);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var43: Bool;
            if (e1 != target && Std.is(e1, en.Mob)) {
                var var133: Float;
                if (e1 == null) {
                    var133 = 99999.0;
                } else {
                    var var134: Float;
                    if (e1 == null) {
                        var134 = 99999.0;
                    } else {
                        var targetCx2: Int;
                        targetCx2 = target.cx;
                        var targetCx: Float;
                        targetCx = target.cx;
                        var targetXr: Float;
                        targetXr = target.xr;
                        var var137: Float;
                        var137 = targetCx + target.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var141: Float;
                        var141 = var137 - (e1Cx2 + e1.xr);
                        var targetCy: Int;
                        targetCy = target.cy;
                        var targetCy2: Float;
                        targetCy2 = target.cy;
                        var targetYr: Float;
                        targetYr = target.yr;
                        var var145: Float;
                        var145 = targetCy2 + target.yr;
                        var targetHei: Float;
                        targetHei = target.hei;
                        var var147: Float;
                        var147 = var145 - 0.020833333333333332 * target.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var151: Float;
                        var151 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var153: Float;
                        var153 = var151 - 0.020833333333333332 * e1.hei;
                        var134 = var141 * var141 + (var147 - var153) * (var147 - var153);
                    }
                    var133 = Math.sqrt(var134);
                }
                var var42: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var42 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    if (item5._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam979):
                                var18 = enumParam979;
                            case Active(enumParam980):
                                var18 = enumParam980;
                            case Talisman(enumParam981):
                                var18 = enumParam981;
                            case BagItem(enumParam982):
                                var18 = enumParam982;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam983):
                                var18 = enumParam983;
                            case PreciousLoot(enumParam984):
                                var18 = enumParam984;
                            case Meta(enumParam985):
                                var18 = enumParam985;
                            case Perk(enumParam986):
                                var18 = enumParam986;
                            case Skin(enumParam987):
                                var18 = enumParam987;
                            case Head(enumParam988):
                                var18 = enumParam988;
                            case Aspect(enumParam989):
                                var18 = enumParam989;
                            case BossRushStatueUnlock(enumParam990):
                                var18 = enumParam990;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(var18);
                    }
                    var42 = item5._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var42.props;
                var43 = var133 > cast(var42.props.distance, Float);
            } else {
                var43 = true;
            }
            var var779: Bool;
            if (!var43) {
                var is2: Bool = Std.is(e1, en.inter.Door);
                var var51: Bool;
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var51 = false;
                } else {
                    var var49: LevelMap;
                    if (target._level == null) {
                        var49 = null;
                    } else {
                        var49 = target._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var49.wid && e1Cy3 >= 0 && e1Cy3 < var49.hei) {
                        var wid2: Int;
                        wid2 = var49.wid;
                        var51 = var49.collisions[e1Cx3 + e1Cy3 * var49.wid] & 1 != 0;
                    } else {
                        var51 = true;
                    }
                }
                var var212: Bool;
                if (var51) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var202: Int;
                    var202 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var212 = target.sightCheckCase(var202, e1.cy, false, null) || target.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var targetCx3: Int;
                    targetCx3 = target.cx;
                    var targetCx4: Float;
                    targetCx4 = target.cx;
                    var targetXr2: Float;
                    targetXr2 = target.xr;
                    var var221: Int;
                    var221 = Std.int((targetCx4 + target.xr) * 24.0 / 24.0);
                    var targetCy3: Int;
                    targetCy3 = target.cy;
                    var targetCy4: Float;
                    targetCy4 = target.cy;
                    var targetYr2: Float;
                    targetYr2 = target.yr;
                    var var227: Float;
                    var227 = (targetCy4 + target.yr) * 24.0;
                    var targetHei2: Float;
                    targetHei2 = target.hei;
                    var var234: Int;
                    var234 = Std.int((var227 - target.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var243: Int;
                    var243 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var249: Float;
                    var249 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var256: Int;
                    var256 = Std.int((var249 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var257: Int;
                        var257 = var221;
                        var var61: Int;
                        var61 = var234;
                        var var62: Int;
                        var62 = var243;
                        var var63: Int;
                        var63 = var256;
                        var var259: LevelMap;
                        if (target._level == null) {
                            var259 = null;
                        } else {
                            var259 = target._level.map;
                        }
                        var var54: LevelMap;
                        var var297: Array<Int>;
                        var var298: Int;
                        var var300: Int;
                        var var302: Int;
                        var var69: Bool;
                        if (var221 >= 0 && var221 < var259.wid && var234 >= 0 && var234 < var259.hei) {
                            var var278: Bool;
                            if (var221 >= 0 && var221 < var259.wid && var234 >= 0 && var234 < var259.hei) {
                                var wid3: Int;
                                wid3 = var259.wid;
                                var278 = var259.collisions[var221 + var234 * var259.wid] & 1 != 0;
                            } else {
                                var278 = true;
                            }
                            if (var278) {
                                var wid5: Int;
                                wid5 = var259.wid;
                                if (var259.collisions[var221 + var234 * var259.wid] & 4 == 0) {
                                    if (false) {
                                        if (target._level == null) {
                                            var54 = null;
                                        } else {
                                            var54 = target._level.map;
                                        }
                                        if (var221 >= 0 && var221 < var54.wid && var234 >= 0 && var234 < var54.hei) {
                                            var297 = var54.collisions;
                                            var298 = var54.wid;
                                            var300 = var221 + var234 * var298;
                                            var302 = var297[var300];
                                            if (var302 & 8 != 0) {
                                                if (var221 < 0 || var221 >= var54.wid || var234 + 1 < 0 || var234 + 1 >= var54.hei || var54.collisions[var221 + (var234 + 1) * var54.wid] & 1 != 0) {
                                                    var69 = var221 >= 0 && var221 < var54.wid && var234 - 1 >= 0 && var234 - 1 < var54.hei && var54.collisions[var221 + (var234 - 1) * var54.wid] & 512 != 0;
                                                } else {
                                                    var69 = true;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                } else {
                                    var69 = true;
                                }
                            } else {
                                var69 = true;
                            }
                        } else {
                            if (false) {
                                if (target._level == null) {
                                    var54 = null;
                                } else {
                                    var54 = target._level.map;
                                }
                                if (var221 >= 0 && var221 < var54.wid && var234 >= 0 && var234 < var54.hei) {
                                    var297 = var54.collisions;
                                    var298 = var54.wid;
                                    var300 = var221 + var234 * var298;
                                    var302 = var297[var300];
                                    if (var302 & 8 != 0) {
                                        if (var221 < 0 || var221 >= var54.wid || var234 + 1 < 0 || var234 + 1 >= var54.hei || var54.collisions[var221 + (var234 + 1) * var54.wid] & 1 != 0) {
                                            var69 = var221 >= 0 && var221 < var54.wid && var234 - 1 >= 0 && var234 - 1 < var54.hei && var54.collisions[var221 + (var234 - 1) * var54.wid] & 512 != 0;
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                } else {
                                    var69 = false;
                                }
                            } else {
                                var69 = false;
                            }
                        }
                        var var72: Bool;
                        if (!var69) {
                            var var345: LevelMap;
                            if (target._level == null) {
                                var345 = null;
                            } else {
                                var345 = target._level.map;
                            }
                            var var347: Int;
                            var347 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var345.wid;
                            var var350: Int;
                            var350 = var221 + var234 * var345.wid;
                            if (var350 >= var345.fastSpots.length) {
                                var72 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var345.fastSpots;
                                var var73: SpotFlags;
                                var73 = var345.fastSpots[var350];
                                if (var73 != null) {
                                    var var356: Int;
                                    if (var347 > 31) {
                                        var356 = var73.high;
                                    } else {
                                        var356 = var73.low;
                                    }
                                    var72 = var356 & 1 << var347 != 0;
                                } else {
                                    var72 = false;
                                }
                            }
                        } else {
                            var72 = true;
                        }
                        var var472: Bool;
                        if (var72) {
                            var var362: LevelMap;
                            if (target._level == null) {
                                var362 = null;
                            } else {
                                var362 = target._level.map;
                            }
                            var var67: LevelMap;
                            var var403: Array<Int>;
                            var var404: Int;
                            var var406: Int;
                            var var408: Int;
                            var var75: Bool;
                            if (var243 >= 0 && var243 < var362.wid && var256 >= 0 && var256 < var362.hei) {
                                var var384: Bool;
                                if (var243 >= 0 && var243 < var362.wid && var256 >= 0 && var256 < var362.hei) {
                                    var wid7: Int;
                                    wid7 = var362.wid;
                                    var384 = var362.collisions[var243 + var256 * var362.wid] & 1 != 0;
                                } else {
                                    var384 = true;
                                }
                                if (var384) {
                                    var wid8: Int;
                                    wid8 = var362.wid;
                                    if (var362.collisions[var243 + var256 * var362.wid] & 4 == 0) {
                                        if (false) {
                                            if (target._level == null) {
                                                var67 = null;
                                            } else {
                                                var67 = target._level.map;
                                            }
                                            if (var243 >= 0 && var243 < var67.wid && var256 >= 0 && var256 < var67.hei) {
                                                var403 = var67.collisions;
                                                var404 = var67.wid;
                                                var406 = var243 + var256 * var404;
                                                var408 = var403[var406];
                                                if (var408 & 8 != 0) {
                                                    if (var243 < 0 || var243 >= var67.wid || var256 + 1 < 0 || var256 + 1 >= var67.hei || var67.collisions[var243 + (var256 + 1) * var67.wid] & 1 != 0) {
                                                        var75 = var243 >= 0 && var243 < var67.wid && var256 - 1 >= 0 && var256 - 1 < var67.hei && var67.collisions[var243 + (var256 - 1) * var67.wid] & 512 != 0;
                                                    } else {
                                                        var75 = true;
                                                    }
                                                } else {
                                                    var75 = false;
                                                }
                                            } else {
                                                var75 = false;
                                            }
                                        } else {
                                            var75 = false;
                                        }
                                    } else {
                                        var75 = true;
                                    }
                                } else {
                                    var75 = true;
                                }
                            } else {
                                if (false) {
                                    if (target._level == null) {
                                        var67 = null;
                                    } else {
                                        var67 = target._level.map;
                                    }
                                    if (var243 >= 0 && var243 < var67.wid && var256 >= 0 && var256 < var67.hei) {
                                        var403 = var67.collisions;
                                        var404 = var67.wid;
                                        var406 = var243 + var256 * var404;
                                        var408 = var403[var406];
                                        if (var408 & 8 != 0) {
                                            if (var243 < 0 || var243 >= var67.wid || var256 + 1 < 0 || var256 + 1 >= var67.hei || var67.collisions[var243 + (var256 + 1) * var67.wid] & 1 != 0) {
                                                var75 = var243 >= 0 && var243 < var67.wid && var256 - 1 >= 0 && var256 - 1 < var67.hei && var67.collisions[var243 + (var256 - 1) * var67.wid] & 512 != 0;
                                            } else {
                                                var75 = true;
                                            }
                                        } else {
                                            var75 = false;
                                        }
                                    } else {
                                        var75 = false;
                                    }
                                } else {
                                    var75 = false;
                                }
                            }
                            var var76: Bool;
                            if (!var75) {
                                var var453: LevelMap;
                                if (target._level == null) {
                                    var453 = null;
                                } else {
                                    var453 = target._level.map;
                                }
                                var var455: Int;
                                var455 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var453.wid;
                                var var458: Int;
                                var458 = var243 + var256 * var453.wid;
                                if (var458 >= var453.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var453.fastSpots;
                                    var var463: SpotFlags;
                                    var463 = var453.fastSpots[var458];
                                    if (var463 != null) {
                                        var var467: Int;
                                        if (var455 > 31) {
                                            var467 = var463.high;
                                        } else {
                                            var467 = var463.low;
                                        }
                                        var76 = var467 & 1 << var455 != 0;
                                    } else {
                                        var76 = false;
                                    }
                                }
                            } else {
                                var76 = true;
                            }
                            var472 = !var76;
                        } else {
                            var472 = true;
                        }
                        if (var472) {
                            var212 = false;
                        } else {
                            var var475: Int;
                            var475 = var256 - var234;
                            var var476: Int;
                            var476 = var243 - var221;
                            var var478: Int;
                            var478 = (var475 < 0 ? -var475 : var475);
                            var var480: Int;
                            var480 = (var476 < 0 ? -var476 : var476);
                            var var481: Bool;
                            var481 = var478 > var480;
                            if (var478 > var480) {
                                var257 = var234;
                                var61 = var221;
                                var62 = var256;
                                var63 = var243;
                            }
                            if (var62 < var257) {
                                var var482: Int;
                                var482 = var257;
                                var257 = var62;
                                var62 = var482;
                                var var483: Int;
                                var483 = var61;
                                var61 = var63;
                                var63 = var483;
                            }
                            var var484: Int;
                            var484 = var62 - var257;
                            var var485: Int;
                            var485 = var63 - var61;
                            var var487: Int;
                            var487 = Math.floor((var63 - var61 < 0 ? -var485 : var485));
                            var var491: Int;
                            var491 = Math.floor(var484 / 2.0);
                            var var80: Int;
                            var80 = var61;
                            var var81: Int;
                            var81 = (var61 < var63 ? 1 : -1);
                            var var492: Bool;
                            var492 = true;
                            if (var481) {
                                var var83: Int;
                                var83 = var62 + 1;
                                for (var493 in var257...var83) {
                                    var var495: LevelMap;
                                    if (target._level == null) {
                                        var495 = null;
                                    } else {
                                        var495 = target._level.map;
                                    }
                                    var var528: LevelMap;
                                    var var534: Array<Int>;
                                    var var535: Int;
                                    var var537: Int;
                                    var var539: Int;
                                    var var89: Bool;
                                    if (var80 >= 0 && var80 < var495.wid && var493 >= 0 && var493 < var495.hei) {
                                        var var514: Bool;
                                        if (var80 >= 0 && var80 < var495.wid && var493 >= 0 && var493 < var495.hei) {
                                            var wid4: Int;
                                            wid4 = var495.wid;
                                            var514 = var495.collisions[var80 + var493 * var495.wid] & 1 != 0;
                                        } else {
                                            var514 = true;
                                        }
                                        if (var514) {
                                            var wid10: Int;
                                            wid10 = var495.wid;
                                            if (var495.collisions[var80 + var493 * var495.wid] & 4 == 0) {
                                                if (false) {
                                                    if (target._level == null) {
                                                        var528 = null;
                                                    } else {
                                                        var528 = target._level.map;
                                                    }
                                                    if (var80 >= 0 && var80 < var528.wid && var493 >= 0 && var493 < var528.hei) {
                                                        var534 = var528.collisions;
                                                        var535 = var528.wid;
                                                        var537 = var80 + var493 * var535;
                                                        var539 = var534[var537];
                                                        if (var539 & 8 != 0) {
                                                            if (var80 < 0 || var80 >= var528.wid || var493 + 1 < 0 || var493 + 1 >= var528.hei || var528.collisions[var80 + (var493 + 1) * var528.wid] & 1 != 0) {
                                                                var89 = var80 >= 0 && var80 < var528.wid && var493 - 1 >= 0 && var493 - 1 < var528.hei && var528.collisions[var80 + (var493 - 1) * var528.wid] & 512 != 0;
                                                            } else {
                                                                var89 = true;
                                                            }
                                                        } else {
                                                            var89 = false;
                                                        }
                                                    } else {
                                                        var89 = false;
                                                    }
                                                } else {
                                                    var89 = false;
                                                }
                                            } else {
                                                var89 = true;
                                            }
                                        } else {
                                            var89 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (target._level == null) {
                                                var528 = null;
                                            } else {
                                                var528 = target._level.map;
                                            }
                                            if (var80 >= 0 && var80 < var528.wid && var493 >= 0 && var493 < var528.hei) {
                                                var534 = var528.collisions;
                                                var535 = var528.wid;
                                                var537 = var80 + var493 * var535;
                                                var539 = var534[var537];
                                                if (var539 & 8 != 0) {
                                                    if (var80 < 0 || var80 >= var528.wid || var493 + 1 < 0 || var493 + 1 >= var528.hei || var528.collisions[var80 + (var493 + 1) * var528.wid] & 1 != 0) {
                                                        var89 = var80 >= 0 && var80 < var528.wid && var493 - 1 >= 0 && var493 - 1 < var528.hei && var528.collisions[var80 + (var493 - 1) * var528.wid] & 512 != 0;
                                                    } else {
                                                        var89 = true;
                                                    }
                                                } else {
                                                    var89 = false;
                                                }
                                            } else {
                                                var89 = false;
                                            }
                                        } else {
                                            var89 = false;
                                        }
                                    }
                                    var var91: Bool;
                                    if (!var89) {
                                        var var582: LevelMap;
                                        if (target._level == null) {
                                            var582 = null;
                                        } else {
                                            var582 = target._level.map;
                                        }
                                        var var584: Int;
                                        var584 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var582.wid;
                                        var var587: Int;
                                        var587 = var80 + var493 * var582.wid;
                                        if (var587 >= var582.fastSpots.length) {
                                            var91 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var582.fastSpots;
                                            var var592: SpotFlags;
                                            var592 = var582.fastSpots[var587];
                                            if (var592 != null) {
                                                var var596: Int;
                                                if (var584 > 31) {
                                                    var596 = var592.high;
                                                } else {
                                                    var596 = var592.low;
                                                }
                                                var91 = var596 & 1 << var584 != 0;
                                            } else {
                                                var91 = false;
                                            }
                                        }
                                    } else {
                                        var91 = true;
                                    }
                                    if (!var91) {
                                        var492 = false;
                                        break;
                                    }
                                    var var602: Int;
                                    var602 = var491 - var487;
                                    var491 = var602;
                                    if (var602 < 0) {
                                        var80 += var81;
                                        var491 += var484;
                                    }
                                }
                            } else {
                                var var608: Int;
                                var608 = var62 + 1;
                                for (var609 in var257...var608) {
                                    var var611: LevelMap;
                                    if (target._level == null) {
                                        var611 = null;
                                    } else {
                                        var611 = target._level.map;
                                    }
                                    var var647: LevelMap;
                                    var var653: Array<Int>;
                                    var var654: Int;
                                    var var656: Int;
                                    var var658: Int;
                                    var var702: Bool;
                                    if (var609 >= 0 && var609 < var611.wid && var80 >= 0 && var80 < var611.hei) {
                                        var var633: Bool;
                                        if (var609 >= 0 && var609 < var611.wid && var80 >= 0 && var80 < var611.hei) {
                                            var wid12: Int;
                                            wid12 = var611.wid;
                                            var633 = var611.collisions[var609 + var80 * var611.wid] & 1 != 0;
                                        } else {
                                            var633 = true;
                                        }
                                        if (var633) {
                                            var wid13: Int;
                                            wid13 = var611.wid;
                                            if (var611.collisions[var609 + var80 * var611.wid] & 4 == 0) {
                                                if (false) {
                                                    if (target._level == null) {
                                                        var647 = null;
                                                    } else {
                                                        var647 = target._level.map;
                                                    }
                                                    if (var609 >= 0 && var609 < var647.wid && var80 >= 0 && var80 < var647.hei) {
                                                        var653 = var647.collisions;
                                                        var654 = var647.wid;
                                                        var656 = var609 + var80 * var654;
                                                        var658 = var653[var656];
                                                        if (var658 & 8 != 0) {
                                                            if (var609 < 0 || var609 >= var647.wid || var80 + 1 < 0 || var80 + 1 >= var647.hei || var647.collisions[var609 + (var80 + 1) * var647.wid] & 1 != 0) {
                                                                var702 = var609 >= 0 && var609 < var647.wid && var80 - 1 >= 0 && var80 - 1 < var647.hei && var647.collisions[var609 + (var80 - 1) * var647.wid] & 512 != 0;
                                                            } else {
                                                                var702 = true;
                                                            }
                                                        } else {
                                                            var702 = false;
                                                        }
                                                    } else {
                                                        var702 = false;
                                                    }
                                                } else {
                                                    var702 = false;
                                                }
                                            } else {
                                                var702 = true;
                                            }
                                        } else {
                                            var702 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (target._level == null) {
                                                var647 = null;
                                            } else {
                                                var647 = target._level.map;
                                            }
                                            if (var609 >= 0 && var609 < var647.wid && var80 >= 0 && var80 < var647.hei) {
                                                var653 = var647.collisions;
                                                var654 = var647.wid;
                                                var656 = var609 + var80 * var654;
                                                var658 = var653[var656];
                                                if (var658 & 8 != 0) {
                                                    if (var609 < 0 || var609 >= var647.wid || var80 + 1 < 0 || var80 + 1 >= var647.hei || var647.collisions[var609 + (var80 + 1) * var647.wid] & 1 != 0) {
                                                        var702 = var609 >= 0 && var609 < var647.wid && var80 - 1 >= 0 && var80 - 1 < var647.hei && var647.collisions[var609 + (var80 - 1) * var647.wid] & 512 != 0;
                                                    } else {
                                                        var702 = true;
                                                    }
                                                } else {
                                                    var702 = false;
                                                }
                                            } else {
                                                var702 = false;
                                            }
                                        } else {
                                            var702 = false;
                                        }
                                    }
                                    var var712: Bool;
                                    if (!var702) {
                                        var var704: LevelMap;
                                        if (target._level == null) {
                                            var704 = null;
                                        } else {
                                            var704 = target._level.map;
                                        }
                                        var var706: Int;
                                        var706 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var704.wid;
                                        var var709: Int;
                                        var709 = var609 + var80 * var704.wid;
                                        if (var709 >= var704.fastSpots.length) {
                                            var712 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var704.fastSpots;
                                            var var715: SpotFlags;
                                            var715 = var704.fastSpots[var709];
                                            if (var715 != null) {
                                                var var719: Int;
                                                if (var706 > 31) {
                                                    var719 = var715.high;
                                                } else {
                                                    var719 = var715.low;
                                                }
                                                var712 = var719 & 1 << var706 != 0;
                                            } else {
                                                var712 = false;
                                            }
                                        }
                                    } else {
                                        var712 = true;
                                    }
                                    if (!var712) {
                                        var492 = false;
                                        break;
                                    }
                                    var var725: Int;
                                    var725 = var491 - var487;
                                    var491 = var725;
                                    if (var725 < 0) {
                                        var80 += var81;
                                        var491 += var484;
                                    }
                                }
                            }
                            var212 = var492;
                        }
                    } else {
                        var var729: Int;
                        var729 = var221;
                        var var730: Int;
                        var730 = var234;
                        var var731: Int;
                        var731 = var243;
                        var var732: Int;
                        var732 = var256;
                        var var92: ((Int, Int) -> Bool);
                        if (false) {
                            var92 = target.isPositionEmptyWithoutOneWay;
                        } else {
                            var92 = target.isPositionEmpty;
                        }
                        if (var92(var221, var234) && var92(var243, var256)) {
                            var var736: Int;
                            var736 = var256 - var234;
                            var var737: Int;
                            var737 = var243 - var221;
                            var var739: Int;
                            var739 = (var736 < 0 ? -var736 : var736);
                            var var741: Int;
                            var741 = (var737 < 0 ? -var737 : var737);
                            var var742: Bool;
                            var742 = var739 > var741;
                            if (var739 > var741) {
                                var729 = var234;
                                var730 = var221;
                                var731 = var256;
                                var732 = var243;
                            }
                            if (var731 < var729) {
                                var var743: Int;
                                var743 = var729;
                                var729 = var731;
                                var731 = var743;
                                var var744: Int;
                                var744 = var730;
                                var730 = var732;
                                var732 = var744;
                            }
                            var var745: Int;
                            var745 = var731 - var729;
                            var var746: Int;
                            var746 = var732 - var730;
                            var var750: Int;
                            var750 = Math.floor((var732 - var730 < 0 ? -var746 : var746));
                            var var754: Int;
                            var754 = Math.floor(var745 / 2.0);
                            var var755: Int;
                            var755 = var730;
                            var var756: Int;
                            var756 = (var730 < var732 ? 1 : -1);
                            var var757: Bool;
                            var757 = true;
                            if (var742) {
                                var var760: Int;
                                var760 = var731 + 1;
                                for (var761 in var729...var760) {
                                    var var762: Bool;
                                    var762 = var92(var755, var761);
                                    if (!var762) {
                                        var757 = false;
                                        break;
                                    }
                                    var var764: Int;
                                    var764 = var754 - var750;
                                    var754 = var764;
                                    if (var764 < 0) {
                                        var755 += var756;
                                        var754 += var745;
                                    }
                                }
                            } else {
                                var var770: Int;
                                var770 = var731 + 1;
                                for (var771 in var729...var770) {
                                    var var772: Bool;
                                    var772 = var92(var771, var755);
                                    if (!var772) {
                                        var757 = false;
                                        break;
                                    }
                                    var var774: Int;
                                    var774 = var754 - var750;
                                    var754 = var774;
                                    if (var774 < 0) {
                                        var755 += var756;
                                        var754 += var745;
                                    }
                                }
                            }
                            var212 = var757;
                        } else {
                            var212 = false;
                        }
                    }
                }
                var779 = !var212;
            } else {
                var779 = true;
            }
            if (var779) {
                continue;
            }
            var owner5: Entity = this.owner;
            var item6: tool.InventItem = this.item;
            var var783: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var783 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item7.kind;
                    switch (kind4) {
                        case Weapon(enumParam991):
                            var18 = enumParam991;
                        case Active(enumParam992):
                            var18 = enumParam992;
                        case Talisman(enumParam993):
                            var18 = enumParam993;
                        case BagItem(enumParam994):
                            var18 = enumParam994;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam995):
                            var18 = enumParam995;
                        case PreciousLoot(enumParam996):
                            var18 = enumParam996;
                        case Meta(enumParam997):
                            var18 = enumParam997;
                        case Perk(enumParam998):
                            var18 = enumParam998;
                        case Skin(enumParam999):
                            var18 = enumParam999;
                        case Head(enumParam1000):
                            var18 = enumParam1000;
                        case Aspect(enumParam1001):
                            var18 = enumParam1001;
                        case BossRushStatueUnlock(enumParam1002):
                            var18 = enumParam1002;
                    }
                    var byId3: haxe.ds.StringMap<Dynamic>;
                    byId3 = dataItem3.byId;
                    item7._itemData = dataItem3.byId.get(var18);
                }
                var783 = item7._itemData;
            }
            var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var783.props;
            var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, var783.props.power);
            var var93: DamageType = DamageType.Electricity;
            followUpAtk.dmgType = var93;
            followUpAtk.addTag(14);
            tool.atk.AttackUtils.hit(followUpAtk, e1);
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var loadCache2: hxd.res.Resource = loader.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound);
            var var98: hxd.res.Sound = (cast loadCache2 : hxd.res.Sound);
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var var811: hl.NativeArray<hxd.res.Sound> = new hl.NativeArray<hxd.res.Sound>(2);
            var811[0] = var98;
            var loadCache3: hxd.res.Resource = loader2.loadCache("sfx/weapon/weapon_electricwhip_release2.wav", hxd.res.Sound);
            var811[1] = (cast loadCache3 : hxd.res.Sound);
            var sounds: Array<hxd.res.Sound> = cast hl.types.ArrayObj.alloc(var811);
            var var103: pr.Game = pr.Game.ME;
            var curLevel2: pr.Level = var103.curLevel;
            var curLevelLAudio: LevelAudio = var103.curLevel.lAudio;
            var random3: Int = Std.random(2);
            curLevelLAudio.playEventOn(sounds[random3], this.owner, 0.75, null, null);
            var targetCy5: Int = target.cy;
            var targetCy6: Float = target.cy;
            var targetYr3: Float = target.yr;
            var var832: Float = (targetCy6 + target.yr) * 24.0;
            var targetHei3: Float = target.hei;
            var var836: Float = var832 - target.hei * 0.5;
            var e1Cy7: Int = e1.cy;
            var e1Cy8: Float = e1.cy;
            var e1Yr3: Float = e1.yr;
            var var842: Float = (e1Cy8 + e1.yr) * 24.0;
            var e1Hei3: Float = e1.hei;
            var var846: Float = var842 - e1.hei * 0.5;
            var var847: Float;
            if (var836 < var846) {
                var847 = var836;
            } else {
                var847 = var846;
            }
            var midY: Float = var847 - 48.0;
            var e1Cx7: Int = e1.cx;
            var e1Cx8: Float = e1.cx;
            var e1Xr3: Float = e1.xr;
            var var854: Float = (e1Cx8 + e1.xr) * 24.0;
            var targetCx5: Int = target.cx;
            var targetCx6: Float = target.cx;
            var targetXr3: Float = target.xr;
            var midX: Float = (var854 + (targetCx6 + target.xr) * 24.0) / 2.0;
            var owner6: Entity = this.owner;
            var fx2: Fx = this.owner._level.fx;
            var e1Cx9: Int = e1.cx;
            var e1Cx10: Float = e1.cx;
            var e1Xr4: Float = e1.xr;
            var var868: Float = e1Cx10 + e1.xr;
            var e1Cy9: Int = e1.cy;
            var e1Cy10: Float = e1.cy;
            var e1Yr4: Float = e1.yr;
            var var874: Float = e1Cy10 + e1.yr;
            var e1Hei4: Float = e1.hei;
            var var879: Float = e1.hei * 0.5;
            var random2: Float = Math.random();
            fx2.lightningBoltWhip(var868 * 24.0, var874 * 24.0 - var879, midX, midY, random2 * 5.0, 8158428, 16770905, true);
            var owner7: Entity = this.owner;
            var fx3: Fx = this.owner._level.fx;
            var targetCx7: Int = target.cx;
            var targetCx8: Float = target.cx;
            var targetXr4: Float = target.xr;
            var var891: Float = targetCx8 + target.xr;
            var targetCy7: Int = target.cy;
            var targetCy8: Float = target.cy;
            var targetYr4: Float = target.yr;
            var var899: Float = (targetCy8 + target.yr) * 24.0;
            var targetHei4: Float = target.hei;
            fx3.lightningBoltWhip(midX, midY, var891 * 24.0, var899 - target.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
        }
        var fx4: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var var931: Float = (owner8.cx + owner8.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
        var owner3: Entity = this.owner;
        fx4.lightningBoltWhip(var931, (owner3.cy + owner3.yr) * 24.0 + 24.0, (target.cx + target.xr) * 24.0, (target.cy + target.yr) * 24.0 - target.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
    }

    public function onOwnerDiveAttackLand(): Void {
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var97: tool.Team = owner2._team;
            e = var97.opponentsIterator.reset(var97);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var is3: Bool = Std.is(e1, en.Mob);
            var var27: String;
            var var30: Bool;
            if (is3) {
                var owner3: Entity = this.owner;
                var var11: Float;
                if (e1 == null) {
                    var11 = 99999.0;
                } else {
                    var var101: Float;
                    if (e1 == null) {
                        var101 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner3.cx;
                        var cx2: Float;
                        cx2 = owner3.cx;
                        var xr2: Float;
                        xr2 = owner3.xr;
                        var var103: Float;
                        var103 = cx2 + owner3.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var107: Float;
                        var107 = var103 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = owner3.cy;
                        var cy3: Float;
                        cy3 = owner3.cy;
                        var yr2: Float;
                        yr2 = owner3.yr;
                        var var111: Float;
                        var111 = cy3 + owner3.yr;
                        var hei2: Float;
                        hei2 = owner3.hei;
                        var var113: Float;
                        var113 = var111 - 0.020833333333333332 * owner3.hei;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var117: Float;
                        var117 = e1Cy3 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var119: Float;
                        var119 = var117 - 0.020833333333333332 * e1.hei;
                        var101 = var107 * var107 + (var113 - var119) * (var113 - var119);
                    }
                    var11 = Math.sqrt(var101);
                }
                var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var21 = null;
                } else {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam917):
                                var27 = enumParam917;
                            case Active(enumParam918):
                                var27 = enumParam918;
                            case Talisman(enumParam919):
                                var27 = enumParam919;
                            case BagItem(enumParam920):
                                var27 = enumParam920;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam921):
                                var27 = enumParam921;
                            case PreciousLoot(enumParam922):
                                var27 = enumParam922;
                            case Meta(enumParam923):
                                var27 = enumParam923;
                            case Perk(enumParam924):
                                var27 = enumParam924;
                            case Skin(enumParam925):
                                var27 = enumParam925;
                            case Head(enumParam926):
                                var27 = enumParam926;
                            case Aspect(enumParam927):
                                var27 = enumParam927;
                            case BossRushStatueUnlock(enumParam928):
                                var27 = enumParam928;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem.byId;
                        item3._itemData = dataItem.byId.get(var27);
                    }
                    var21 = item3._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var21.props;
                var30 = var11 > cast(var21.props.range, Float);
            } else {
                var30 = true;
            }
            var var737: Bool;
            if (!var30) {
                var owner4: Entity = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                var var40: Bool;
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var40 = false;
                } else {
                    var var37: LevelMap;
                    if (owner4._level == null) {
                        var37 = null;
                    } else {
                        var37 = owner4._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var37.wid && e1Cy >= 0 && e1Cy < var37.hei) {
                        var wid2: Int;
                        wid2 = var37.wid;
                        var40 = var37.collisions[e1Cx3 + e1Cy * var37.wid] & 1 != 0;
                    } else {
                        var40 = true;
                    }
                }
                var var170: Bool;
                if (var40) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var160: Int;
                    var160 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var170 = owner4.sightCheckCase(var160, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner4.cx;
                    var cx5: Float;
                    cx5 = owner4.cx;
                    var xr3: Float;
                    xr3 = owner4.xr;
                    var var179: Int;
                    var179 = Std.int((cx5 + owner4.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner4.cy;
                    var cy5: Float;
                    cy5 = owner4.cy;
                    var yr3: Float;
                    yr3 = owner4.yr;
                    var var185: Float;
                    var185 = (cy5 + owner4.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner4.hei;
                    var var192: Int;
                    var192 = Std.int((var185 - owner4.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var201: Int;
                    var201 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var207: Float;
                    var207 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var214: Int;
                    var214 = Std.int((var207 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var215: Int;
                        var215 = var179;
                        var var50: Int;
                        var50 = var192;
                        var var51: Int;
                        var51 = var201;
                        var var52: Int;
                        var52 = var214;
                        var var217: LevelMap;
                        if (owner4._level == null) {
                            var217 = null;
                        } else {
                            var217 = owner4._level.map;
                        }
                        var var43: LevelMap;
                        var var255: Array<Int>;
                        var var256: Int;
                        var var258: Int;
                        var var260: Int;
                        var var58: Bool;
                        if (var179 >= 0 && var179 < var217.wid && var192 >= 0 && var192 < var217.hei) {
                            var var236: Bool;
                            if (var179 >= 0 && var179 < var217.wid && var192 >= 0 && var192 < var217.hei) {
                                var wid3: Int;
                                wid3 = var217.wid;
                                var236 = var217.collisions[var179 + var192 * var217.wid] & 1 != 0;
                            } else {
                                var236 = true;
                            }
                            if (var236) {
                                var wid5: Int;
                                wid5 = var217.wid;
                                if (var217.collisions[var179 + var192 * var217.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var43 = null;
                                        } else {
                                            var43 = owner4._level.map;
                                        }
                                        if (var179 >= 0 && var179 < var43.wid && var192 >= 0 && var192 < var43.hei) {
                                            var255 = var43.collisions;
                                            var256 = var43.wid;
                                            var258 = var179 + var192 * var256;
                                            var260 = var255[var258];
                                            if (var260 & 8 != 0) {
                                                if (var179 < 0 || var179 >= var43.wid || var192 + 1 < 0 || var192 + 1 >= var43.hei || var43.collisions[var179 + (var192 + 1) * var43.wid] & 1 != 0) {
                                                    var58 = var179 >= 0 && var179 < var43.wid && var192 - 1 >= 0 && var192 - 1 < var43.hei && var43.collisions[var179 + (var192 - 1) * var43.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = true;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var43 = null;
                                } else {
                                    var43 = owner4._level.map;
                                }
                                if (var179 >= 0 && var179 < var43.wid && var192 >= 0 && var192 < var43.hei) {
                                    var255 = var43.collisions;
                                    var256 = var43.wid;
                                    var258 = var179 + var192 * var256;
                                    var260 = var255[var258];
                                    if (var260 & 8 != 0) {
                                        if (var179 < 0 || var179 >= var43.wid || var192 + 1 < 0 || var192 + 1 >= var43.hei || var43.collisions[var179 + (var192 + 1) * var43.wid] & 1 != 0) {
                                            var58 = var179 >= 0 && var179 < var43.wid && var192 - 1 >= 0 && var192 - 1 < var43.hei && var43.collisions[var179 + (var192 - 1) * var43.wid] & 512 != 0;
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        }
                        var var61: Bool;
                        if (!var58) {
                            var var303: LevelMap;
                            if (owner4._level == null) {
                                var303 = null;
                            } else {
                                var303 = owner4._level.map;
                            }
                            var var305: Int;
                            var305 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var303.wid;
                            var var308: Int;
                            var308 = var179 + var192 * var303.wid;
                            if (var308 >= var303.fastSpots.length) {
                                var61 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var303.fastSpots;
                                var var62: SpotFlags;
                                var62 = var303.fastSpots[var308];
                                if (var62 != null) {
                                    var var314: Int;
                                    if (var305 > 31) {
                                        var314 = var62.high;
                                    } else {
                                        var314 = var62.low;
                                    }
                                    var61 = var314 & 1 << var305 != 0;
                                } else {
                                    var61 = false;
                                }
                            }
                        } else {
                            var61 = true;
                        }
                        var var430: Bool;
                        if (var61) {
                            var var320: LevelMap;
                            if (owner4._level == null) {
                                var320 = null;
                            } else {
                                var320 = owner4._level.map;
                            }
                            var var56: LevelMap;
                            var var361: Array<Int>;
                            var var362: Int;
                            var var364: Int;
                            var var366: Int;
                            var var64: Bool;
                            if (var201 >= 0 && var201 < var320.wid && var214 >= 0 && var214 < var320.hei) {
                                var var342: Bool;
                                if (var201 >= 0 && var201 < var320.wid && var214 >= 0 && var214 < var320.hei) {
                                    var wid7: Int;
                                    wid7 = var320.wid;
                                    var342 = var320.collisions[var201 + var214 * var320.wid] & 1 != 0;
                                } else {
                                    var342 = true;
                                }
                                if (var342) {
                                    var wid8: Int;
                                    wid8 = var320.wid;
                                    if (var320.collisions[var201 + var214 * var320.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var56 = null;
                                            } else {
                                                var56 = owner4._level.map;
                                            }
                                            if (var201 >= 0 && var201 < var56.wid && var214 >= 0 && var214 < var56.hei) {
                                                var361 = var56.collisions;
                                                var362 = var56.wid;
                                                var364 = var201 + var214 * var362;
                                                var366 = var361[var364];
                                                if (var366 & 8 != 0) {
                                                    if (var201 < 0 || var201 >= var56.wid || var214 + 1 < 0 || var214 + 1 >= var56.hei || var56.collisions[var201 + (var214 + 1) * var56.wid] & 1 != 0) {
                                                        var64 = var201 >= 0 && var201 < var56.wid && var214 - 1 >= 0 && var214 - 1 < var56.hei && var56.collisions[var201 + (var214 - 1) * var56.wid] & 512 != 0;
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner4._level == null) {
                                        var56 = null;
                                    } else {
                                        var56 = owner4._level.map;
                                    }
                                    if (var201 >= 0 && var201 < var56.wid && var214 >= 0 && var214 < var56.hei) {
                                        var361 = var56.collisions;
                                        var362 = var56.wid;
                                        var364 = var201 + var214 * var362;
                                        var366 = var361[var364];
                                        if (var366 & 8 != 0) {
                                            if (var201 < 0 || var201 >= var56.wid || var214 + 1 < 0 || var214 + 1 >= var56.hei || var56.collisions[var201 + (var214 + 1) * var56.wid] & 1 != 0) {
                                                var64 = var201 >= 0 && var201 < var56.wid && var214 - 1 >= 0 && var214 - 1 < var56.hei && var56.collisions[var201 + (var214 - 1) * var56.wid] & 512 != 0;
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            }
                            var var65: Bool;
                            if (!var64) {
                                var var411: LevelMap;
                                if (owner4._level == null) {
                                    var411 = null;
                                } else {
                                    var411 = owner4._level.map;
                                }
                                var var413: Int;
                                var413 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var411.wid;
                                var var416: Int;
                                var416 = var201 + var214 * var411.wid;
                                if (var416 >= var411.fastSpots.length) {
                                    var65 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var411.fastSpots;
                                    var var421: SpotFlags;
                                    var421 = var411.fastSpots[var416];
                                    if (var421 != null) {
                                        var var425: Int;
                                        if (var413 > 31) {
                                            var425 = var421.high;
                                        } else {
                                            var425 = var421.low;
                                        }
                                        var65 = var425 & 1 << var413 != 0;
                                    } else {
                                        var65 = false;
                                    }
                                }
                            } else {
                                var65 = true;
                            }
                            var430 = !var65;
                        } else {
                            var430 = true;
                        }
                        if (var430) {
                            var170 = false;
                        } else {
                            var var433: Int;
                            var433 = var214 - var192;
                            var var434: Int;
                            var434 = var201 - var179;
                            var var436: Int;
                            var436 = (var433 < 0 ? -var433 : var433);
                            var var438: Int;
                            var438 = (var434 < 0 ? -var434 : var434);
                            var var439: Bool;
                            var439 = var436 > var438;
                            if (var436 > var438) {
                                var215 = var192;
                                var50 = var179;
                                var51 = var214;
                                var52 = var201;
                            }
                            if (var51 < var215) {
                                var var440: Int;
                                var440 = var215;
                                var215 = var51;
                                var51 = var440;
                                var var441: Int;
                                var441 = var50;
                                var50 = var52;
                                var52 = var441;
                            }
                            var var442: Int;
                            var442 = var51 - var215;
                            var var443: Int;
                            var443 = var52 - var50;
                            var var445: Int;
                            var445 = Math.floor((var52 - var50 < 0 ? -var443 : var443));
                            var var449: Int;
                            var449 = Math.floor(var442 / 2.0);
                            var var69: Int;
                            var69 = var50;
                            var var70: Int;
                            var70 = (var50 < var52 ? 1 : -1);
                            var var450: Bool;
                            var450 = true;
                            if (var439) {
                                var var72: Int;
                                var72 = var51 + 1;
                                for (var451 in var215...var72) {
                                    var var453: LevelMap;
                                    if (owner4._level == null) {
                                        var453 = null;
                                    } else {
                                        var453 = owner4._level.map;
                                    }
                                    var var486: LevelMap;
                                    var var492: Array<Int>;
                                    var var493: Int;
                                    var var495: Int;
                                    var var497: Int;
                                    var var78: Bool;
                                    if (var69 >= 0 && var69 < var453.wid && var451 >= 0 && var451 < var453.hei) {
                                        var var472: Bool;
                                        if (var69 >= 0 && var69 < var453.wid && var451 >= 0 && var451 < var453.hei) {
                                            var wid4: Int;
                                            wid4 = var453.wid;
                                            var472 = var453.collisions[var69 + var451 * var453.wid] & 1 != 0;
                                        } else {
                                            var472 = true;
                                        }
                                        if (var472) {
                                            var wid10: Int;
                                            wid10 = var453.wid;
                                            if (var453.collisions[var69 + var451 * var453.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner4._level == null) {
                                                        var486 = null;
                                                    } else {
                                                        var486 = owner4._level.map;
                                                    }
                                                    if (var69 >= 0 && var69 < var486.wid && var451 >= 0 && var451 < var486.hei) {
                                                        var492 = var486.collisions;
                                                        var493 = var486.wid;
                                                        var495 = var69 + var451 * var493;
                                                        var497 = var492[var495];
                                                        if (var497 & 8 != 0) {
                                                            if (var69 < 0 || var69 >= var486.wid || var451 + 1 < 0 || var451 + 1 >= var486.hei || var486.collisions[var69 + (var451 + 1) * var486.wid] & 1 != 0) {
                                                                var78 = var69 >= 0 && var69 < var486.wid && var451 - 1 >= 0 && var451 - 1 < var486.hei && var486.collisions[var69 + (var451 - 1) * var486.wid] & 512 != 0;
                                                            } else {
                                                                var78 = true;
                                                            }
                                                        } else {
                                                            var78 = false;
                                                        }
                                                    } else {
                                                        var78 = false;
                                                    }
                                                } else {
                                                    var78 = false;
                                                }
                                            } else {
                                                var78 = true;
                                            }
                                        } else {
                                            var78 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var486 = null;
                                            } else {
                                                var486 = owner4._level.map;
                                            }
                                            if (var69 >= 0 && var69 < var486.wid && var451 >= 0 && var451 < var486.hei) {
                                                var492 = var486.collisions;
                                                var493 = var486.wid;
                                                var495 = var69 + var451 * var493;
                                                var497 = var492[var495];
                                                if (var497 & 8 != 0) {
                                                    if (var69 < 0 || var69 >= var486.wid || var451 + 1 < 0 || var451 + 1 >= var486.hei || var486.collisions[var69 + (var451 + 1) * var486.wid] & 1 != 0) {
                                                        var78 = var69 >= 0 && var69 < var486.wid && var451 - 1 >= 0 && var451 - 1 < var486.hei && var486.collisions[var69 + (var451 - 1) * var486.wid] & 512 != 0;
                                                    } else {
                                                        var78 = true;
                                                    }
                                                } else {
                                                    var78 = false;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        } else {
                                            var78 = false;
                                        }
                                    }
                                    var var80: Bool;
                                    if (!var78) {
                                        var var540: LevelMap;
                                        if (owner4._level == null) {
                                            var540 = null;
                                        } else {
                                            var540 = owner4._level.map;
                                        }
                                        var var542: Int;
                                        var542 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var540.wid;
                                        var var545: Int;
                                        var545 = var69 + var451 * var540.wid;
                                        if (var545 >= var540.fastSpots.length) {
                                            var80 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var540.fastSpots;
                                            var var550: SpotFlags;
                                            var550 = var540.fastSpots[var545];
                                            if (var550 != null) {
                                                var var554: Int;
                                                if (var542 > 31) {
                                                    var554 = var550.high;
                                                } else {
                                                    var554 = var550.low;
                                                }
                                                var80 = var554 & 1 << var542 != 0;
                                            } else {
                                                var80 = false;
                                            }
                                        }
                                    } else {
                                        var80 = true;
                                    }
                                    if (!var80) {
                                        var450 = false;
                                        break;
                                    }
                                    var var560: Int;
                                    var560 = var449 - var445;
                                    var449 = var560;
                                    if (var560 < 0) {
                                        var69 += var70;
                                        var449 += var442;
                                    }
                                }
                            } else {
                                var var566: Int;
                                var566 = var51 + 1;
                                for (var567 in var215...var566) {
                                    var var569: LevelMap;
                                    if (owner4._level == null) {
                                        var569 = null;
                                    } else {
                                        var569 = owner4._level.map;
                                    }
                                    var var605: LevelMap;
                                    var var611: Array<Int>;
                                    var var612: Int;
                                    var var614: Int;
                                    var var616: Int;
                                    var var660: Bool;
                                    if (var567 >= 0 && var567 < var569.wid && var69 >= 0 && var69 < var569.hei) {
                                        var var591: Bool;
                                        if (var567 >= 0 && var567 < var569.wid && var69 >= 0 && var69 < var569.hei) {
                                            var wid12: Int;
                                            wid12 = var569.wid;
                                            var591 = var569.collisions[var567 + var69 * var569.wid] & 1 != 0;
                                        } else {
                                            var591 = true;
                                        }
                                        if (var591) {
                                            var wid13: Int;
                                            wid13 = var569.wid;
                                            if (var569.collisions[var567 + var69 * var569.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner4._level == null) {
                                                        var605 = null;
                                                    } else {
                                                        var605 = owner4._level.map;
                                                    }
                                                    if (var567 >= 0 && var567 < var605.wid && var69 >= 0 && var69 < var605.hei) {
                                                        var611 = var605.collisions;
                                                        var612 = var605.wid;
                                                        var614 = var567 + var69 * var612;
                                                        var616 = var611[var614];
                                                        if (var616 & 8 != 0) {
                                                            if (var567 < 0 || var567 >= var605.wid || var69 + 1 < 0 || var69 + 1 >= var605.hei || var605.collisions[var567 + (var69 + 1) * var605.wid] & 1 != 0) {
                                                                var660 = var567 >= 0 && var567 < var605.wid && var69 - 1 >= 0 && var69 - 1 < var605.hei && var605.collisions[var567 + (var69 - 1) * var605.wid] & 512 != 0;
                                                            } else {
                                                                var660 = true;
                                                            }
                                                        } else {
                                                            var660 = false;
                                                        }
                                                    } else {
                                                        var660 = false;
                                                    }
                                                } else {
                                                    var660 = false;
                                                }
                                            } else {
                                                var660 = true;
                                            }
                                        } else {
                                            var660 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var605 = null;
                                            } else {
                                                var605 = owner4._level.map;
                                            }
                                            if (var567 >= 0 && var567 < var605.wid && var69 >= 0 && var69 < var605.hei) {
                                                var611 = var605.collisions;
                                                var612 = var605.wid;
                                                var614 = var567 + var69 * var612;
                                                var616 = var611[var614];
                                                if (var616 & 8 != 0) {
                                                    if (var567 < 0 || var567 >= var605.wid || var69 + 1 < 0 || var69 + 1 >= var605.hei || var605.collisions[var567 + (var69 + 1) * var605.wid] & 1 != 0) {
                                                        var660 = var567 >= 0 && var567 < var605.wid && var69 - 1 >= 0 && var69 - 1 < var605.hei && var605.collisions[var567 + (var69 - 1) * var605.wid] & 512 != 0;
                                                    } else {
                                                        var660 = true;
                                                    }
                                                } else {
                                                    var660 = false;
                                                }
                                            } else {
                                                var660 = false;
                                            }
                                        } else {
                                            var660 = false;
                                        }
                                    }
                                    var var670: Bool;
                                    if (!var660) {
                                        var var662: LevelMap;
                                        if (owner4._level == null) {
                                            var662 = null;
                                        } else {
                                            var662 = owner4._level.map;
                                        }
                                        var var664: Int;
                                        var664 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var662.wid;
                                        var var667: Int;
                                        var667 = var567 + var69 * var662.wid;
                                        if (var667 >= var662.fastSpots.length) {
                                            var670 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var662.fastSpots;
                                            var var673: SpotFlags;
                                            var673 = var662.fastSpots[var667];
                                            if (var673 != null) {
                                                var var677: Int;
                                                if (var664 > 31) {
                                                    var677 = var673.high;
                                                } else {
                                                    var677 = var673.low;
                                                }
                                                var670 = var677 & 1 << var664 != 0;
                                            } else {
                                                var670 = false;
                                            }
                                        }
                                    } else {
                                        var670 = true;
                                    }
                                    if (!var670) {
                                        var450 = false;
                                        break;
                                    }
                                    var var683: Int;
                                    var683 = var449 - var445;
                                    var449 = var683;
                                    if (var683 < 0) {
                                        var69 += var70;
                                        var449 += var442;
                                    }
                                }
                            }
                            var170 = var450;
                        }
                    } else {
                        var var687: Int;
                        var687 = var179;
                        var var688: Int;
                        var688 = var192;
                        var var689: Int;
                        var689 = var201;
                        var var690: Int;
                        var690 = var214;
                        var var81: ((Int, Int) -> Bool);
                        if (false) {
                            var81 = owner4.isPositionEmptyWithoutOneWay;
                        } else {
                            var81 = owner4.isPositionEmpty;
                        }
                        if (var81(var179, var192) && var81(var201, var214)) {
                            var var694: Int;
                            var694 = var214 - var192;
                            var var695: Int;
                            var695 = var201 - var179;
                            var var697: Int;
                            var697 = (var694 < 0 ? -var694 : var694);
                            var var699: Int;
                            var699 = (var695 < 0 ? -var695 : var695);
                            var var700: Bool;
                            var700 = var697 > var699;
                            if (var697 > var699) {
                                var687 = var192;
                                var688 = var179;
                                var689 = var214;
                                var690 = var201;
                            }
                            if (var689 < var687) {
                                var var701: Int;
                                var701 = var687;
                                var687 = var689;
                                var689 = var701;
                                var var702: Int;
                                var702 = var688;
                                var688 = var690;
                                var690 = var702;
                            }
                            var var703: Int;
                            var703 = var689 - var687;
                            var var704: Int;
                            var704 = var690 - var688;
                            var var708: Int;
                            var708 = Math.floor((var690 - var688 < 0 ? -var704 : var704));
                            var var712: Int;
                            var712 = Math.floor(var703 / 2.0);
                            var var713: Int;
                            var713 = var688;
                            var var714: Int;
                            var714 = (var688 < var690 ? 1 : -1);
                            var var715: Bool;
                            var715 = true;
                            if (var700) {
                                var var718: Int;
                                var718 = var689 + 1;
                                for (var719 in var687...var718) {
                                    var var720: Bool;
                                    var720 = var81(var713, var719);
                                    if (!var720) {
                                        var715 = false;
                                        break;
                                    }
                                    var var722: Int;
                                    var722 = var712 - var708;
                                    var712 = var722;
                                    if (var722 < 0) {
                                        var713 += var714;
                                        var712 += var703;
                                    }
                                }
                            } else {
                                var var728: Int;
                                var728 = var689 + 1;
                                for (var729 in var687...var728) {
                                    var var730: Bool;
                                    var730 = var81(var729, var713);
                                    if (!var730) {
                                        var715 = false;
                                        break;
                                    }
                                    var var732: Int;
                                    var732 = var712 - var708;
                                    var712 = var732;
                                    if (var732 < 0) {
                                        var713 += var714;
                                        var712 += var703;
                                    }
                                }
                            }
                            var170 = var715;
                        } else {
                            var170 = false;
                        }
                    }
                }
                var737 = !var170;
            } else {
                var737 = true;
            }
            if (var737) {
                continue;
            }
            if (e1.life > 0 && !e1.destroyed) {
                var owner5: Entity = this.owner;
                var item4: tool.InventItem = this.item;
                var var744: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var744 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    if (item5._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam929):
                                var27 = enumParam929;
                            case Active(enumParam930):
                                var27 = enumParam930;
                            case Talisman(enumParam931):
                                var27 = enumParam931;
                            case BagItem(enumParam932):
                                var27 = enumParam932;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam933):
                                var27 = enumParam933;
                            case PreciousLoot(enumParam934):
                                var27 = enumParam934;
                            case Meta(enumParam935):
                                var27 = enumParam935;
                            case Perk(enumParam936):
                                var27 = enumParam936;
                            case Skin(enumParam937):
                                var27 = enumParam937;
                            case Head(enumParam938):
                                var27 = enumParam938;
                            case Aspect(enumParam939):
                                var27 = enumParam939;
                            case BossRushStatueUnlock(enumParam940):
                                var27 = enumParam940;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic>;
                        byId3 = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(var27);
                    }
                    var744 = item5._itemData;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var744.props;
                var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item4, var744.props.power);
                var var83: DamageType = DamageType.Electricity;
                followUpAtk.dmgType = var83;
                followUpAtk.addTag(14);
                tool.atk.AttackUtils.hit(followUpAtk, e1);
            }
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var loadCache2: hxd.res.Resource = loader.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound);
            var var88: hxd.res.Sound = (cast loadCache2 : hxd.res.Sound);
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var var772: hl.NativeArray<hxd.res.Sound> = new hl.NativeArray<hxd.res.Sound>(2);
            var772[0] = var88;
            var loadCache3: hxd.res.Resource = loader2.loadCache("sfx/weapon/weapon_electricwhip_release2.wav", hxd.res.Sound);
            var772[1] = (cast loadCache3 : hxd.res.Sound);
            var sounds: Array<hxd.res.Sound> = cast hl.types.ArrayObj.alloc(var772);
            var var93: pr.Game = pr.Game.ME;
            var curLevel2: pr.Level = var93.curLevel;
            var curLevelLAudio: LevelAudio = var93.curLevel.lAudio;
            var random2: Int = Std.random(2);
            curLevelLAudio.playEventOn(sounds[random2], this.owner, 1.0, null, null);
            var owner6: Entity = this.owner;
            var fx2: Fx = this.owner._level.fx;
            var e1Cx7: Int = e1.cx;
            var e1Cx8: Float = e1.cx;
            var e1Xr3: Float = e1.xr;
            var var794: Float = e1Cx8 + e1.xr;
            var e1Cy7: Int = e1.cy;
            var e1Cy8: Float = e1.cy;
            var e1Yr3: Float = e1.yr;
            var var802: Float = (e1Cy8 + e1.yr) * 24.0;
            var e1Hei3: Float = e1.hei;
            var var806: Float = var802 - e1.hei * 0.5;
            var e1Cx9: Int = e1.cx;
            var e1Cx10: Float = e1.cx;
            var e1Xr4: Float = e1.xr;
            var var812: Float = e1Cx10 + e1.xr;
            var e1Cy9: Int = e1.cy;
            var e1Cy10: Float = e1.cy;
            var e1Yr4: Float = e1.yr;
            var var818: Float = e1Cy10 + e1.yr;
            var random3: Float = Math.random();
            fx2.lightningBoltWhip(var794 * 24.0, var806 - 120.0, var812 * 24.0, var818 * 24.0, random3 * 5.0, 8158428, 16770905, true);
            var owner7: Entity = this.owner;
            var fx3: Fx = this.owner._level.fx;
            var e1Cx11: Int = e1.cx;
            var e1Cx12: Float = e1.cx;
            var e1Xr5: Float = e1.xr;
            var var833: Float = e1Cx12 + e1.xr;
            var e1Cy11: Int = e1.cy;
            var e1Cy12: Float = e1.cy;
            var e1Yr5: Float = e1.yr;
            var var841: Float = (e1Cy12 + e1.yr) * 24.0;
            var e1Hei4: Float = e1.hei;
            var var845: Float = var841 - e1.hei * 0.5;
            var e1Cx13: Int = e1.cx;
            var e1Cx14: Float = e1.cx;
            var e1Xr6: Float = e1.xr;
            var var851: Float = e1Cx14 + e1.xr;
            var e1Cy13: Int = e1.cy;
            var e1Cy14: Float = e1.cy;
            var e1Yr6: Float = e1.yr;
            var var859: Float = (e1Cy14 + e1.yr) * 24.0;
            var e1Hei5: Float = e1.hei;
            var var863: Float = var859 - e1.hei * 0.5;
            var random4: Float = Math.random();
            fx3.lightningBoltWhip(var833 * 24.0, var845 - 120.0, var851 * 24.0, var863, random4 * 5.0, 16777215, 16777215, true);
            var owner8: Entity = this.owner;
            var fx4: Fx = this.owner._level.fx;
            var e1Cx15: Int = e1.cx;
            var e1Cx16: Float = e1.cx;
            var e1Xr7: Float = e1.xr;
            var var876: Float = e1Cx16 + e1.xr;
            var e1Cy15: Int = e1.cy;
            var e1Cy16: Float = e1.cy;
            var e1Yr7: Float = e1.yr;
            var var884: Float = (e1Cy16 + e1.yr) * 24.0;
            var e1Hei6: Float = e1.hei;
            var var888: Float = var884 - e1.hei * 0.5;
            var e1Cx17: Int = e1.cx;
            var e1Cx18: Float = e1.cx;
            var e1Xr8: Float = e1.xr;
            var var894: Float = e1Cx18 + e1.xr;
            var e1Cy17: Int = e1.cy;
            var e1Cy18: Float = e1.cy;
            var e1Yr8: Float = e1.yr;
            var var902: Float = (e1Cy18 + e1.yr) * 24.0;
            var e1Hei7: Float = e1.hei;
            fx4.lightningBoltWhip(var876 * 24.0, var888 - 120.0, var894 * 24.0, var902 - e1.hei * 0.5 - 110.0, Math.random() * 5.0, 11184895, 11184729, true);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "wingsJump") {
            var jumpBB: tool.mainSkills.blackboards.JumpBlackBoard = (cast ((cast this.owner : en.Hero).mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard)) : tool.mainSkills.blackboards.JumpBlackBoard);
            jumpBB.airJumps = 0;
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.owner.affects[61].length > 0 && !this.isHovering) {
            (cast this.owner : en.Hero).dy = 1.0;
        }
        this.owner.removeAllAffects(61);
        this.owner.removeAllAffects(13);
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        this.owner.ignoreGround = null;
        var owner3: Entity = this.owner;
        this.owner.fallStartY = (owner3.cy + owner3.yr) * 24.0;
        var owner4: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.dotsExplosion((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 96.0, 16711680);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_feather_end.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public function onOwnerJump(isDoubleJump: Bool): Void {
        if (isDoubleJump) {
            var cd2: tool.Cooldown = this.cd;
            var var22: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1094713344);
            if (get2 != null && var22 < get2.frames && false) {
            } else {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1094713344, var22);
                        cd2.fastCheck.set(1094713344, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var owner2: Entity = this.owner;
        var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        var var41: Float;
        if (get3 == null) {
            var41 = 0.0;
        } else {
            var41 = get3.frames;
        }
        owner2.setAffectS(61, var41 / this.cd.baseFps);
        this.shootGround();
    }

    public function onOwnerStartClimbing(onLadder: Bool): Void {
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function onOwnerTouchGround(): Void {
        this.owner.removeAllAffects(61);
    }

    public function onOwnerLand(height: Float): Void {
        this.owner.removeAllAffects(61);
        var lAudio = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        lAudio.playEventOn((cast loaderTmp3.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound) : hxd.res.Sound), this.owner, 0.75, null, null);
    }

    public function shootGround(): Void {
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var e: Entity;
        var var49: Array<Float>;
        var var54: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var kind5: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var x: Int;
        th.removeIf(function(e: Entity): Bool {
        var var4: Float;
        var var75: Float;
        var var81: Float;
        var var94: Float;
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var propsCount: String = "";
        var var33: Bool;
        var owner3: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var142: Bool;
        var var151: Int;
        var var164: Int;
        var var173: Int;
        var var186: Int;
        var var187: Int;
        var var43: Int;
        var var44: Int;
        var var45: Int;
        var var189: LevelMap;
        var var36: LevelMap;
        var var51: Bool;
        var var275: LevelMap;
        var var277: Int;
        var kind5: Int;
        var var54: Bool;
        var var55: SpotFlags;
        var var286: Int;
        var var292: LevelMap;
        var var49: LevelMap;
        var var57: Bool;
        var var383: LevelMap;
        var var385: Int;
        var var388: Int;
        var eCd: Bool;
        var var393: SpotFlags;
        var var397: Int;
        var var402: Bool;
        var var405: Int;
        var var406: Int;
        var var408: Int;
        var var410: Int;
        var var411: Bool;
        var var412: Int;
        var var413: Int;
        var var414: Int;
        var var415: Int;
        var var417: Int;
        var var421: Int;
        var var62: Int;
        var var63: Int;
        var var422: Bool;
        var var65: Int;
        var var425: LevelMap;
        var wid2: Int;
        var var444: Bool;
        var wid3: Int;
        var var458: LevelMap;
        var var71: Bool;
        var var512: LevelMap;
        var var514: Int;
        var wid4: Int;
        var var517: Int;
        var var73: Bool;
        var var522: SpotFlags;
        var var526: Int;
        var var532: Int;
        var var538: Int;
        var var541: LevelMap;
        var wid5: Int;
        var var563: Bool;
        var wid6: Int;
        var var577: LevelMap;
        var var632: Bool;
        var var634: LevelMap;
        var var636: Int;
        var wid7: Int;
        var var639: Int;
        var var642: Bool;
        var var645: SpotFlags;
        var var649: Int;
        var var655: Int;
        var var659: Int;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var74: ((Int, Int) -> Bool);
        var var666: Int;
        var var667: Int;
        var var669: Int;
        var var671: Int;
        var var672: Bool;
        var var673: Int;
        var var674: Int;
        var var675: Int;
        var var676: Int;
        var var680: Int;
        var var684: Int;
        var var685: Int;
        var var686: Int;
        var var687: Bool;
        var var690: Int;
        var var694: Int;
        var var700: Int;
        var var704: Int;
        var var709: Bool;
        var var724: Bool;
        var arg0Owner: Entity = this.owner;
        if (e == null) {
            var4 = 99999.0;
        } else {
            if (e == null) {
                var75 = 99999.0;
            } else {
                var81 = arg0Owner.cx + arg0Owner.xr - (e.cx + e.xr);
                var94 = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var75 = var81 * var81 + var94 * var94;
            }
            var4 = Math.sqrt(var75);
        }
        if (this.item == null) {
            var14 = null;
        } else {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam726):
                        propsCount = enumParam726;
                    case Active(enumParam727):
                        propsCount = enumParam727;
                    case Talisman(enumParam728):
                        propsCount = enumParam728;
                    case BagItem(enumParam729):
                        propsCount = enumParam729;
                    case __D_Passive:
                        propsCount = null;
                    case Consumable(enumParam730):
                        propsCount = enumParam730;
                    case PreciousLoot(enumParam731):
                        propsCount = enumParam731;
                    case Meta(enumParam732):
                        propsCount = enumParam732;
                    case Perk(enumParam733):
                        propsCount = enumParam733;
                    case Skin(enumParam734):
                        propsCount = enumParam734;
                    case Head(enumParam735):
                        propsCount = enumParam735;
                    case Aspect(enumParam736):
                        propsCount = enumParam736;
                    case BossRushStatueUnlock(enumParam737):
                        propsCount = enumParam737;
                }
                arg0Item._itemData = dataItem.byId.get(propsCount);
            }
            var14 = arg0Item._itemData;
        }
        if (!(cast(var14.props.range, Float) < var4)) {
            var arg0Owner2: Entity = this.owner;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var33 = false;
            } else {
                if (arg0Owner2._level == null) {
                    owner3 = null;
                } else {
                    owner3 = arg0Owner2._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var33 = eCx < 0 || eCx >= owner3.wid || eCy < 0 || eCy >= owner3.hei || owner3.collisions[eCx + eCy * owner3.wid] & 1 != 0;
            }
            if (var33) {
                var142 = arg0Owner2.sightCheckCase(e.cx - 1, e.cy, false, null) || arg0Owner2.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var151 = Std.int((arg0Owner2.cx + arg0Owner2.xr) * 24.0 / 24.0);
                var164 = Std.int(((arg0Owner2.cy + arg0Owner2.yr) * 24.0 - arg0Owner2.hei * 0.5) / 24.0);
                var173 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var186 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var187 = var151;
                    var43 = var164;
                    var44 = var173;
                    var45 = var186;
                    if (arg0Owner2._level == null) {
                        var189 = null;
                    } else {
                        var189 = arg0Owner2._level.map;
                    }
                    if (var151 >= 0 && var151 < var189.wid && var164 >= 0 && var164 < var189.hei) {
                        if (var151 < 0 || var151 >= var189.wid || var164 < 0 || var164 >= var189.hei || var189.collisions[var151 + var164 * var189.wid] & 1 != 0 && var189.collisions[var151 + var164 * var189.wid] & 4 == 0) {
                            if (false) {
                                if (arg0Owner2._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = arg0Owner2._level.map;
                                }
                                if (var151 >= 0 && var151 < var36.wid && var164 >= 0 && var164 < var36.hei) {
                                    if (var36.collisions[var151 + var164 * var36.wid] & 8 != 0) {
                                        if (var151 < 0 || var151 >= var36.wid || var164 + 1 < 0 || var164 + 1 >= var36.hei || var36.collisions[var151 + (var164 + 1) * var36.wid] & 1 != 0) {
                                            var51 = var151 >= 0 && var151 < var36.wid && var164 - 1 >= 0 && var164 - 1 < var36.hei && var36.collisions[var151 + (var164 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        } else {
                            var51 = true;
                        }
                    } else {
                        if (false) {
                            if (arg0Owner2._level == null) {
                                var36 = null;
                            } else {
                                var36 = arg0Owner2._level.map;
                            }
                            if (var151 >= 0 && var151 < var36.wid && var164 >= 0 && var164 < var36.hei) {
                                if (var36.collisions[var151 + var164 * var36.wid] & 8 != 0) {
                                    if (var151 < 0 || var151 >= var36.wid || var164 + 1 < 0 || var164 + 1 >= var36.hei || var36.collisions[var151 + (var164 + 1) * var36.wid] & 1 != 0) {
                                        var51 = var151 >= 0 && var151 < var36.wid && var164 - 1 >= 0 && var164 - 1 < var36.hei && var36.collisions[var151 + (var164 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        } else {
                            var51 = false;
                        }
                    }
                    if (!var51) {
                        if (arg0Owner2._level == null) {
                            var275 = null;
                        } else {
                            var275 = arg0Owner2._level.map;
                        }
                        var277 = cast(null, Int);
                        kind5 = var151 + var164 * var275.wid;
                        if (kind5 >= var275.fastSpots.length) {
                            var54 = false;
                        } else {
                            var55 = var275.fastSpots[kind5];
                            if (var55 != null) {
                                if (var277 > 31) {
                                    var286 = var55.high;
                                } else {
                                    var286 = var55.low;
                                }
                                var54 = var286 & 1 << var277 != 0;
                            } else {
                                var54 = false;
                            }
                        }
                    } else {
                        var54 = true;
                    }
                    if (var54) {
                        if (arg0Owner2._level == null) {
                            var292 = null;
                        } else {
                            var292 = arg0Owner2._level.map;
                        }
                        if (var173 >= 0 && var173 < var292.wid && var186 >= 0 && var186 < var292.hei) {
                            if (var173 < 0 || var173 >= var292.wid || var186 < 0 || var186 >= var292.hei || var292.collisions[var173 + var186 * var292.wid] & 1 != 0 && var292.collisions[var173 + var186 * var292.wid] & 4 == 0) {
                                if (false) {
                                    if (arg0Owner2._level == null) {
                                        var49 = null;
                                    } else {
                                        var49 = arg0Owner2._level.map;
                                    }
                                    if (var173 >= 0 && var173 < var49.wid && var186 >= 0 && var186 < var49.hei) {
                                        if (var49.collisions[var173 + var186 * var49.wid] & 8 != 0) {
                                            if (var173 < 0 || var173 >= var49.wid || var186 + 1 < 0 || var186 + 1 >= var49.hei || var49.collisions[var173 + (var186 + 1) * var49.wid] & 1 != 0) {
                                                var57 = var173 >= 0 && var173 < var49.wid && var186 - 1 >= 0 && var186 - 1 < var49.hei && var49.collisions[var173 + (var186 - 1) * var49.wid] & 512 != 0;
                                            } else {
                                                var57 = true;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = true;
                            }
                        } else {
                            if (false) {
                                if (arg0Owner2._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = arg0Owner2._level.map;
                                }
                                if (var173 >= 0 && var173 < var49.wid && var186 >= 0 && var186 < var49.hei) {
                                    if (var49.collisions[var173 + var186 * var49.wid] & 8 != 0) {
                                        if (var173 < 0 || var173 >= var49.wid || var186 + 1 < 0 || var186 + 1 >= var49.hei || var49.collisions[var173 + (var186 + 1) * var49.wid] & 1 != 0) {
                                            var57 = var173 >= 0 && var173 < var49.wid && var186 - 1 >= 0 && var186 - 1 < var49.hei && var49.collisions[var173 + (var186 - 1) * var49.wid] & 512 != 0;
                                        } else {
                                            var57 = true;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = false;
                            }
                        }
                        if (!var57) {
                            if (arg0Owner2._level == null) {
                                var383 = null;
                            } else {
                                var383 = arg0Owner2._level.map;
                            }
                            var385 = cast(null, Int);
                            var388 = var173 + var186 * var383.wid;
                            if (var388 >= var383.fastSpots.length) {
                                eCd = false;
                            } else {
                                var393 = var383.fastSpots[var388];
                                if (var393 != null) {
                                    if (var385 > 31) {
                                        var397 = var393.high;
                                    } else {
                                        var397 = var393.low;
                                    }
                                    eCd = var397 & 1 << var385 != 0;
                                } else {
                                    eCd = false;
                                }
                            }
                        } else {
                            eCd = true;
                        }
                        var402 = !eCd;
                    } else {
                        var402 = true;
                    }
                    if (var402) {
                        var142 = false;
                    } else {
                        var405 = var186 - var164;
                        var406 = var173 - var151;
                        var408 = (var405 < 0 ? -var405 : var405);
                        var410 = (var406 < 0 ? -var406 : var406);
                        var411 = var408 > var410;
                        if (var408 > var410) {
                            var187 = var164;
                            var43 = var151;
                            var44 = var186;
                            var45 = var173;
                        }
                        if (var44 < var187) {
                            var412 = var187;
                            var187 = var44;
                            var44 = var412;
                            var413 = var43;
                            var43 = var45;
                            var45 = var413;
                        }
                        var414 = var44 - var187;
                        var415 = var45 - var43;
                        var417 = Math.floor((var45 - var43 < 0 ? -var415 : var415));
                        var421 = Math.floor(var414 / 2.0);
                        var62 = var43;
                        var63 = (var43 < var45 ? 1 : -1);
                        var422 = true;
                        if (var411) {
                            var65 = var44 + 1;
                            for (var423 in var187...var65) {
                                if (arg0Owner2._level == null) {
                                    var425 = null;
                                } else {
                                    var425 = arg0Owner2._level.map;
                                }
                                if (var62 >= 0 && var62 < var425.wid && var423 >= 0 && var423 < var425.hei) {
                                    if (var62 >= 0 && var62 < var425.wid && var423 >= 0 && var423 < var425.hei) {
                                        wid2 = var425.wid;
                                        var444 = var425.collisions[var62 + var423 * var425.wid] & 1 != 0;
                                    } else {
                                        var444 = true;
                                    }
                                    if (var444) {
                                        wid3 = var425.wid;
                                        if (var425.collisions[var62 + var423 * var425.wid] & 4 == 0) {
                                            if (false) {
                                                if (arg0Owner2._level == null) {
                                                    var458 = null;
                                                } else {
                                                    var458 = arg0Owner2._level.map;
                                                }
                                                if (var62 >= 0 && var62 < var458.wid && var423 >= 0 && var423 < var458.hei) {
                                                    if (var458.collisions[var62 + var423 * var458.wid] & 8 != 0) {
                                                        if (var62 < 0 || var62 >= var458.wid || var423 + 1 < 0 || var423 + 1 >= var458.hei || var458.collisions[var62 + (var423 + 1) * var458.wid] & 1 != 0) {
                                                            var71 = var62 >= 0 && var62 < var458.wid && var423 - 1 >= 0 && var423 - 1 < var458.hei && var458.collisions[var62 + (var423 - 1) * var458.wid] & 512 != 0;
                                                        } else {
                                                            var71 = true;
                                                        }
                                                    } else {
                                                        var71 = false;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = true;
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (arg0Owner2._level == null) {
                                            var458 = null;
                                        } else {
                                            var458 = arg0Owner2._level.map;
                                        }
                                        if (var62 >= 0 && var62 < var458.wid && var423 >= 0 && var423 < var458.hei) {
                                            if (var458.collisions[var62 + var423 * var458.wid] & 8 != 0) {
                                                if (var62 < 0 || var62 >= var458.wid || var423 + 1 < 0 || var423 + 1 >= var458.hei || var458.collisions[var62 + (var423 + 1) * var458.wid] & 1 != 0) {
                                                    var71 = var62 >= 0 && var62 < var458.wid && var423 - 1 >= 0 && var423 - 1 < var458.hei && var458.collisions[var62 + (var423 - 1) * var458.wid] & 512 != 0;
                                                } else {
                                                    var71 = true;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = false;
                                    }
                                }
                                if (!var71) {
                                    if (arg0Owner2._level == null) {
                                        var512 = null;
                                    } else {
                                        var512 = arg0Owner2._level.map;
                                    }
                                    var514 = cast(null, Int);
                                    wid4 = var512.wid;
                                    var517 = var62 + var423 * var512.wid;
                                    if (var517 >= var512.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        var522 = var512.fastSpots[var517];
                                        if (var522 != null) {
                                            if (var514 > 31) {
                                                var526 = var522.high;
                                            } else {
                                                var526 = var522.low;
                                            }
                                            var73 = var526 & 1 << var514 != 0;
                                        } else {
                                            var73 = false;
                                        }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var422 = false;
                                    break;
                                }
                                var532 = var421 - var417;
                                var421 = var532;
                                if (var532 < 0) {
                                    var62 += var63;
                                    var421 += var414;
                                }
                            }
                        } else {
                            var538 = var44 + 1;
                            for (var539 in var187...var538) {
                                if (arg0Owner2._level == null) {
                                    var541 = null;
                                } else {
                                    var541 = arg0Owner2._level.map;
                                }
                                if (var539 >= 0 && var539 < var541.wid && var62 >= 0 && var62 < var541.hei) {
                                    if (var539 >= 0 && var539 < var541.wid && var62 >= 0 && var62 < var541.hei) {
                                        wid5 = var541.wid;
                                        var563 = var541.collisions[var539 + var62 * var541.wid] & 1 != 0;
                                    } else {
                                        var563 = true;
                                    }
                                    if (var563) {
                                        wid6 = var541.wid;
                                        if (var541.collisions[var539 + var62 * var541.wid] & 4 == 0) {
                                            if (false) {
                                                if (arg0Owner2._level == null) {
                                                    var577 = null;
                                                } else {
                                                    var577 = arg0Owner2._level.map;
                                                }
                                                if (var539 >= 0 && var539 < var577.wid && var62 >= 0 && var62 < var577.hei) {
                                                    if (var577.collisions[var539 + var62 * var577.wid] & 8 != 0) {
                                                        if (var539 < 0 || var539 >= var577.wid || var62 + 1 < 0 || var62 + 1 >= var577.hei || var577.collisions[var539 + (var62 + 1) * var577.wid] & 1 != 0) {
                                                            var632 = var539 >= 0 && var539 < var577.wid && var62 - 1 >= 0 && var62 - 1 < var577.hei && var577.collisions[var539 + (var62 - 1) * var577.wid] & 512 != 0;
                                                        } else {
                                                            var632 = true;
                                                        }
                                                    } else {
                                                        var632 = false;
                                                    }
                                                } else {
                                                    var632 = false;
                                                }
                                            } else {
                                                var632 = false;
                                            }
                                        } else {
                                            var632 = true;
                                        }
                                    } else {
                                        var632 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (arg0Owner2._level == null) {
                                            var577 = null;
                                        } else {
                                            var577 = arg0Owner2._level.map;
                                        }
                                        if (var539 >= 0 && var539 < var577.wid && var62 >= 0 && var62 < var577.hei) {
                                            if (var577.collisions[var539 + var62 * var577.wid] & 8 != 0) {
                                                if (var539 < 0 || var539 >= var577.wid || var62 + 1 < 0 || var62 + 1 >= var577.hei || var577.collisions[var539 + (var62 + 1) * var577.wid] & 1 != 0) {
                                                    var632 = var539 >= 0 && var539 < var577.wid && var62 - 1 >= 0 && var62 - 1 < var577.hei && var577.collisions[var539 + (var62 - 1) * var577.wid] & 512 != 0;
                                                } else {
                                                    var632 = true;
                                                }
                                            } else {
                                                var632 = false;
                                            }
                                        } else {
                                            var632 = false;
                                        }
                                    } else {
                                        var632 = false;
                                    }
                                }
                                if (!var632) {
                                    if (arg0Owner2._level == null) {
                                        var634 = null;
                                    } else {
                                        var634 = arg0Owner2._level.map;
                                    }
                                    var636 = cast(null, Int);
                                    wid7 = var634.wid;
                                    var639 = var539 + var62 * var634.wid;
                                    if (var639 >= var634.fastSpots.length) {
                                        var642 = false;
                                    } else {
                                        var645 = var634.fastSpots[var639];
                                        if (var645 != null) {
                                            if (var636 > 31) {
                                                var649 = var645.high;
                                            } else {
                                                var649 = var645.low;
                                            }
                                            var642 = var649 & 1 << var636 != 0;
                                        } else {
                                            var642 = false;
                                        }
                                    }
                                } else {
                                    var642 = true;
                                }
                                if (!var642) {
                                    var422 = false;
                                    break;
                                }
                                var655 = var421 - var417;
                                var421 = var655;
                                if (var655 < 0) {
                                    var62 += var63;
                                    var421 += var414;
                                }
                            }
                        }
                        var142 = var422;
                    }
                } else {
                    var659 = var151;
                    var660 = var164;
                    var661 = var173;
                    var662 = var186;
                    if (false) {
                        var74 = arg0Owner2.isPositionEmptyWithoutOneWay;
                    } else {
                        var74 = arg0Owner2.isPositionEmpty;
                    }
                    if (var74(var151, var164) && var74(var173, var186)) {
                        var666 = var186 - var164;
                        var667 = var173 - var151;
                        var669 = (var666 < 0 ? -var666 : var666);
                        var671 = (var667 < 0 ? -var667 : var667);
                        var672 = var669 > var671;
                        if (var669 > var671) {
                            var659 = var164;
                            var660 = var151;
                            var661 = var186;
                            var662 = var173;
                        }
                        if (var661 < var659) {
                            var673 = var659;
                            var659 = var661;
                            var661 = var673;
                            var674 = var660;
                            var660 = var662;
                            var662 = var674;
                        }
                        var675 = var661 - var659;
                        var676 = var662 - var660;
                        var680 = Math.floor((var662 - var660 < 0 ? -var676 : var676));
                        var684 = Math.floor(var675 / 2.0);
                        var685 = var660;
                        var686 = (var660 < var662 ? 1 : -1);
                        var687 = true;
                        if (var672) {
                            var690 = var661 + 1;
                            for (var691 in var659...var690) {
                                if (!var74(var685, var691)) {
                                    var687 = false;
                                    break;
                                }
                                var694 = var684 - var680;
                                var684 = var694;
                                if (var694 < 0) {
                                    var685 += var686;
                                    var684 += var675;
                                }
                            }
                        } else {
                            var700 = var661 + 1;
                            for (var701 in var659...var700) {
                                if (!var74(var701, var685)) {
                                    var687 = false;
                                    break;
                                }
                                var704 = var684 - var680;
                                var684 = var704;
                                if (var704 < 0) {
                                    var685 += var686;
                                    var684 += var675;
                                }
                            }
                        }
                        var142 = var687;
                    } else {
                        var142 = false;
                    }
                }
            }
            var709 = !var142;
        } else {
            var709 = true;
        }
        if (!var709) {
            var arg0Owner3: Entity = this.owner;
            var724 = (e.cy + e.yr) * 24.0 <= (arg0Owner3.cy + arg0Owner3.yr) * 24.0;
        } else {
            return true;
        }
        return var724;
    });
        var i: Int = 0;
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var16: String;
        if (this.item == null) {
            var9 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam430):
                        var16 = enumParam430;
                    case Active(enumParam431):
                        var16 = enumParam431;
                    case Talisman(enumParam432):
                        var16 = enumParam432;
                    case BagItem(enumParam433):
                        var16 = enumParam433;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam434):
                        var16 = enumParam434;
                    case PreciousLoot(enumParam435):
                        var16 = enumParam435;
                    case Meta(enumParam436):
                        var16 = enumParam436;
                    case Perk(enumParam437):
                        var16 = enumParam437;
                    case Skin(enumParam438):
                        var16 = enumParam438;
                    case Head(enumParam439):
                        var16 = enumParam439;
                    case Aspect(enumParam440):
                        var16 = enumParam440;
                    case BossRushStatueUnlock(enumParam441):
                        var16 = enumParam441;
                }
                item3._itemData = dataItem2.byId.get(var16);
            }
            var9 = item3._itemData;
        }
        var propsCount: Null<Int> = var9.props.count;
        while (i < cast(propsCount, Int)) {
            i++;
            e = th.getBest();
            if (e != null && !e.cd.fastCheck.exists(1096810496)) {
                th.scoreOne(e, -1.0);
                var fx2: Fx = this.owner._level.fx;
                var owner5: Entity = this.owner;
                var var98: Float = (owner5.cx + owner5.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
                var owner3: Entity = this.owner;
                fx2.lightningBoltWhip(var98, (owner3.cy + owner3.yr) * 24.0 + 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
                var owner4: Entity = this.owner;
                var item4: tool.InventItem = this.item;
                var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var39 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem3 = Data.item;
                        var kind4: tool.InventItemKind;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam442):
                                var16 = enumParam442;
                            case Active(enumParam443):
                                var16 = enumParam443;
                            case Talisman(enumParam444):
                                var16 = enumParam444;
                            case BagItem(enumParam445):
                                var16 = enumParam445;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam446):
                                var16 = enumParam446;
                            case PreciousLoot(enumParam447):
                                var16 = enumParam447;
                            case Meta(enumParam448):
                                var16 = enumParam448;
                            case Perk(enumParam449):
                                var16 = enumParam449;
                            case Skin(enumParam450):
                                var16 = enumParam450;
                            case Head(enumParam451):
                                var16 = enumParam451;
                            case Aspect(enumParam452):
                                var16 = enumParam452;
                            case BossRushStatueUnlock(enumParam453):
                                var16 = enumParam453;
                        }
                        item5._itemData = dataItem3.byId.get(var16);
                    }
                    var39 = item5._itemData;
                }
                var propsDps: Dynamic = var39.props.dps;
                var var152: Float;
                if (propsDps == null) {
                    var152 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsDps);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var152 = cast(propsDps, Float);
                        case TBool:
                            var152 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var46):
                            if (var46 != hl.types.ArrayBase) {
                                if (var46 != String) {
                                    var152 = 0.0;
                                } else {
                                    var var268: String;
                                    if (propsDps == null) {
                                        var268 = null;
                                    } else {
                                        var268 = Std.string(propsDps);
                                    }
                                    var16 = var268.substr(1, 999);
                                    var152 = cast(Std.parseInt("0x" + var16), Int);
                                }
                            } else {
                                var49 = propsDps;
                                if (var49.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var168: Float;
                                        var168 = var49[0];
                                        var var177: Float;
                                        if (null == null) {
                                            var177 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var182: Float;
                                            var182 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var182;
                                            var177 = 0.9 + ((Std.int(var182) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var194: Float;
                                        var194 = var168 * var177;
                                        var var207: Float;
                                        if (Type.typeof(var49[0]) == Type.ValueType.TInt) {
                                            var207 = Std.int((var194 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0)));
                                        } else {
                                            var207 = var194;
                                        }
                                        var152 = var207;
                                    } else {
                                        var152 = var49[0];
                                    }
                                } else {
                                    if (false) {
                                        var152 = (var49[0] + var49[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var225: Float;
                                            var225 = var49[0];
                                            var152 = var225 + Math.random() * (var49[1] - var225);
                                        } else {
                                            var var241: Float;
                                            var241 = var49[0];
                                            var var249: Float;
                                            var249 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var249;
                                            var152 = var241 + ((Std.int(var249) & 1073741823) : Int) % 10007 / 10007.0 * (var49[1] - var241);
                                        }
                                    }
                                }
                            }
                        default:
                            var152 = 0.0;
                    }
                }
                if (this.item == null) {
                    var54 = null;
                } else {
                    var item6: tool.InventItem;
                    item6 = this.item;
                    if (item6._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        kind5 = item6.kind;
                        switch (kind5) {
                            case Weapon(enumParam454):
                                var16 = enumParam454;
                            case Active(enumParam455):
                                var16 = enumParam455;
                            case Talisman(enumParam456):
                                var16 = enumParam456;
                            case BagItem(enumParam457):
                                var16 = enumParam457;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam458):
                                var16 = enumParam458;
                            case PreciousLoot(enumParam459):
                                var16 = enumParam459;
                            case Meta(enumParam460):
                                var16 = enumParam460;
                            case Perk(enumParam461):
                                var16 = enumParam461;
                            case Skin(enumParam462):
                                var16 = enumParam462;
                            case Head(enumParam463):
                                var16 = enumParam463;
                            case Aspect(enumParam464):
                                var16 = enumParam464;
                            case BossRushStatueUnlock(enumParam465):
                                var16 = enumParam465;
                        }
                        item6._itemData = dataItem4.byId.get(var16);
                    }
                    var54 = item6._itemData;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item4, var152 * cast(var54.props.effectCD, Float));
                a.addTag(14);
                a.addTag(7);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var eCd2: tool.Cooldown;
                    eCd2 = e.cd;
                    eCd = e.cd;
                    var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var59 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind6: tool.InventItemKind;
                            kind6 = item7.kind;
                            switch (kind6) {
                                case Weapon(enumParam466):
                                    var16 = enumParam466;
                                case Active(enumParam467):
                                    var16 = enumParam467;
                                case Talisman(enumParam468):
                                    var16 = enumParam468;
                                case BagItem(enumParam469):
                                    var16 = enumParam469;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam470):
                                    var16 = enumParam470;
                                case PreciousLoot(enumParam471):
                                    var16 = enumParam471;
                                case Meta(enumParam472):
                                    var16 = enumParam472;
                                case Perk(enumParam473):
                                    var16 = enumParam473;
                                case Skin(enumParam474):
                                    var16 = enumParam474;
                                case Head(enumParam475):
                                    var16 = enumParam475;
                                case Aspect(enumParam476):
                                    var16 = enumParam476;
                                case BossRushStatueUnlock(enumParam477):
                                    var16 = enumParam477;
                            }
                            item7._itemData = dataItem5.byId.get(var16);
                        }
                        var59 = item7._itemData;
                    }
                    var var340: Float;
                    var340 = Math.ffloor(cast(var59.props.effectCD, Float) * 0.5 * eCd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = eCd2.fastCheck.get(1096810496);
                    if (get2 != null && var340 < get2.frames && false) {
                        continue;
                    }
                    if (var340 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var340;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(1096810496, var340);
                            eCd2.fastCheck.set(1096810496, cdInst);
                            eCd2.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                var tries: Int = 30;
                while (tries > 0) {
                    x = this.owner.cx + Std.random(6) * (Std.random(2) * 2 - 1);
                    var ownerCy: Int;
                    ownerCy = this.owner.cy;
                    var var369: pr.Level;
                    var369 = this.owner._level;
                    var map2: LevelMap;
                    map2 = var369.map;
                    var groundY: Int;
                    groundY = var369.map.getGroundY(x, ownerCy);
                    if (groundY - ownerCy <= 6) {
                        var fx3: Fx;
                        fx3 = this.owner._level.fx;
                        var owner6: Entity;
                        owner6 = this.owner;
                        var var394: Float;
                        var394 = (owner6.cx + owner6.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
                        var owner7: Entity;
                        owner7 = this.owner;
                        fx3.lightningBoltWhip(var394, (owner7.cy + owner7.yr) * 24.0 + 24.0, (x + Math.random()) * 24.0, (this.owner._level.map.getGroundY(x, this.owner.cy) + 1) * 24, Math.random() * 5.0, 8158428, 16770905, false);
                        break;
                    }
                    tries--;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if ((cast this.owner : en.Hero).activeSkillsManager.getOldSkill(this.item) == null) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        var lastFrameNeutral: Bool = this.lastFrameDy == 0;
        var controller2: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
        var var111: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        controller2.getMovementSticks(true);
        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
        var var120: Float;
        if (!controller2.manualLock && !controller2.parent.isLocked) {
            var var121: tool.Controller;
            var var30: Int;
            var var128: Bool;
            var var132: Int;
            var var35: Bool;
            var var144: Int;
            var var37: Bool;
            var var29: tool.Controller;
            var var182: Int;
            var var192: Bool;
            var var196: Int;
            var var39: Bool;
            var var208: Int;
            var var41: Bool;
            if (controller2.parent.exclusiveId != null) {
                if (controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer) {
                    var120 = 0.0;
                } else {
                    var121 = controller2.parent;
                    var30 = var121.get_bindings().primary[12];
                    if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                        var128 = hxd.Key.isDown(var30);
                    } else {
                        var128 = false;
                    }
                    if (!var128) {
                        var132 = var121.get_bindings().secondary[12];
                        if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var132 >= 0) {
                            var35 = hxd.Key.isDown(var132);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    if (!var35) {
                        var144 = var121.get_bindings().third[12];
                        if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var144 >= 0) {
                            var37 = hxd.Key.isDown(var144);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    if (!(!var37 && !var121.padIsDown(var121.get_bindings().padA[12]) && !var121.padIsDown(var121.get_bindings().padB[12])) || var121.padIsDown(var121.get_bindings().padC[12])) {
                        var120 = -1.0 * var111;
                    } else {
                        var29 = controller2.parent;
                        var182 = var29.get_bindings().primary[10];
                        if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                            var192 = hxd.Key.isDown(var182);
                        } else {
                            var192 = false;
                        }
                        if (!var192) {
                            var196 = var29.get_bindings().secondary[10];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                                var39 = hxd.Key.isDown(var196);
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                        if (!var39) {
                            var208 = var29.get_bindings().third[10];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var208 >= 0) {
                                var41 = hxd.Key.isDown(var208);
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                        if (!(!var41 && !var29.padIsDown(var29.get_bindings().padA[10]) && !var29.padIsDown(var29.get_bindings().padB[10])) || var29.padIsDown(var29.get_bindings().padC[10])) {
                            var120 = 1.0 * var111;
                        } else {
                            var120 = 0.0;
                        }
                    }
                }
            } else {
                if (Sys.time() < controller2.parent.suspendTimer) {
                    var120 = 0.0;
                } else {
                    var121 = controller2.parent;
                    var30 = var121.get_bindings().primary[12];
                    if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                        var128 = hxd.Key.isDown(var30);
                    } else {
                        var128 = false;
                    }
                    if (!var128) {
                        var132 = var121.get_bindings().secondary[12];
                        if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var132 >= 0) {
                            var35 = hxd.Key.isDown(var132);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    if (!var35) {
                        var144 = var121.get_bindings().third[12];
                        if (var121.mode & tool.Controller.ENABLE_KEY != 0 && var144 >= 0) {
                            var37 = hxd.Key.isDown(var144);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    if (!(!var37 && !var121.padIsDown(var121.get_bindings().padA[12]) && !var121.padIsDown(var121.get_bindings().padB[12])) || var121.padIsDown(var121.get_bindings().padC[12])) {
                        var120 = -1.0 * var111;
                    } else {
                        var29 = controller2.parent;
                        var182 = var29.get_bindings().primary[10];
                        if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                            var192 = hxd.Key.isDown(var182);
                        } else {
                            var192 = false;
                        }
                        if (!var192) {
                            var196 = var29.get_bindings().secondary[10];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                                var39 = hxd.Key.isDown(var196);
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                        if (!var39) {
                            var208 = var29.get_bindings().third[10];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var208 >= 0) {
                                var41 = hxd.Key.isDown(var208);
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                        if (!(!var41 && !var29.padIsDown(var29.get_bindings().padA[10]) && !var29.padIsDown(var29.get_bindings().padB[10])) || var29.padIsDown(var29.get_bindings().padC[10])) {
                            var120 = 1.0 * var111;
                        } else {
                            var120 = 0.0;
                        }
                    }
                }
            }
        } else {
            var120 = 0.0;
        }
        var var246: Int;
        if (var120 < 0.0) {
            var246 = 1;
        } else {
            var controller3: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var253: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller3.getMovementSticks(true);
            var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
            var var269: Float;
            if (!controller3.manualLock && !controller3.parent.isLocked) {
                var var270: tool.Controller;
                var var272: Int;
                var var281: Bool;
                var var285: Int;
                var var294: Bool;
                var var298: Int;
                var var308: Bool;
                var var334: tool.Controller;
                var var338: Int;
                var var348: Bool;
                var var352: Int;
                var var361: Bool;
                var var365: Int;
                var var375: Bool;
                if (controller3.parent.exclusiveId != null) {
                    if (controller3.parent.exclusiveId != controller3.id || Sys.time() < controller3.parent.suspendTimer) {
                        var269 = 0.0;
                    } else {
                        var270 = controller3.parent;
                        var272 = var270.get_bindings().primary[12];
                        if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var272 >= 0) {
                            var281 = hxd.Key.isDown(var272);
                        } else {
                            var281 = false;
                        }
                        if (!var281) {
                            var285 = var270.get_bindings().secondary[12];
                            if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var285 >= 0) {
                                var294 = hxd.Key.isDown(var285);
                            } else {
                                var294 = false;
                            }
                        } else {
                            var294 = true;
                        }
                        if (!var294) {
                            var298 = var270.get_bindings().third[12];
                            if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var298 >= 0) {
                                var308 = hxd.Key.isDown(var298);
                            } else {
                                var308 = false;
                            }
                        } else {
                            var308 = true;
                        }
                        if (!(!var308 && !var270.padIsDown(var270.get_bindings().padA[12]) && !var270.padIsDown(var270.get_bindings().padB[12])) || var270.padIsDown(var270.get_bindings().padC[12])) {
                            var269 = -1.0 * var253;
                        } else {
                            var334 = controller3.parent;
                            var338 = var334.get_bindings().primary[10];
                            if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var338 >= 0) {
                                var348 = hxd.Key.isDown(var338);
                            } else {
                                var348 = false;
                            }
                            if (!var348) {
                                var352 = var334.get_bindings().secondary[10];
                                if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var352 >= 0) {
                                    var361 = hxd.Key.isDown(var352);
                                } else {
                                    var361 = false;
                                }
                            } else {
                                var361 = true;
                            }
                            if (!var361) {
                                var365 = var334.get_bindings().third[10];
                                if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var365 >= 0) {
                                    var375 = hxd.Key.isDown(var365);
                                } else {
                                    var375 = false;
                                }
                            } else {
                                var375 = true;
                            }
                            if (!(!var375 && !var334.padIsDown(var334.get_bindings().padA[10]) && !var334.padIsDown(var334.get_bindings().padB[10])) || var334.padIsDown(var334.get_bindings().padC[10])) {
                                var269 = 1.0 * var253;
                            } else {
                                var269 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller3.parent.suspendTimer) {
                        var269 = 0.0;
                    } else {
                        var270 = controller3.parent;
                        var272 = var270.get_bindings().primary[12];
                        if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var272 >= 0) {
                            var281 = hxd.Key.isDown(var272);
                        } else {
                            var281 = false;
                        }
                        if (!var281) {
                            var285 = var270.get_bindings().secondary[12];
                            if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var285 >= 0) {
                                var294 = hxd.Key.isDown(var285);
                            } else {
                                var294 = false;
                            }
                        } else {
                            var294 = true;
                        }
                        if (!var294) {
                            var298 = var270.get_bindings().third[12];
                            if (var270.mode & tool.Controller.ENABLE_KEY != 0 && var298 >= 0) {
                                var308 = hxd.Key.isDown(var298);
                            } else {
                                var308 = false;
                            }
                        } else {
                            var308 = true;
                        }
                        if (!(!var308 && !var270.padIsDown(var270.get_bindings().padA[12]) && !var270.padIsDown(var270.get_bindings().padB[12])) || var270.padIsDown(var270.get_bindings().padC[12])) {
                            var269 = -1.0 * var253;
                        } else {
                            var334 = controller3.parent;
                            var338 = var334.get_bindings().primary[10];
                            if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var338 >= 0) {
                                var348 = hxd.Key.isDown(var338);
                            } else {
                                var348 = false;
                            }
                            if (!var348) {
                                var352 = var334.get_bindings().secondary[10];
                                if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var352 >= 0) {
                                    var361 = hxd.Key.isDown(var352);
                                } else {
                                    var361 = false;
                                }
                            } else {
                                var361 = true;
                            }
                            if (!var361) {
                                var365 = var334.get_bindings().third[10];
                                if (var334.mode & tool.Controller.ENABLE_KEY != 0 && var365 >= 0) {
                                    var375 = hxd.Key.isDown(var365);
                                } else {
                                    var375 = false;
                                }
                            } else {
                                var375 = true;
                            }
                            if (!(!var375 && !var334.padIsDown(var334.get_bindings().padA[10]) && !var334.padIsDown(var334.get_bindings().padB[10])) || var334.padIsDown(var334.get_bindings().padC[10])) {
                                var269 = 1.0 * var253;
                            } else {
                                var269 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var269 = 0.0;
            }
            var246 = (var269 > 0.0 ? -1 : 0);
        }
        this.lastFrameDy = var246;
        if (this.owner.affects[61].length <= 0) {
            return;
        }
        var var574: Bool;
        if (lastFrameNeutral) {
            var controller4: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var417: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller4.getMovementSticks(true);
            var leftDeadZone4: Null<Float> = controller4.leftDeadZone;
            var var434: Float;
            if (!controller4.manualLock && !controller4.parent.isLocked) {
                var var435: tool.Controller;
                var var439: Int;
                var var449: Bool;
                var var453: Int;
                var var463: Bool;
                var var467: Int;
                var var477: Bool;
                var var504: tool.Controller;
                var var508: Int;
                var var518: Bool;
                var var522: Int;
                var var532: Bool;
                var var536: Int;
                var var546: Bool;
                if (controller4.parent.exclusiveId != null) {
                    if (controller4.parent.exclusiveId != controller4.id || Sys.time() < controller4.parent.suspendTimer) {
                        var434 = 0.0;
                    } else {
                        var435 = controller4.parent;
                        var439 = var435.get_bindings().primary[12];
                        if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var439 >= 0) {
                            var449 = hxd.Key.isDown(var439);
                        } else {
                            var449 = false;
                        }
                        if (!var449) {
                            var453 = var435.get_bindings().secondary[12];
                            if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var453 >= 0) {
                                var463 = hxd.Key.isDown(var453);
                            } else {
                                var463 = false;
                            }
                        } else {
                            var463 = true;
                        }
                        if (!var463) {
                            var467 = var435.get_bindings().third[12];
                            if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var467 >= 0) {
                                var477 = hxd.Key.isDown(var467);
                            } else {
                                var477 = false;
                            }
                        } else {
                            var477 = true;
                        }
                        if (!(!var477 && !var435.padIsDown(var435.get_bindings().padA[12]) && !var435.padIsDown(var435.get_bindings().padB[12])) || var435.padIsDown(var435.get_bindings().padC[12])) {
                            var434 = -1.0 * var417;
                        } else {
                            var504 = controller4.parent;
                            var508 = var504.get_bindings().primary[10];
                            if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var508 >= 0) {
                                var518 = hxd.Key.isDown(var508);
                            } else {
                                var518 = false;
                            }
                            if (!var518) {
                                var522 = var504.get_bindings().secondary[10];
                                if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var522 >= 0) {
                                    var532 = hxd.Key.isDown(var522);
                                } else {
                                    var532 = false;
                                }
                            } else {
                                var532 = true;
                            }
                            if (!var532) {
                                var536 = var504.get_bindings().third[10];
                                if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var536 >= 0) {
                                    var546 = hxd.Key.isDown(var536);
                                } else {
                                    var546 = false;
                                }
                            } else {
                                var546 = true;
                            }
                            if (!(!var546 && !var504.padIsDown(var504.get_bindings().padA[10]) && !var504.padIsDown(var504.get_bindings().padB[10])) || var504.padIsDown(var504.get_bindings().padC[10])) {
                                var434 = 1.0 * var417;
                            } else {
                                var434 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller4.parent.suspendTimer) {
                        var434 = 0.0;
                    } else {
                        var435 = controller4.parent;
                        var439 = var435.get_bindings().primary[12];
                        if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var439 >= 0) {
                            var449 = hxd.Key.isDown(var439);
                        } else {
                            var449 = false;
                        }
                        if (!var449) {
                            var453 = var435.get_bindings().secondary[12];
                            if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var453 >= 0) {
                                var463 = hxd.Key.isDown(var453);
                            } else {
                                var463 = false;
                            }
                        } else {
                            var463 = true;
                        }
                        if (!var463) {
                            var467 = var435.get_bindings().third[12];
                            if (var435.mode & tool.Controller.ENABLE_KEY != 0 && var467 >= 0) {
                                var477 = hxd.Key.isDown(var467);
                            } else {
                                var477 = false;
                            }
                        } else {
                            var477 = true;
                        }
                        if (!(!var477 && !var435.padIsDown(var435.get_bindings().padA[12]) && !var435.padIsDown(var435.get_bindings().padB[12])) || var435.padIsDown(var435.get_bindings().padC[12])) {
                            var434 = -1.0 * var417;
                        } else {
                            var504 = controller4.parent;
                            var508 = var504.get_bindings().primary[10];
                            if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var508 >= 0) {
                                var518 = hxd.Key.isDown(var508);
                            } else {
                                var518 = false;
                            }
                            if (!var518) {
                                var522 = var504.get_bindings().secondary[10];
                                if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var522 >= 0) {
                                    var532 = hxd.Key.isDown(var522);
                                } else {
                                    var532 = false;
                                }
                            } else {
                                var532 = true;
                            }
                            if (!var532) {
                                var536 = var504.get_bindings().third[10];
                                if (var504.mode & tool.Controller.ENABLE_KEY != 0 && var536 >= 0) {
                                    var546 = hxd.Key.isDown(var536);
                                } else {
                                    var546 = false;
                                }
                            } else {
                                var546 = true;
                            }
                            if (!(!var546 && !var504.padIsDown(var504.get_bindings().padA[10]) && !var504.padIsDown(var504.get_bindings().padB[10])) || var504.padIsDown(var504.get_bindings().padC[10])) {
                                var434 = 1.0 * var417;
                            } else {
                                var434 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var434 = 0.0;
            }
            var574 = var434 < 0.0;
        } else {
            var574 = false;
        }
        if (var574 && !this.isHovering && !this.cd.fastCheck.exists(1094713344)) {
            (cast this.owner : en.Hero).removeAllAffects(61);
            (cast this.owner : en.Hero).dy = 1.0;
            var audioTmp4 = this.owner._level.lAudio;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/active/active_feather_end.wav", hxd.res.Sound) : hxd.res.Sound), 0.66, null, null);
            return;
        }
        var isJumping: Bool = this.cd.fastCheck.exists(1094713344);
        if (this.owner.dy > 0.0 && this.owner.distToGroundCase() <= 2.0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1094713344);
            var jumpBB: tool.mainSkills.blackboards.JumpBlackBoard = (cast ((cast this.owner : en.Hero).mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard)) : tool.mainSkills.blackboards.JumpBlackBoard);
            jumpBB.airJumps = 0;
            isJumping = false;
        }
        var var777: Bool;
        if (this.isHovering) {
            var controller5: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var621: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller5.getMovementSticks(true);
            var leftDeadZone5: Null<Float> = controller5.leftDeadZone;
            var var638: Float;
            if (!controller5.manualLock && !controller5.parent.isLocked) {
                var var639: tool.Controller;
                var var643: Int;
                var var653: Bool;
                var var657: Int;
                var var667: Bool;
                var var671: Int;
                var var681: Bool;
                var var708: tool.Controller;
                var var712: Int;
                var var722: Bool;
                var var726: Int;
                var var67: Bool;
                var var739: Int;
                var var68: Bool;
                if (controller5.parent.exclusiveId != null) {
                    if (controller5.parent.exclusiveId != controller5.id || Sys.time() < controller5.parent.suspendTimer) {
                        var638 = 0.0;
                    } else {
                        var639 = controller5.parent;
                        var643 = var639.get_bindings().primary[12];
                        if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var643 >= 0) {
                            var653 = hxd.Key.isDown(var643);
                        } else {
                            var653 = false;
                        }
                        if (!var653) {
                            var657 = var639.get_bindings().secondary[12];
                            if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var657 >= 0) {
                                var667 = hxd.Key.isDown(var657);
                            } else {
                                var667 = false;
                            }
                        } else {
                            var667 = true;
                        }
                        if (!var667) {
                            var671 = var639.get_bindings().third[12];
                            if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var671 >= 0) {
                                var681 = hxd.Key.isDown(var671);
                            } else {
                                var681 = false;
                            }
                        } else {
                            var681 = true;
                        }
                        if (!(!var681 && !var639.padIsDown(var639.get_bindings().padA[12]) && !var639.padIsDown(var639.get_bindings().padB[12])) || var639.padIsDown(var639.get_bindings().padC[12])) {
                            var638 = -1.0 * var621;
                        } else {
                            var708 = controller5.parent;
                            var712 = var708.get_bindings().primary[10];
                            if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var712 >= 0) {
                                var722 = hxd.Key.isDown(var712);
                            } else {
                                var722 = false;
                            }
                            if (!var722) {
                                var726 = var708.get_bindings().secondary[10];
                                if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var726 >= 0) {
                                    var67 = hxd.Key.isDown(var726);
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = true;
                            }
                            if (!var67) {
                                var739 = var708.get_bindings().third[10];
                                if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var739 >= 0) {
                                    var68 = hxd.Key.isDown(var739);
                                } else {
                                    var68 = false;
                                }
                            } else {
                                var68 = true;
                            }
                            if (!(!var68 && !var708.padIsDown(var708.get_bindings().padA[10]) && !var708.padIsDown(var708.get_bindings().padB[10])) || var708.padIsDown(var708.get_bindings().padC[10])) {
                                var638 = 1.0 * var621;
                            } else {
                                var638 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller5.parent.suspendTimer) {
                        var638 = 0.0;
                    } else {
                        var639 = controller5.parent;
                        var643 = var639.get_bindings().primary[12];
                        if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var643 >= 0) {
                            var653 = hxd.Key.isDown(var643);
                        } else {
                            var653 = false;
                        }
                        if (!var653) {
                            var657 = var639.get_bindings().secondary[12];
                            if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var657 >= 0) {
                                var667 = hxd.Key.isDown(var657);
                            } else {
                                var667 = false;
                            }
                        } else {
                            var667 = true;
                        }
                        if (!var667) {
                            var671 = var639.get_bindings().third[12];
                            if (var639.mode & tool.Controller.ENABLE_KEY != 0 && var671 >= 0) {
                                var681 = hxd.Key.isDown(var671);
                            } else {
                                var681 = false;
                            }
                        } else {
                            var681 = true;
                        }
                        if (!(!var681 && !var639.padIsDown(var639.get_bindings().padA[12]) && !var639.padIsDown(var639.get_bindings().padB[12])) || var639.padIsDown(var639.get_bindings().padC[12])) {
                            var638 = -1.0 * var621;
                        } else {
                            var708 = controller5.parent;
                            var712 = var708.get_bindings().primary[10];
                            if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var712 >= 0) {
                                var722 = hxd.Key.isDown(var712);
                            } else {
                                var722 = false;
                            }
                            if (!var722) {
                                var726 = var708.get_bindings().secondary[10];
                                if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var726 >= 0) {
                                    var67 = hxd.Key.isDown(var726);
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = true;
                            }
                            if (!var67) {
                                var739 = var708.get_bindings().third[10];
                                if (var708.mode & tool.Controller.ENABLE_KEY != 0 && var739 >= 0) {
                                    var68 = hxd.Key.isDown(var739);
                                } else {
                                    var68 = false;
                                }
                            } else {
                                var68 = true;
                            }
                            if (!(!var68 && !var708.padIsDown(var708.get_bindings().padA[10]) && !var708.padIsDown(var708.get_bindings().padB[10])) || var708.padIsDown(var708.get_bindings().padC[10])) {
                                var638 = 1.0 * var621;
                            } else {
                                var638 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var638 = 0.0;
            }
            var777 = !(var638 < 0.0);
        } else {
            var777 = false;
        }
        var var941: Bool;
        if (!var777) {
            var controller6: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var785: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller6.getMovementSticks(true);
            var leftDeadZone6: Null<Float> = controller6.leftDeadZone;
            var var802: Float;
            if (!controller6.manualLock && !controller6.parent.isLocked) {
                var var803: tool.Controller;
                var var807: Int;
                var var817: Bool;
                var var821: Int;
                var var831: Bool;
                var var835: Int;
                var var845: Bool;
                var var872: tool.Controller;
                var var876: Int;
                var var886: Bool;
                var var890: Int;
                var var900: Bool;
                var var904: Int;
                var var69: Bool;
                if (controller6.parent.exclusiveId != null) {
                    if (controller6.parent.exclusiveId != controller6.id || Sys.time() < controller6.parent.suspendTimer) {
                        var802 = 0.0;
                    } else {
                        var803 = controller6.parent;
                        var807 = var803.get_bindings().primary[12];
                        if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var807 >= 0) {
                            var817 = hxd.Key.isDown(var807);
                        } else {
                            var817 = false;
                        }
                        if (!var817) {
                            var821 = var803.get_bindings().secondary[12];
                            if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                var831 = hxd.Key.isDown(var821);
                            } else {
                                var831 = false;
                            }
                        } else {
                            var831 = true;
                        }
                        if (!var831) {
                            var835 = var803.get_bindings().third[12];
                            if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                var845 = hxd.Key.isDown(var835);
                            } else {
                                var845 = false;
                            }
                        } else {
                            var845 = true;
                        }
                        if (!(!var845 && !var803.padIsDown(var803.get_bindings().padA[12]) && !var803.padIsDown(var803.get_bindings().padB[12])) || var803.padIsDown(var803.get_bindings().padC[12])) {
                            var802 = -1.0 * var785;
                        } else {
                            var872 = controller6.parent;
                            var876 = var872.get_bindings().primary[10];
                            if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var876 >= 0) {
                                var886 = hxd.Key.isDown(var876);
                            } else {
                                var886 = false;
                            }
                            if (!var886) {
                                var890 = var872.get_bindings().secondary[10];
                                if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var890 >= 0) {
                                    var900 = hxd.Key.isDown(var890);
                                } else {
                                    var900 = false;
                                }
                            } else {
                                var900 = true;
                            }
                            if (!var900) {
                                var904 = var872.get_bindings().third[10];
                                if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var904 >= 0) {
                                    var69 = hxd.Key.isDown(var904);
                                } else {
                                    var69 = false;
                                }
                            } else {
                                var69 = true;
                            }
                            if (!(!var69 && !var872.padIsDown(var872.get_bindings().padA[10]) && !var872.padIsDown(var872.get_bindings().padB[10])) || var872.padIsDown(var872.get_bindings().padC[10])) {
                                var802 = 1.0 * var785;
                            } else {
                                var802 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller6.parent.suspendTimer) {
                        var802 = 0.0;
                    } else {
                        var803 = controller6.parent;
                        var807 = var803.get_bindings().primary[12];
                        if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var807 >= 0) {
                            var817 = hxd.Key.isDown(var807);
                        } else {
                            var817 = false;
                        }
                        if (!var817) {
                            var821 = var803.get_bindings().secondary[12];
                            if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                var831 = hxd.Key.isDown(var821);
                            } else {
                                var831 = false;
                            }
                        } else {
                            var831 = true;
                        }
                        if (!var831) {
                            var835 = var803.get_bindings().third[12];
                            if (var803.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                var845 = hxd.Key.isDown(var835);
                            } else {
                                var845 = false;
                            }
                        } else {
                            var845 = true;
                        }
                        if (!(!var845 && !var803.padIsDown(var803.get_bindings().padA[12]) && !var803.padIsDown(var803.get_bindings().padB[12])) || var803.padIsDown(var803.get_bindings().padC[12])) {
                            var802 = -1.0 * var785;
                        } else {
                            var872 = controller6.parent;
                            var876 = var872.get_bindings().primary[10];
                            if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var876 >= 0) {
                                var886 = hxd.Key.isDown(var876);
                            } else {
                                var886 = false;
                            }
                            if (!var886) {
                                var890 = var872.get_bindings().secondary[10];
                                if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var890 >= 0) {
                                    var900 = hxd.Key.isDown(var890);
                                } else {
                                    var900 = false;
                                }
                            } else {
                                var900 = true;
                            }
                            if (!var900) {
                                var904 = var872.get_bindings().third[10];
                                if (var872.mode & tool.Controller.ENABLE_KEY != 0 && var904 >= 0) {
                                    var69 = hxd.Key.isDown(var904);
                                } else {
                                    var69 = false;
                                }
                            } else {
                                var69 = true;
                            }
                            if (!(!var69 && !var872.padIsDown(var872.get_bindings().padA[10]) && !var872.padIsDown(var872.get_bindings().padB[10])) || var872.padIsDown(var872.get_bindings().padC[10])) {
                                var802 = 1.0 * var785;
                            } else {
                                var802 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var802 = 0.0;
            }
            var941 = var802 > 0.0;
        } else {
            var941 = true;
        }
        this.isHovering = var941 || isJumping;
        var var1106: Bool;
        if (lastFrameNeutral) {
            var controller7: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var950: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller7.getMovementSticks(true);
            var leftDeadZone7: Null<Float> = controller7.leftDeadZone;
            var var967: Float;
            if (!controller7.manualLock && !controller7.parent.isLocked) {
                var var968: tool.Controller;
                var var972: Int;
                var var982: Bool;
                var var986: Int;
                var var996: Bool;
                var var1000: Int;
                var var1010: Bool;
                var var1037: tool.Controller;
                var var1041: Int;
                var var1051: Bool;
                var var1055: Int;
                var var1065: Bool;
                var var1069: Int;
                var var70: Bool;
                if (controller7.parent.exclusiveId != null) {
                    if (controller7.parent.exclusiveId != controller7.id || Sys.time() < controller7.parent.suspendTimer) {
                        var967 = 0.0;
                    } else {
                        var968 = controller7.parent;
                        var972 = var968.get_bindings().primary[12];
                        if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var972 >= 0) {
                            var982 = hxd.Key.isDown(var972);
                        } else {
                            var982 = false;
                        }
                        if (!var982) {
                            var986 = var968.get_bindings().secondary[12];
                            if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var986 >= 0) {
                                var996 = hxd.Key.isDown(var986);
                            } else {
                                var996 = false;
                            }
                        } else {
                            var996 = true;
                        }
                        if (!var996) {
                            var1000 = var968.get_bindings().third[12];
                            if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var1000 >= 0) {
                                var1010 = hxd.Key.isDown(var1000);
                            } else {
                                var1010 = false;
                            }
                        } else {
                            var1010 = true;
                        }
                        if (!(!var1010 && !var968.padIsDown(var968.get_bindings().padA[12]) && !var968.padIsDown(var968.get_bindings().padB[12])) || var968.padIsDown(var968.get_bindings().padC[12])) {
                            var967 = -1.0 * var950;
                        } else {
                            var1037 = controller7.parent;
                            var1041 = var1037.get_bindings().primary[10];
                            if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1041 >= 0) {
                                var1051 = hxd.Key.isDown(var1041);
                            } else {
                                var1051 = false;
                            }
                            if (!var1051) {
                                var1055 = var1037.get_bindings().secondary[10];
                                if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1055 >= 0) {
                                    var1065 = hxd.Key.isDown(var1055);
                                } else {
                                    var1065 = false;
                                }
                            } else {
                                var1065 = true;
                            }
                            if (!var1065) {
                                var1069 = var1037.get_bindings().third[10];
                                if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1069 >= 0) {
                                    var70 = hxd.Key.isDown(var1069);
                                } else {
                                    var70 = false;
                                }
                            } else {
                                var70 = true;
                            }
                            if (!(!var70 && !var1037.padIsDown(var1037.get_bindings().padA[10]) && !var1037.padIsDown(var1037.get_bindings().padB[10])) || var1037.padIsDown(var1037.get_bindings().padC[10])) {
                                var967 = 1.0 * var950;
                            } else {
                                var967 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller7.parent.suspendTimer) {
                        var967 = 0.0;
                    } else {
                        var968 = controller7.parent;
                        var972 = var968.get_bindings().primary[12];
                        if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var972 >= 0) {
                            var982 = hxd.Key.isDown(var972);
                        } else {
                            var982 = false;
                        }
                        if (!var982) {
                            var986 = var968.get_bindings().secondary[12];
                            if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var986 >= 0) {
                                var996 = hxd.Key.isDown(var986);
                            } else {
                                var996 = false;
                            }
                        } else {
                            var996 = true;
                        }
                        if (!var996) {
                            var1000 = var968.get_bindings().third[12];
                            if (var968.mode & tool.Controller.ENABLE_KEY != 0 && var1000 >= 0) {
                                var1010 = hxd.Key.isDown(var1000);
                            } else {
                                var1010 = false;
                            }
                        } else {
                            var1010 = true;
                        }
                        if (!(!var1010 && !var968.padIsDown(var968.get_bindings().padA[12]) && !var968.padIsDown(var968.get_bindings().padB[12])) || var968.padIsDown(var968.get_bindings().padC[12])) {
                            var967 = -1.0 * var950;
                        } else {
                            var1037 = controller7.parent;
                            var1041 = var1037.get_bindings().primary[10];
                            if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1041 >= 0) {
                                var1051 = hxd.Key.isDown(var1041);
                            } else {
                                var1051 = false;
                            }
                            if (!var1051) {
                                var1055 = var1037.get_bindings().secondary[10];
                                if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1055 >= 0) {
                                    var1065 = hxd.Key.isDown(var1055);
                                } else {
                                    var1065 = false;
                                }
                            } else {
                                var1065 = true;
                            }
                            if (!var1065) {
                                var1069 = var1037.get_bindings().third[10];
                                if (var1037.mode & tool.Controller.ENABLE_KEY != 0 && var1069 >= 0) {
                                    var70 = hxd.Key.isDown(var1069);
                                } else {
                                    var70 = false;
                                }
                            } else {
                                var70 = true;
                            }
                            if (!(!var70 && !var1037.padIsDown(var1037.get_bindings().padA[10]) && !var1037.padIsDown(var1037.get_bindings().padB[10])) || var1037.padIsDown(var1037.get_bindings().padC[10])) {
                                var967 = 1.0 * var950;
                            } else {
                                var967 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var967 = 0.0;
            }
            var1106 = var967 < 0.0;
        } else {
            var1106 = false;
        }
        if (var1106) {
            var cd3: tool.Cooldown = this.cd;
            var var1115: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1098907648);
            if (get3 != null && var1115 < get3.frames && false) {
            } else {
                if (var1115 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var1115;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1098907648, var1115);
                        cd3.fastCheck.set(1098907648, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
        }
        var map2: LevelMap = this.owner._level.map;
        var var1145: Int = this.owner.cx + 1 + this.owner.cy * map2.wid;
        var var1148: Bool;
        if (var1145 >= map2.fastSpots.length) {
            var1148 = false;
        } else {
            var var73: SpotFlags = map2.fastSpots[var1145];
            if (var73 != null) {
                var var1154: Int;
                if (31 < 0) {
                    var1154 = var73.high;
                } else {
                    var1154 = var73.low;
                }
                var1148 = var1154 & 1 << 0 != 0;
            } else {
                var1148 = false;
            }
        }
        var var1319: Bool;
        if (var1148) {
            var controller8: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1166: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller8.getMovementSticks(true);
            var leftDeadZone8: Null<Float> = controller8.leftDeadZone;
            var var1183: Float;
            if (!controller8.manualLock && !controller8.parent.isLocked) {
                var var1184: tool.Controller;
                var var1188: Int;
                var var1198: Bool;
                var var1202: Int;
                var var1211: Bool;
                var var1215: Int;
                var var1225: Bool;
                var var1252: tool.Controller;
                var var1256: Int;
                var var1266: Bool;
                var var1270: Int;
                var var75: Bool;
                var var1282: Int;
                var var77: Bool;
                if (controller8.parent.exclusiveId != null) {
                    if (controller8.parent.exclusiveId != controller8.id || Sys.time() < controller8.parent.suspendTimer) {
                        var1183 = 0.0;
                    } else {
                        var1184 = controller8.parent;
                        var1188 = var1184.get_bindings().primary[12];
                        if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1188 >= 0) {
                            var1198 = hxd.Key.isDown(var1188);
                        } else {
                            var1198 = false;
                        }
                        if (!var1198) {
                            var1202 = var1184.get_bindings().secondary[12];
                            if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1202 >= 0) {
                                var1211 = hxd.Key.isDown(var1202);
                            } else {
                                var1211 = false;
                            }
                        } else {
                            var1211 = true;
                        }
                        if (!var1211) {
                            var1215 = var1184.get_bindings().third[12];
                            if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1215 >= 0) {
                                var1225 = hxd.Key.isDown(var1215);
                            } else {
                                var1225 = false;
                            }
                        } else {
                            var1225 = true;
                        }
                        if (!(!var1225 && !var1184.padIsDown(var1184.get_bindings().padA[12]) && !var1184.padIsDown(var1184.get_bindings().padB[12])) || var1184.padIsDown(var1184.get_bindings().padC[12])) {
                            var1183 = -1.0 * var1166;
                        } else {
                            var1252 = controller8.parent;
                            var1256 = var1252.get_bindings().primary[10];
                            if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1256 >= 0) {
                                var1266 = hxd.Key.isDown(var1256);
                            } else {
                                var1266 = false;
                            }
                            if (!var1266) {
                                var1270 = var1252.get_bindings().secondary[10];
                                if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1270 >= 0) {
                                    var75 = hxd.Key.isDown(var1270);
                                } else {
                                    var75 = false;
                                }
                            } else {
                                var75 = true;
                            }
                            if (!var75) {
                                var1282 = var1252.get_bindings().third[10];
                                if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1282 >= 0) {
                                    var77 = hxd.Key.isDown(var1282);
                                } else {
                                    var77 = false;
                                }
                            } else {
                                var77 = true;
                            }
                            if (!(!var77 && !var1252.padIsDown(var1252.get_bindings().padA[10]) && !var1252.padIsDown(var1252.get_bindings().padB[10])) || var1252.padIsDown(var1252.get_bindings().padC[10])) {
                                var1183 = 1.0 * var1166;
                            } else {
                                var1183 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller8.parent.suspendTimer) {
                        var1183 = 0.0;
                    } else {
                        var1184 = controller8.parent;
                        var1188 = var1184.get_bindings().primary[12];
                        if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1188 >= 0) {
                            var1198 = hxd.Key.isDown(var1188);
                        } else {
                            var1198 = false;
                        }
                        if (!var1198) {
                            var1202 = var1184.get_bindings().secondary[12];
                            if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1202 >= 0) {
                                var1211 = hxd.Key.isDown(var1202);
                            } else {
                                var1211 = false;
                            }
                        } else {
                            var1211 = true;
                        }
                        if (!var1211) {
                            var1215 = var1184.get_bindings().third[12];
                            if (var1184.mode & tool.Controller.ENABLE_KEY != 0 && var1215 >= 0) {
                                var1225 = hxd.Key.isDown(var1215);
                            } else {
                                var1225 = false;
                            }
                        } else {
                            var1225 = true;
                        }
                        if (!(!var1225 && !var1184.padIsDown(var1184.get_bindings().padA[12]) && !var1184.padIsDown(var1184.get_bindings().padB[12])) || var1184.padIsDown(var1184.get_bindings().padC[12])) {
                            var1183 = -1.0 * var1166;
                        } else {
                            var1252 = controller8.parent;
                            var1256 = var1252.get_bindings().primary[10];
                            if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1256 >= 0) {
                                var1266 = hxd.Key.isDown(var1256);
                            } else {
                                var1266 = false;
                            }
                            if (!var1266) {
                                var1270 = var1252.get_bindings().secondary[10];
                                if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1270 >= 0) {
                                    var75 = hxd.Key.isDown(var1270);
                                } else {
                                    var75 = false;
                                }
                            } else {
                                var75 = true;
                            }
                            if (!var75) {
                                var1282 = var1252.get_bindings().third[10];
                                if (var1252.mode & tool.Controller.ENABLE_KEY != 0 && var1282 >= 0) {
                                    var77 = hxd.Key.isDown(var1282);
                                } else {
                                    var77 = false;
                                }
                            } else {
                                var77 = true;
                            }
                            if (!(!var77 && !var1252.padIsDown(var1252.get_bindings().padA[10]) && !var1252.padIsDown(var1252.get_bindings().padB[10])) || var1252.padIsDown(var1252.get_bindings().padC[10])) {
                                var1183 = 1.0 * var1166;
                            } else {
                                var1183 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var1183 = 0.0;
            }
            var1319 = var1183 > 0.0;
        } else {
            var1319 = false;
        }
        if (var1319) {
            this.owner.setPosCase(this.owner.cx + 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var map3: LevelMap = this.owner._level.map;
        var var1342: Int = this.owner.cx - 1 + this.owner.cy * map3.wid;
        var var1345: Bool;
        if (var1342 >= map3.fastSpots.length) {
            var1345 = false;
        } else {
            var var1348: SpotFlags = map3.fastSpots[var1342];
            if (var1348 != null) {
                var var1352: Int;
                if (31 < 0) {
                    var1352 = var1348.high;
                } else {
                    var1352 = var1348.low;
                }
                var1345 = var1352 & 1 << 0 != 0;
            } else {
                var1345 = false;
            }
        }
        var var1517: Bool;
        if (var1345) {
            var controller9: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1364: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller9.getMovementSticks(true);
            var leftDeadZone9: Null<Float> = controller9.leftDeadZone;
            var var1381: Float;
            if (!controller9.manualLock && !controller9.parent.isLocked) {
                var var1382: tool.Controller;
                var var1386: Int;
                var var1396: Bool;
                var var1400: Int;
                var var1409: Bool;
                var var1413: Int;
                var var1423: Bool;
                var var1450: tool.Controller;
                var var1454: Int;
                var var1464: Bool;
                var var1468: Int;
                var var81: Bool;
                var var1480: Int;
                var var83: Bool;
                if (controller9.parent.exclusiveId != null) {
                    if (controller9.parent.exclusiveId != controller9.id || Sys.time() < controller9.parent.suspendTimer) {
                        var1381 = 0.0;
                    } else {
                        var1382 = controller9.parent;
                        var1386 = var1382.get_bindings().primary[12];
                        if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1386 >= 0) {
                            var1396 = hxd.Key.isDown(var1386);
                        } else {
                            var1396 = false;
                        }
                        if (!var1396) {
                            var1400 = var1382.get_bindings().secondary[12];
                            if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1400 >= 0) {
                                var1409 = hxd.Key.isDown(var1400);
                            } else {
                                var1409 = false;
                            }
                        } else {
                            var1409 = true;
                        }
                        if (!var1409) {
                            var1413 = var1382.get_bindings().third[12];
                            if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1413 >= 0) {
                                var1423 = hxd.Key.isDown(var1413);
                            } else {
                                var1423 = false;
                            }
                        } else {
                            var1423 = true;
                        }
                        if (!(!var1423 && !var1382.padIsDown(var1382.get_bindings().padA[12]) && !var1382.padIsDown(var1382.get_bindings().padB[12])) || var1382.padIsDown(var1382.get_bindings().padC[12])) {
                            var1381 = -1.0 * var1364;
                        } else {
                            var1450 = controller9.parent;
                            var1454 = var1450.get_bindings().primary[10];
                            if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1454 >= 0) {
                                var1464 = hxd.Key.isDown(var1454);
                            } else {
                                var1464 = false;
                            }
                            if (!var1464) {
                                var1468 = var1450.get_bindings().secondary[10];
                                if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1468 >= 0) {
                                    var81 = hxd.Key.isDown(var1468);
                                } else {
                                    var81 = false;
                                }
                            } else {
                                var81 = true;
                            }
                            if (!var81) {
                                var1480 = var1450.get_bindings().third[10];
                                if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1480 >= 0) {
                                    var83 = hxd.Key.isDown(var1480);
                                } else {
                                    var83 = false;
                                }
                            } else {
                                var83 = true;
                            }
                            if (!(!var83 && !var1450.padIsDown(var1450.get_bindings().padA[10]) && !var1450.padIsDown(var1450.get_bindings().padB[10])) || var1450.padIsDown(var1450.get_bindings().padC[10])) {
                                var1381 = 1.0 * var1364;
                            } else {
                                var1381 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller9.parent.suspendTimer) {
                        var1381 = 0.0;
                    } else {
                        var1382 = controller9.parent;
                        var1386 = var1382.get_bindings().primary[12];
                        if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1386 >= 0) {
                            var1396 = hxd.Key.isDown(var1386);
                        } else {
                            var1396 = false;
                        }
                        if (!var1396) {
                            var1400 = var1382.get_bindings().secondary[12];
                            if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1400 >= 0) {
                                var1409 = hxd.Key.isDown(var1400);
                            } else {
                                var1409 = false;
                            }
                        } else {
                            var1409 = true;
                        }
                        if (!var1409) {
                            var1413 = var1382.get_bindings().third[12];
                            if (var1382.mode & tool.Controller.ENABLE_KEY != 0 && var1413 >= 0) {
                                var1423 = hxd.Key.isDown(var1413);
                            } else {
                                var1423 = false;
                            }
                        } else {
                            var1423 = true;
                        }
                        if (!(!var1423 && !var1382.padIsDown(var1382.get_bindings().padA[12]) && !var1382.padIsDown(var1382.get_bindings().padB[12])) || var1382.padIsDown(var1382.get_bindings().padC[12])) {
                            var1381 = -1.0 * var1364;
                        } else {
                            var1450 = controller9.parent;
                            var1454 = var1450.get_bindings().primary[10];
                            if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1454 >= 0) {
                                var1464 = hxd.Key.isDown(var1454);
                            } else {
                                var1464 = false;
                            }
                            if (!var1464) {
                                var1468 = var1450.get_bindings().secondary[10];
                                if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1468 >= 0) {
                                    var81 = hxd.Key.isDown(var1468);
                                } else {
                                    var81 = false;
                                }
                            } else {
                                var81 = true;
                            }
                            if (!var81) {
                                var1480 = var1450.get_bindings().third[10];
                                if (var1450.mode & tool.Controller.ENABLE_KEY != 0 && var1480 >= 0) {
                                    var83 = hxd.Key.isDown(var1480);
                                } else {
                                    var83 = false;
                                }
                            } else {
                                var83 = true;
                            }
                            if (!(!var83 && !var1450.padIsDown(var1450.get_bindings().padA[10]) && !var1450.padIsDown(var1450.get_bindings().padB[10])) || var1450.padIsDown(var1450.get_bindings().padC[10])) {
                                var1381 = 1.0 * var1364;
                            } else {
                                var1381 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var1381 = 0.0;
            }
            var1517 = var1381 > 0.0;
        } else {
            var1517 = false;
        }
        if (var1517) {
            this.owner.setPosCase(this.owner.cx - 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var map4: LevelMap = this.owner._level.map;
        var var1539: Int = this.owner.cx + this.owner.cy * map4.wid;
        var var1542: Bool;
        if (var1539 >= map4.fastSpots.length) {
            var1542 = false;
        } else {
            var var1545: SpotFlags = map4.fastSpots[var1539];
            if (var1545 != null) {
                var var1549: Int;
                if (31 < 0) {
                    var1549 = var1545.high;
                } else {
                    var1549 = var1545.low;
                }
                var1542 = var1549 & 1 << 0 != 0;
            } else {
                var1542 = false;
            }
        }
        var var1715: Bool;
        if (var1542) {
            var controller10: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1561: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller10.getMovementSticks(true);
            var leftDeadZone10: Null<Float> = controller10.leftDeadZone;
            var var1578: Float;
            if (!controller10.manualLock && !controller10.parent.isLocked) {
                var var1579: tool.Controller;
                var var1583: Int;
                var var1593: Bool;
                var var1597: Int;
                var var1606: Bool;
                var var1610: Int;
                var var1620: Bool;
                var var1647: tool.Controller;
                var var1651: Int;
                var var1661: Bool;
                var var1665: Int;
                var var86: Bool;
                var var1677: Int;
                var var88: Bool;
                if (controller10.parent.exclusiveId != null) {
                    if (controller10.parent.exclusiveId != controller10.id || Sys.time() < controller10.parent.suspendTimer) {
                        var1578 = 0.0;
                    } else {
                        var1579 = controller10.parent;
                        var1583 = var1579.get_bindings().primary[12];
                        if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1583 >= 0) {
                            var1593 = hxd.Key.isDown(var1583);
                        } else {
                            var1593 = false;
                        }
                        if (!var1593) {
                            var1597 = var1579.get_bindings().secondary[12];
                            if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1597 >= 0) {
                                var1606 = hxd.Key.isDown(var1597);
                            } else {
                                var1606 = false;
                            }
                        } else {
                            var1606 = true;
                        }
                        if (!var1606) {
                            var1610 = var1579.get_bindings().third[12];
                            if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1610 >= 0) {
                                var1620 = hxd.Key.isDown(var1610);
                            } else {
                                var1620 = false;
                            }
                        } else {
                            var1620 = true;
                        }
                        if (!(!var1620 && !var1579.padIsDown(var1579.get_bindings().padA[12]) && !var1579.padIsDown(var1579.get_bindings().padB[12])) || var1579.padIsDown(var1579.get_bindings().padC[12])) {
                            var1578 = -1.0 * var1561;
                        } else {
                            var1647 = controller10.parent;
                            var1651 = var1647.get_bindings().primary[10];
                            if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1651 >= 0) {
                                var1661 = hxd.Key.isDown(var1651);
                            } else {
                                var1661 = false;
                            }
                            if (!var1661) {
                                var1665 = var1647.get_bindings().secondary[10];
                                if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1665 >= 0) {
                                    var86 = hxd.Key.isDown(var1665);
                                } else {
                                    var86 = false;
                                }
                            } else {
                                var86 = true;
                            }
                            if (!var86) {
                                var1677 = var1647.get_bindings().third[10];
                                if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1677 >= 0) {
                                    var88 = hxd.Key.isDown(var1677);
                                } else {
                                    var88 = false;
                                }
                            } else {
                                var88 = true;
                            }
                            if (!(!var88 && !var1647.padIsDown(var1647.get_bindings().padA[10]) && !var1647.padIsDown(var1647.get_bindings().padB[10])) || var1647.padIsDown(var1647.get_bindings().padC[10])) {
                                var1578 = 1.0 * var1561;
                            } else {
                                var1578 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller10.parent.suspendTimer) {
                        var1578 = 0.0;
                    } else {
                        var1579 = controller10.parent;
                        var1583 = var1579.get_bindings().primary[12];
                        if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1583 >= 0) {
                            var1593 = hxd.Key.isDown(var1583);
                        } else {
                            var1593 = false;
                        }
                        if (!var1593) {
                            var1597 = var1579.get_bindings().secondary[12];
                            if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1597 >= 0) {
                                var1606 = hxd.Key.isDown(var1597);
                            } else {
                                var1606 = false;
                            }
                        } else {
                            var1606 = true;
                        }
                        if (!var1606) {
                            var1610 = var1579.get_bindings().third[12];
                            if (var1579.mode & tool.Controller.ENABLE_KEY != 0 && var1610 >= 0) {
                                var1620 = hxd.Key.isDown(var1610);
                            } else {
                                var1620 = false;
                            }
                        } else {
                            var1620 = true;
                        }
                        if (!(!var1620 && !var1579.padIsDown(var1579.get_bindings().padA[12]) && !var1579.padIsDown(var1579.get_bindings().padB[12])) || var1579.padIsDown(var1579.get_bindings().padC[12])) {
                            var1578 = -1.0 * var1561;
                        } else {
                            var1647 = controller10.parent;
                            var1651 = var1647.get_bindings().primary[10];
                            if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1651 >= 0) {
                                var1661 = hxd.Key.isDown(var1651);
                            } else {
                                var1661 = false;
                            }
                            if (!var1661) {
                                var1665 = var1647.get_bindings().secondary[10];
                                if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1665 >= 0) {
                                    var86 = hxd.Key.isDown(var1665);
                                } else {
                                    var86 = false;
                                }
                            } else {
                                var86 = true;
                            }
                            if (!var86) {
                                var1677 = var1647.get_bindings().third[10];
                                if (var1647.mode & tool.Controller.ENABLE_KEY != 0 && var1677 >= 0) {
                                    var88 = hxd.Key.isDown(var1677);
                                } else {
                                    var88 = false;
                                }
                            } else {
                                var88 = true;
                            }
                            if (!(!var88 && !var1647.padIsDown(var1647.get_bindings().padA[10]) && !var1647.padIsDown(var1647.get_bindings().padB[10])) || var1647.padIsDown(var1647.get_bindings().padC[10])) {
                                var1578 = 1.0 * var1561;
                            } else {
                                var1578 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var1578 = 0.0;
            }
            var1715 = !(var1578 < 0.0);
        } else {
            var1715 = false;
        }
        if (var1715) {
            this.targetCy = this.owner.cy;
            var controller11: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1725: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller11.getMovementSticks(true);
            var leftDeadZone11: Null<Float> = controller11.leftDeadZone;
            var var1742: Float;
            if (!controller11.manualLock && !controller11.parent.isLocked) {
                var var1743: tool.Controller;
                var var1747: Int;
                var var1757: Bool;
                var var1761: Int;
                var var1771: Bool;
                var var1775: Int;
                var var1785: Bool;
                var var1812: tool.Controller;
                var var1816: Int;
                var var1826: Bool;
                var var1830: Int;
                var var1840: Bool;
                var var1844: Int;
                var var89: Bool;
                if (controller11.parent.exclusiveId != null) {
                    if (controller11.parent.exclusiveId != controller11.id || Sys.time() < controller11.parent.suspendTimer) {
                        var1742 = 0.0;
                    } else {
                        var1743 = controller11.parent;
                        var1747 = var1743.get_bindings().primary[12];
                        if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1747 >= 0) {
                            var1757 = hxd.Key.isDown(var1747);
                        } else {
                            var1757 = false;
                        }
                        if (!var1757) {
                            var1761 = var1743.get_bindings().secondary[12];
                            if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1761 >= 0) {
                                var1771 = hxd.Key.isDown(var1761);
                            } else {
                                var1771 = false;
                            }
                        } else {
                            var1771 = true;
                        }
                        if (!var1771) {
                            var1775 = var1743.get_bindings().third[12];
                            if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1775 >= 0) {
                                var1785 = hxd.Key.isDown(var1775);
                            } else {
                                var1785 = false;
                            }
                        } else {
                            var1785 = true;
                        }
                        if (!(!var1785 && !var1743.padIsDown(var1743.get_bindings().padA[12]) && !var1743.padIsDown(var1743.get_bindings().padB[12])) || var1743.padIsDown(var1743.get_bindings().padC[12])) {
                            var1742 = -1.0 * var1725;
                        } else {
                            var1812 = controller11.parent;
                            var1816 = var1812.get_bindings().primary[10];
                            if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1816 >= 0) {
                                var1826 = hxd.Key.isDown(var1816);
                            } else {
                                var1826 = false;
                            }
                            if (!var1826) {
                                var1830 = var1812.get_bindings().secondary[10];
                                if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1830 >= 0) {
                                    var1840 = hxd.Key.isDown(var1830);
                                } else {
                                    var1840 = false;
                                }
                            } else {
                                var1840 = true;
                            }
                            if (!var1840) {
                                var1844 = var1812.get_bindings().third[10];
                                if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1844 >= 0) {
                                    var89 = hxd.Key.isDown(var1844);
                                } else {
                                    var89 = false;
                                }
                            } else {
                                var89 = true;
                            }
                            if (!(!var89 && !var1812.padIsDown(var1812.get_bindings().padA[10]) && !var1812.padIsDown(var1812.get_bindings().padB[10])) || var1812.padIsDown(var1812.get_bindings().padC[10])) {
                                var1742 = 1.0 * var1725;
                            } else {
                                var1742 = 0.0;
                            }
                        }
                    }
                } else {
                    if (Sys.time() < controller11.parent.suspendTimer) {
                        var1742 = 0.0;
                    } else {
                        var1743 = controller11.parent;
                        var1747 = var1743.get_bindings().primary[12];
                        if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1747 >= 0) {
                            var1757 = hxd.Key.isDown(var1747);
                        } else {
                            var1757 = false;
                        }
                        if (!var1757) {
                            var1761 = var1743.get_bindings().secondary[12];
                            if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1761 >= 0) {
                                var1771 = hxd.Key.isDown(var1761);
                            } else {
                                var1771 = false;
                            }
                        } else {
                            var1771 = true;
                        }
                        if (!var1771) {
                            var1775 = var1743.get_bindings().third[12];
                            if (var1743.mode & tool.Controller.ENABLE_KEY != 0 && var1775 >= 0) {
                                var1785 = hxd.Key.isDown(var1775);
                            } else {
                                var1785 = false;
                            }
                        } else {
                            var1785 = true;
                        }
                        if (!(!var1785 && !var1743.padIsDown(var1743.get_bindings().padA[12]) && !var1743.padIsDown(var1743.get_bindings().padB[12])) || var1743.padIsDown(var1743.get_bindings().padC[12])) {
                            var1742 = -1.0 * var1725;
                        } else {
                            var1812 = controller11.parent;
                            var1816 = var1812.get_bindings().primary[10];
                            if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1816 >= 0) {
                                var1826 = hxd.Key.isDown(var1816);
                            } else {
                                var1826 = false;
                            }
                            if (!var1826) {
                                var1830 = var1812.get_bindings().secondary[10];
                                if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1830 >= 0) {
                                    var1840 = hxd.Key.isDown(var1830);
                                } else {
                                    var1840 = false;
                                }
                            } else {
                                var1840 = true;
                            }
                            if (!var1840) {
                                var1844 = var1812.get_bindings().third[10];
                                if (var1812.mode & tool.Controller.ENABLE_KEY != 0 && var1844 >= 0) {
                                    var89 = hxd.Key.isDown(var1844);
                                } else {
                                    var89 = false;
                                }
                            } else {
                                var89 = true;
                            }
                            if (!(!var89 && !var1812.padIsDown(var1812.get_bindings().padA[10]) && !var1812.padIsDown(var1812.get_bindings().padB[10])) || var1812.padIsDown(var1812.get_bindings().padC[10])) {
                                var1742 = 1.0 * var1725;
                            } else {
                                var1742 = 0.0;
                            }
                        }
                    }
                }
            } else {
                var1742 = 0.0;
            }
            if (var1742 > 0.0) {
                while (true) {
                    var owner2: Entity;
                    owner2 = this.owner;
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var owner3: Entity;
                    owner3 = this.owner;
                    var ownerCx: Int;
                    ownerCx = this.owner.cx;
                    var wid2: Int;
                    wid2 = map5.wid;
                    var var1890: Int;
                    var1890 = ownerCx + this.targetCy * map5.wid;
                    var var1893: Bool;
                    if (var1890 >= map5.fastSpots.length) {
                        var1893 = false;
                    } else {
                        var fastSpots2: Array<SpotFlags>;
                        fastSpots2 = cast map5.fastSpots;
                        var var1896: SpotFlags;
                        var1896 = map5.fastSpots[var1890];
                        if (var1896 != null) {
                            var var1900: Int;
                            if (31 < 0) {
                                var1900 = var1896.high;
                            } else {
                                var1900 = var1896.low;
                            }
                            var1893 = var1900 & 1 << 0 != 0;
                        } else {
                            var1893 = false;
                        }
                    }
                    if (!var1893) {
                        break;
                    }
                    this.targetCy--;
                }
            }
        } else {
            var hoverHeight: Int = (this.isHovering ? 3 : -1);
            this.targetCy = this.owner._level.map.getGroundY(this.owner.cx, this.owner.cy) - hoverHeight;
            var var1927: Int = this.owner._level.map.getCeilY(this.owner.cx, this.owner.cy, isJumping, null) + 2;
            var targetCy2: Int = this.targetCy;
            var var1929: Int;
            if (targetCy2 < var1927) {
                var1929 = var1927;
            } else {
                var1929 = targetCy2;
            }
            this.targetCy = var1929;
        }
        var var1939: Entity;
        var var24: String;
        if (!isJumping) {
            if (this.owner.affects[11].length > 0) {
                var1939 = this.owner;
                var1939.dy += this.owner.gravity * (this.owner.affects[11].length > 0 ? 2.4 : 1.5);
            } else {
                var owner4: Entity;
                owner4 = this.owner;
                var var1966: Float;
                var1966 = this.targetCy * 24 - (owner4.cy + owner4.yr) * 24.0;
                var var91: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var91 = null;
                } else {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam2191):
                                var24 = enumParam2191;
                            case Active(enumParam2192):
                                var24 = enumParam2192;
                            case Talisman(enumParam2193):
                                var24 = enumParam2193;
                            case BagItem(enumParam2194):
                                var24 = enumParam2194;
                            case __D_Passive:
                                var24 = null;
                            case Consumable(enumParam2195):
                                var24 = enumParam2195;
                            case PreciousLoot(enumParam2196):
                                var24 = enumParam2196;
                            case Meta(enumParam2197):
                                var24 = enumParam2197;
                            case Perk(enumParam2198):
                                var24 = enumParam2198;
                            case Skin(enumParam2199):
                                var24 = enumParam2199;
                            case Head(enumParam2200):
                                var24 = enumParam2200;
                            case Aspect(enumParam2201):
                                var24 = enumParam2201;
                            case BossRushStatueUnlock(enumParam2202):
                                var24 = enumParam2202;
                        }
                        item3._itemData = dataItem.byId.get(var24);
                    }
                    var91 = item3._itemData;
                }
                var var1988: Float;
                var1988 = var1966 / cast(var91.props.limit, Float);
                var heightDiff: Float;
                heightDiff = (var1988 < -1.0 ? -1.0 : (var1988 > 1.0 ? 1.0 : var1988));
                var var1990: Float;
                var1990 = (heightDiff < 0.0 ? -heightDiff : heightDiff);
                var var99: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var99 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam2203):
                                var24 = enumParam2203;
                            case Active(enumParam2204):
                                var24 = enumParam2204;
                            case Talisman(enumParam2205):
                                var24 = enumParam2205;
                            case BagItem(enumParam2206):
                                var24 = enumParam2206;
                            case __D_Passive:
                                var24 = null;
                            case Consumable(enumParam2207):
                                var24 = enumParam2207;
                            case PreciousLoot(enumParam2208):
                                var24 = enumParam2208;
                            case Meta(enumParam2209):
                                var24 = enumParam2209;
                            case Perk(enumParam2210):
                                var24 = enumParam2210;
                            case Skin(enumParam2211):
                                var24 = enumParam2211;
                            case Head(enumParam2212):
                                var24 = enumParam2212;
                            case Aspect(enumParam2213):
                                var24 = enumParam2213;
                            case BossRushStatueUnlock(enumParam2214):
                                var24 = enumParam2214;
                        }
                        item4._itemData = dataItem2.byId.get(var24);
                    }
                    var99 = item4._itemData;
                }
                if (cast(var99.props.size, Float) < var1990) {
                    var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var101 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam2215):
                                    var24 = enumParam2215;
                                case Active(enumParam2216):
                                    var24 = enumParam2216;
                                case Talisman(enumParam2217):
                                    var24 = enumParam2217;
                                case BagItem(enumParam2218):
                                    var24 = enumParam2218;
                                case __D_Passive:
                                    var24 = null;
                                case Consumable(enumParam2219):
                                    var24 = enumParam2219;
                                case PreciousLoot(enumParam2220):
                                    var24 = enumParam2220;
                                case Meta(enumParam2221):
                                    var24 = enumParam2221;
                                case Perk(enumParam2222):
                                    var24 = enumParam2222;
                                case Skin(enumParam2223):
                                    var24 = enumParam2223;
                                case Head(enumParam2224):
                                    var24 = enumParam2224;
                                case Aspect(enumParam2225):
                                    var24 = enumParam2225;
                                case BossRushStatueUnlock(enumParam2226):
                                    var24 = enumParam2226;
                            }
                            item5._itemData = dataItem3.byId.get(var24);
                        }
                        var101 = item5._itemData;
                    }
                    var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props2 = var101.props;
                }
                this.owner.dy = heightDiff;
                if (this.owner.dy <= 0.0) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._unsetK(1098907648);
                }
                if (this.owner.cy < this.targetCy && !this.cd.fastCheck.exists(1098907648)) {
                    var owner5: Entity;
                    owner5 = this.owner;
                    owner5.dy *= 0.33;
                }
            }
        } else {
            var1939 = this.owner;
            var1939.dy += this.owner.gravity * (this.owner.affects[11].length > 0 ? 2.4 : 1.5);
        }
        var dodgeSkill: tool.mainSkills.Dodge = (cast ((cast this.owner : en.Hero).mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Dodge)) : tool.mainSkills.Dodge);
        var var2080: Bool;
        if (dodgeSkill != null && dodgeSkill.isActive()) {
            var get5: tool.Cooldown.CdInst = dodgeSkill.cd.fastCheck.get(721420288);
            var var2075: Float;
            if (get5 == null) {
                var2075 = 0.0;
            } else {
                var2075 = get5.frames;
            }
            var2080 = var2075 / dodgeSkill.cd.baseFps > 0.25;
        } else {
            var2080 = false;
        }
        if (var2080) {
            this.owner.dy = 0.0;
            var owner6: Entity = this.owner;
            var bdx2: Float = owner6.bdx;
            var ownerDir: Int = this.owner.dir;
            var var2088: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var2088 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam2227):
                            var24 = enumParam2227;
                        case Active(enumParam2228):
                            var24 = enumParam2228;
                        case Talisman(enumParam2229):
                            var24 = enumParam2229;
                        case BagItem(enumParam2230):
                            var24 = enumParam2230;
                        case __D_Passive:
                            var24 = null;
                        case Consumable(enumParam2231):
                            var24 = enumParam2231;
                        case PreciousLoot(enumParam2232):
                            var24 = enumParam2232;
                        case Meta(enumParam2233):
                            var24 = enumParam2233;
                        case Perk(enumParam2234):
                            var24 = enumParam2234;
                        case Skin(enumParam2235):
                            var24 = enumParam2235;
                        case Head(enumParam2236):
                            var24 = enumParam2236;
                        case Aspect(enumParam2237):
                            var24 = enumParam2237;
                        case BossRushStatueUnlock(enumParam2238):
                            var24 = enumParam2238;
                    }
                    item6._itemData = dataItem4.byId.get(var24);
                }
                var2088 = item6._itemData;
            }
            var var2115: Float = ownerDir * cast(var2088.props.speed2, Float);
            var var2122: Float = 0.5 * (1.0 - dodgeSkill.cd._getRatio(721420288));
            owner6.bdx = bdx2 + var2115 * (var2122 < 1.0 ? 1.0 : var2122);
        }
        var cd5: tool.Cooldown = this.cd;
        var cd6: tool.Cooldown = this.cd;
        var var2130: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var2130 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam2239):
                        var24 = enumParam2239;
                    case Active(enumParam2240):
                        var24 = enumParam2240;
                    case Talisman(enumParam2241):
                        var24 = enumParam2241;
                    case BagItem(enumParam2242):
                        var24 = enumParam2242;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam2243):
                        var24 = enumParam2243;
                    case PreciousLoot(enumParam2244):
                        var24 = enumParam2244;
                    case Meta(enumParam2245):
                        var24 = enumParam2245;
                    case Perk(enumParam2246):
                        var24 = enumParam2246;
                    case Skin(enumParam2247):
                        var24 = enumParam2247;
                    case Head(enumParam2248):
                        var24 = enumParam2248;
                    case Aspect(enumParam2249):
                        var24 = enumParam2249;
                    case BossRushStatueUnlock(enumParam2250):
                        var24 = enumParam2250;
                }
                item7._itemData = dataItem5.byId.get(var24);
            }
            var2130 = item7._itemData;
        }
        var var2157: Float = cast(var2130.props.effectCD, Float) * cd6.baseFps;
        var var2161: Bool;
        if (cd5.fastCheck.exists(966787072)) {
            var2161 = true;
        } else {
            var var2166: Float = Math.ffloor(var2157 * 1000.0) / 1000.0;
            var get6: tool.Cooldown.CdInst = cd5.fastCheck.get(966787072);
            if (get6 != null && var2166 < get6.frames && false) {
            } else {
                if (var2166 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd5.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd5.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var2166;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(966787072, var2166);
                        cd5.fastCheck.set(966787072, cdInst2);
                        cd5.cdList.push(cdInst2);
                    }
                }
            }
            var2161 = false;
        }
        if (!var2161) {
            this.shootGround();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner.affects[61].length > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var35: Float = 0.06 * this.cd.baseFps;
            var var14: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                var14 = true;
            } else {
                var var39: Float;
                var39 = Math.ffloor(var35 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 != null && var39 < get2.frames && false) {
                } else {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(423624704, var39);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            if (!var14) {
                this.owner._level.fx.wings(this.owner, 8417483);
            }
            var var99: Bool;
            if (this.owner.affects[3].length > 0) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var var72: Float;
                var72 = 0.1 * this.cd.baseFps;
                var var22: Bool;
                if (cd3.fastCheck.exists(1101004800)) {
                    var22 = true;
                } else {
                    var var79: Float;
                    var79 = Math.ffloor(var72 * 1000.0) / 1000.0;
                    var get3: tool.Cooldown.CdInst;
                    get3 = cd3.fastCheck.get(1101004800);
                    if (get3 != null && var79 < get3.frames && false) {
                    } else {
                        if (var79 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var79;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(1101004800, var79);
                                cd3.fastCheck.set(1101004800, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var22 = false;
                }
                var99 = !var22;
            } else {
                var99 = false;
            }
            if (var99) {
                this.owner._level.fx.wingsDodge(this.owner, 8417483);
            }
        } else {
            var cd4: tool.Cooldown = this.cd;
            var var110: Float = 0.12 * this.cd.baseFps;
            var var114: Bool;
            if (cd4.fastCheck.exists(423624704)) {
                var114 = true;
            } else {
                var var119: Float;
                var119 = Math.ffloor(var110 * 1000.0) / 1000.0;
                var get4: tool.Cooldown.CdInst;
                get4 = cd4.fastCheck.get(423624704);
                if (get4 != null && var119 < get4.frames && false) {
                } else {
                    if (var119 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var119;
                        } else {
                            var cdInst3: tool.Cooldown.CdInst;
                            cdInst3 = new tool.Cooldown.CdInst(423624704, var119);
                            cd4.fastCheck.set(423624704, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var114 = false;
            }
            if (!var114 && this.owner.distToGroundCase() <= 4.0) {
                var groundY: Int;
                groundY = (this.owner._level.map.getGroundY(this.owner.cx, this.owner.cy) + 1) * 24;
                var owner4: Entity;
                owner4 = this.owner;
                var owner2: Entity;
                owner2 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                this.owner._level.fx.lightningBoltWhip((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, (owner3.cx + owner3.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1), groundY, Math.random() * 5.0, 8158428, 16770905, true);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.cleanSignal.remove(this.destroy);
        heroSignals.startHoldPullSignal.remove(this.destroy);
        heroSignals.startClimbingSignal.remove(this.onOwnerStartClimbing);
        heroSignals.jumpSignal.remove(this.onOwnerJump);
        heroSignals.touchGroundSignal.remove(this.onOwnerTouchGround);
        heroSignals.landSignal.remove(this.onOwnerLand);
        heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
        heroSignals.diveAttackLandSignal.remove(this.onOwnerDiveAttackLand);
    }

    public override function getCLID(): Int {
        return pow.Wings.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isHovering = true;
        this.lastFrameDy = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
