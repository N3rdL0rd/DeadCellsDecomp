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
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            var9 = (cast item3._itemData);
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
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_feather_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(() -> !this.destroyed, true, (null : Null<(hxd.snd.Channel) -> Void>));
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
        var pickFlag0: Bool = false;
        var pickLimit: Null<Int> = null;
        if (!atk.hasTag(17)) {
            return;
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var18: String;
        if (this.item == null) {
            var12 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                switch (item4.kind) {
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
            var12 = (cast item4._itemData);
        }
        var dotV: Float = owner2.getDoTValue(item3, var12.props.dps2, target, null);
        target.setAffectS(91, cast 3, dotV, null);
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
                        var footRatio: Float = 0.020833333333333332;
                        var var141: Float;
                        var141 = (target.cx + target.xr) - (e1.cx + e1.xr);
                        var var147: Float;
                        var147 = (target.cy + target.yr) - footRatio * target.hei;
                        var var153: Float;
                        var153 = (e1.cy + e1.yr) - footRatio * e1.hei;
                        var dyv: Float = var147 - var153;
                        var134 = var141 * var141 + dyv * dyv;
                    }
                    var133 = Math.sqrt(var134);
                }
                var var42: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var42 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    if (item5._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        switch (item5.kind) {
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
                        item5._itemData = dataItem2.byId.get(var18);
                    }
                    var42 = (cast item5._itemData);
                }
                var43 = var133 > cast(var42.props.distance, Float);
            } else {
                var43 = true;
            }
            var var779: Bool;
            if (!var43) {
                var var51: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var51 = false;
                } else {
                    var var49: LevelMap = (target._level == null ? null : target._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var49.wid && e1Cy3 >= 0 && e1Cy3 < var49.hei) {
                        var51 = var49.collisions[e1Cx3 + e1Cy3 * var49.wid] & 1 != 0;
                    } else {
                        var51 = true;
                    }
                }
                var var212: Bool;
                if (var51) {
                    var212 = target.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) || target.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var var221: Int;
                    var221 = Std.int((target.cx + target.xr) * 24.0 / 24.0);
                    var var234: Int;
                    var234 = Std.int((((target.cy + target.yr) * 24.0) - target.hei * 0.5) / 24.0);
                    var var243: Int;
                    var243 = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var var256: Int;
                    var256 = Std.int((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var257: Int;
                        var257 = var221;
                        var var61: Int;
                        var61 = var234;
                        var var62: Int;
                        var62 = var243;
                        var var63: Int;
                        var63 = var256;
                        var var259: LevelMap = (target._level == null ? null : target._level.map);
                        var var54: LevelMap;
                        var var297: Array<Int>;
                        var var298: Int;
                        var var300: Int;
                        var var302: Int;
                        var var69: Bool;
                        if (!(var221 >= 0 && var221 < var259.wid && var234 >= 0 && var234 < var259.hei) || (var221 >= 0 && var221 < var259.wid && var234 >= 0 && var234 < var259.hei ? var259.collisions[var221 + var234 * var259.wid] & 1 != 0 : true) && var259.collisions[var221 + var234 * var259.wid] & 4 == 0) {
                            if (pickFlag0) {
                                if (target._level == null) {
                                    var54 = null;
                                } else {
                                    var54 = target._level.map;
                                }
                                if (var221 >= 0 && var221 < var54.wid && var234 >= 0 && var234 < var54.hei) {
                                    var302 = var54.collisions[var221 + var234 * var54.wid];
                                    if (var302 & 8 != 0) {
                                        if (var54.hasColl(var221, var234 + 1)) {
                                            var69 = ({ var probeY: Int = var234 - 1; var221 >= 0 && var221 < var54.wid && probeY >= 0 && probeY < var54.hei && var54.collisions[var221 + probeY * var54.wid] & 512 != 0; });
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
                        var var72: Bool;
                        if (!var69) {
                            var var345: LevelMap = (target._level == null ? null : target._level.map);
                            var var347: Int;
                            var347 = cast(pickLimit, Int);
                            var var350: Int;
                            var350 = var221 + var234 * var345.wid;
                            if (var350 >= var345.fastSpots.length) {
                                var72 = false;
                            } else {
                                var var73: SpotFlags;
                                var73 = var345.fastSpots[var350];
                                if (var73 != null && (var347 > 31 ? var73.high : var73.low) & 1 << var347 != 0) { var72 = true; } else { var72 = false; }
                            }
                        } else {
                            var72 = true;
                        }
                        var var472: Bool;
                        if (var72) {
                            var var362: LevelMap = (target._level == null ? null : target._level.map);
                            var var67: LevelMap;
                            var var403: Array<Int>;
                            var var404: Int;
                            var var406: Int;
                            var var408: Int;
                            var var75: Bool;
                            if (!(var243 >= 0 && var243 < var362.wid && var256 >= 0 && var256 < var362.hei) || (var243 >= 0 && var243 < var362.wid && var256 >= 0 && var256 < var362.hei ? var362.collisions[var243 + var256 * var362.wid] & 1 != 0 : true) && var362.collisions[var243 + var256 * var362.wid] & 4 == 0) {
                                if (pickFlag0) {
                                    if (target._level == null) {
                                        var67 = null;
                                    } else {
                                        var67 = target._level.map;
                                    }
                                    if (var243 >= 0 && var243 < var67.wid && var256 >= 0 && var256 < var67.hei) {
                                        var408 = var67.collisions[var243 + var256 * var67.wid];
                                        if (var408 & 8 != 0) {
                                            if (var67.hasColl(var243, var256 + 1)) {
                                                var75 = ({ var probeY: Int = var256 - 1; var243 >= 0 && var243 < var67.wid && probeY >= 0 && probeY < var67.hei && var67.collisions[var243 + probeY * var67.wid] & 512 != 0; });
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
                            var var76: Bool;
                            if (!var75) {
                                var var453: LevelMap = (target._level == null ? null : target._level.map);
                                var var455: Int;
                                var455 = cast(pickLimit, Int);
                                var var458: Int;
                                var458 = var243 + var256 * var453.wid;
                                if (var458 >= var453.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var var463: SpotFlags;
                                    var463 = var453.fastSpots[var458];
                                    if (var463 != null && (var455 > 31 ? var463.high : var463.low) & 1 << var455 != 0) { var76 = true; } else { var76 = false; }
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
                            var var481: Bool;
                            var481 = ((var475 < 0 ? -var475 : var475)) > ((var476 < 0 ? -var476 : var476));
                            if (var481) {
                                var257 = var234;
                                var61 = var221;
                                var62 = var256;
                                var63 = var243;
                            }
                            if (var62 < var257) {
                                var swapT1: Int = var257;
                                var257 = var62;
                                var62 = swapT1;
                                var swapT2: Int = var61;
                                var61 = var63;
                                var63 = swapT2;
                            }
                            var var484: Int;
                            var484 = var62 - var257;
                            var var485: Int;
                            var485 = var63 - var61;
                            var var487: Int;
                            var487 = Math.floor(cast((var485 < 0 ? -var485 : var485), Int));
                            var var491: Int;
                            var491 = Math.floor(var484 / 2.0);
                            var var80: Int;
                            var80 = var61;
                            var var81: Int;
                            var81 = (var61 < var63 ? 1 : -1);
                            var var492: Bool;
                            var492 = true;
                            if (var481) {
                                for (var493 in var257...var62 + 1) {
                                    var var495: LevelMap = (target._level == null ? null : target._level.map);
                                    var var528: LevelMap;
                                    var var534: Array<Int>;
                                    var var535: Int;
                                    var var537: Int;
                                    var var539: Int;
                                    var var89: Bool;
                                    if (!(var80 >= 0 && var80 < var495.wid && var493 >= 0 && var493 < var495.hei) || (var80 >= 0 && var80 < var495.wid && var493 >= 0 && var493 < var495.hei ? var495.collisions[var80 + var493 * var495.wid] & 1 != 0 : true) && var495.collisions[var80 + var493 * var495.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (target._level == null) {
                                                var528 = null;
                                            } else {
                                                var528 = target._level.map;
                                            }
                                            if (var80 >= 0 && var80 < var528.wid && var493 >= 0 && var493 < var528.hei) {
                                                var539 = var528.collisions[var80 + var493 * var528.wid];
                                                if (var539 & 8 != 0) {
                                                    if (var528.hasColl(var80, var493 + 1)) {
                                                        var89 = ({ var probeY: Int = var493 - 1; var80 >= 0 && var80 < var528.wid && probeY >= 0 && probeY < var528.hei && var528.collisions[var80 + probeY * var528.wid] & 512 != 0; });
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
                                    var var91: Bool;
                                    if (!var89) {
                                        var var582: LevelMap = (target._level == null ? null : target._level.map);
                                        var var584: Int;
                                        var584 = cast(pickLimit, Int);
                                        var var587: Int;
                                        var587 = var80 + var493 * var582.wid;
                                        if (var587 >= var582.fastSpots.length) {
                                            var91 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var var592: SpotFlags;
                                            var592 = var582.fastSpots[var587];
                                            if (var592 != null && (var584 > 31 ? var592.high : var592.low) & 1 << var584 != 0) { var91 = true; } else { var91 = false; }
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
                                for (var609 in var257...var62 + 1) {
                                    var var611: LevelMap = (target._level == null ? null : target._level.map);
                                    var var647: LevelMap;
                                    var var653: Array<Int>;
                                    var var654: Int;
                                    var var656: Int;
                                    var var658: Int;
                                    var var702: Bool;
                                    if (!(var609 >= 0 && var609 < var611.wid && var80 >= 0 && var80 < var611.hei) || (var609 >= 0 && var609 < var611.wid && var80 >= 0 && var80 < var611.hei ? var611.collisions[var609 + var80 * var611.wid] & 1 != 0 : true) && var611.collisions[var609 + var80 * var611.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (target._level == null) {
                                                var647 = null;
                                            } else {
                                                var647 = target._level.map;
                                            }
                                            if (var609 >= 0 && var609 < var647.wid && var80 >= 0 && var80 < var647.hei) {
                                                var658 = var647.collisions[var609 + var80 * var647.wid];
                                                if (var658 & 8 != 0) {
                                                    if (var647.hasColl(var609, var80 + 1)) {
                                                        var702 = ({ var probeY: Int = var80 - 1; var609 >= 0 && var609 < var647.wid && probeY >= 0 && probeY < var647.hei && var647.collisions[var609 + probeY * var647.wid] & 512 != 0; });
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
                                    var var712: Bool;
                                    if (!var702) {
                                        var var704: LevelMap = (target._level == null ? null : target._level.map);
                                        var var706: Int;
                                        var706 = cast(pickLimit, Int);
                                        var var709: Int;
                                        var709 = var609 + var80 * var704.wid;
                                        if (var709 >= var704.fastSpots.length) {
                                            var712 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var var715: SpotFlags;
                                            var715 = var704.fastSpots[var709];
                                            if (var715 != null && (var706 > 31 ? var715.high : var715.low) & 1 << var706 != 0) { var712 = true; } else { var712 = false; }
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
                        var var92: ((Int, Int) -> Bool) = (pickFlag0 ? target.isPositionEmptyWithoutOneWay : target.isPositionEmpty);
                        if (!(var92(var221, var234) && var92(var243, var256))) {
                            var212 = false;
                        } else {
                            var var736: Int;
                            var736 = var256 - var234;
                            var var737: Int;
                            var737 = var243 - var221;
                            var var742: Bool;
                            var742 = ((var736 < 0 ? -var736 : var736)) > ((var737 < 0 ? -var737 : var737));
                            if (var742) {
                                var729 = var234;
                                var730 = var221;
                                var731 = var256;
                                var732 = var243;
                            }
                            if (var731 < var729) {
                                var swapT3: Int = var729;
                                var729 = var731;
                                var731 = swapT3;
                                var swapT4: Int = var730;
                                var730 = var732;
                                var732 = swapT4;
                            }
                            var var745: Int;
                            var745 = var731 - var729;
                            var var746: Int;
                            var746 = var732 - var730;
                            var var750: Int;
                            var750 = Math.floor(cast((var746 < 0 ? -var746 : var746), Int));
                            var var754: Int;
                            var754 = Math.floor(var745 / 2.0);
                            var var755: Int;
                            var755 = var730;
                            var var756: Int;
                            var756 = (var730 < var732 ? 1 : -1);
                            var var757: Bool;
                            var757 = true;
                            if (var742) {
                                for (var761 in var729...var731 + 1) {
                                    if (!var92(var755, var761)) {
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
                                for (var771 in var729...var731 + 1) {
                                    if (!var92(var771, var755)) {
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
            var var783: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var783 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    switch (item7.kind) {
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
                    item7._itemData = dataItem3.byId.get(var18);
                }
                var783 = (cast item7._itemData);
            }
            var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, var783.props.power);
            followUpAtk.dmgType = DamageType.Electricity;
            followUpAtk.addTag(14);
            tool.atk.AttackUtils.hit(followUpAtk, e1);
            var loader1 = hxd.Res.get_loader();
            var snd1: hxd.res.Sound = (cast loader1.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound) : hxd.res.Sound);
            var loader2 = hxd.Res.get_loader();
            var snds: Array<hxd.res.Sound> = [snd1, (cast loader2.loadCache("sfx/weapon/weapon_electricwhip_release2.wav", hxd.res.Sound) : hxd.res.Sound)];
            pr.Game.ME.curLevel.lAudio.playEventOn(snds[Std.random(2)], this.owner, 0.75, null, null);
            var var836: Float = ((target.cy + target.yr) * 24.0) - target.hei * 0.5;
            var var846: Float = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
            var midY: Float = ((var836 < var846 ? var836 : var846)) - 48.0;
            var e1Cx8: Float = e1.cx;
            var var854: Float = (e1Cx8 + e1.xr) * 24.0;
            var targetCx6: Float = target.cx;
            var midX: Float = (var854 + (targetCx6 + target.xr) * 24.0) / 2.0;
            var fx2: Fx = this.owner._level.fx;
            fx2.lightningBoltWhip((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - (e1.hei * 0.5), midX, midY, (Math.random()) * 5.0, 8158428, 16770905, true);
            var fx3: Fx = this.owner._level.fx;
            fx3.lightningBoltWhip(midX, midY, (target.cx + target.xr) * 24.0, ((target.cy + target.yr) * 24.0) - target.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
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
                        var footOffset: Float = 0.020833333333333332;
                        var cx2: Float;
                        cx2 = owner3.cx;
                        var var103: Float;
                        var103 = cx2 + owner3.xr;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var var107: Float;
                        var107 = var103 - (e1Cx2 + e1.xr);
                        var cy3: Float;
                        cy3 = owner3.cy;
                        var var111: Float;
                        var111 = cy3 + owner3.yr;
                        var var113: Float;
                        var113 = var111 - footOffset * owner3.hei;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var var117: Float;
                        var117 = e1Cy3 + e1.yr;
                        var var119: Float;
                        var119 = var117 - footOffset * e1.hei;
                        var deltaY: Float = var113 - var119;
                        var101 = var107 * var107 + deltaY * deltaY;
                    }
                    var11 = Math.sqrt(var101);
                }
                var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                        item3._itemData = dataItem.byId.get(var27);
                    }
                    var21 = (cast item3._itemData);
                }
                var30 = var11 > cast(var21.props.range, Float);
            } else {
                var30 = true;
            }
            var var737: Bool;
            if (!var30) {
                var tmpOwner: Entity = this.owner;
                var pickFlag0: Bool = false;
                var pickLimit: Null<Int> = null;
                var owner4: Entity = tmpOwner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                var var40: Bool;
                var40 = (is2 || Std.is(e1, en.active.EtheralDoorSocle)) && ({
                    var var37: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    e1Cx3 >= 0 && e1Cx3 < var37.wid && e1Cy >= 0 && e1Cy < var37.hei ? var37.collisions[e1Cx3 + e1Cy * var37.wid] & 1 != 0 : true;
                });
                var var170: Bool;
                if (var40) {
                    var var160: Int;
                    var160 = e1.cx - 1;
                    var170 = owner4.sightCheckCase(var160, e1.cy, (null : Null<Int>)) || owner4.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var cx5: Float;
                    cx5 = owner4.cx;
                    var var179: Int;
                    var179 = Std.int((cx5 + owner4.xr) * 24.0 / 24.0);
                    var cy5: Float;
                    cy5 = owner4.cy;
                    var var185: Float;
                    var185 = (cy5 + owner4.yr) * 24.0;
                    var var192: Int;
                    var192 = Std.int((var185 - owner4.hei * 0.5) / 24.0);
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var var201: Int;
                    var201 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var var207: Float;
                    var207 = (e1Cy6 + e1.yr) * 24.0;
                    var var214: Int;
                    var214 = Std.int((var207 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var215: Int;
                        var215 = var179;
                        var var50: Int;
                        var50 = var192;
                        var var51: Int;
                        var51 = var201;
                        var var52: Int;
                        var52 = var214;
                        var var217: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var var58: Bool;
                        var58 = (var179 >= 0 && var179 < var217.wid && var192 >= 0 && var192 < var217.hei) && (!(var217.hasColl(var179, var192) && var217.collisions[var179 + var192 * var217.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var179 >= 0 && var179 < probeMap.wid && var192 >= 0 && var192 < probeMap.hei && (probeMap.collisions[var179 + var192 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var179, var192 + 1)) || ({ var probeY: Int = var192 - 1; var179 >= 0 && var179 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var179 + probeY * probeMap.wid] & 512 != 0; }))); }));
                        var var61: Bool;
                        if (!var58) {
                            var var303: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var var305: Int;
                            var305 = cast(pickLimit, Int);
                            var var308: Int;
                            var308 = var179 + var192 * var303.wid;
                            if (var308 >= var303.fastSpots.length) {
                                var61 = false;
                            } else {
                                var var62: SpotFlags;
                                var62 = var303.fastSpots[var308];
                                if (var62 != null && (var305 > 31 ? var62.high : var62.low) & 1 << var305 != 0) { var61 = true; } else { var61 = false; }
                            }
                        } else {
                            var61 = true;
                        }
                        var var430: Bool;
                        if (var61) {
                            var var320: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var var64: Bool;
                            var64 = (var201 >= 0 && var201 < var320.wid && var214 >= 0 && var214 < var320.hei) && (!(var320.hasColl(var201, var214) && var320.collisions[var201 + var214 * var320.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var201 >= 0 && var201 < probeMap.wid && var214 >= 0 && var214 < probeMap.hei && (probeMap.collisions[var201 + var214 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var201, var214 + 1)) || ({ var probeY: Int = var214 - 1; var201 >= 0 && var201 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var201 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var var65: Bool;
                            if (!var64) {
                                var var411: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var var413: Int;
                                var413 = cast(pickLimit, Int);
                                var var416: Int;
                                var416 = var201 + var214 * var411.wid;
                                if (var416 >= var411.fastSpots.length) {
                                    var65 = false;
                                } else {
                                    var var421: SpotFlags;
                                    var421 = var411.fastSpots[var416];
                                    if (var421 != null && (var413 > 31 ? var421.high : var421.low) & 1 << var413 != 0) { var65 = true; } else { var65 = false; }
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
                            if (var439) {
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
                            var445 = Math.floor(cast((var443 < 0 ? -var443 : var443), Int));
                            var var449: Int;
                            var449 = Math.floor(var442 / 2.0);
                            var var69: Int;
                            var69 = var50;
                            var var70: Int;
                            var70 = (var50 < var52 ? 1 : -1);
                            var var450: Bool;
                            var450 = true;
                            if (var439) {
                                for (var451 in var215...var51 + 1) {
                                    var var453: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var var78: Bool;
                                    var78 = (var69 >= 0 && var69 < var453.wid && var451 >= 0 && var451 < var453.hei) && (!(var453.hasColl(var69, var451) && var453.collisions[var69 + var451 * var453.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var69 >= 0 && var69 < probeMap.wid && var451 >= 0 && var451 < probeMap.hei && (probeMap.collisions[var69 + var451 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var69, var451 + 1)) || ({ var probeY: Int = var451 - 1; var69 >= 0 && var69 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var69 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var var80: Bool;
                                    if (!var78) {
                                        var var540: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var var542: Int;
                                        var542 = cast(pickLimit, Int);
                                        var var545: Int;
                                        var545 = var69 + var451 * var540.wid;
                                        if (var545 >= var540.fastSpots.length) {
                                            var80 = false;
                                        } else {
                                            var var550: SpotFlags;
                                            var550 = var540.fastSpots[var545];
                                            if (var550 != null && (var542 > 31 ? var550.high : var550.low) & 1 << var542 != 0) { var80 = true; } else { var80 = false; }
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
                                for (var567 in var215...var51 + 1) {
                                    var var569: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var var660: Bool;
                                    var660 = (var567 >= 0 && var567 < var569.wid && var69 >= 0 && var69 < var569.hei) && (!(var569.hasColl(var567, var69) && var569.collisions[var567 + var69 * var569.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var567 >= 0 && var567 < probeMap.wid && var69 >= 0 && var69 < probeMap.hei && (probeMap.collisions[var567 + var69 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var567, var69 + 1)) || ({ var probeY: Int = var69 - 1; var567 >= 0 && var567 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var567 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var var670: Bool;
                                    if (!var660) {
                                        var var662: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var var664: Int;
                                        var664 = cast(pickLimit, Int);
                                        var var667: Int;
                                        var667 = var567 + var69 * var662.wid;
                                        if (var667 >= var662.fastSpots.length) {
                                            var670 = false;
                                        } else {
                                            var var673: SpotFlags;
                                            var673 = var662.fastSpots[var667];
                                            if (var673 != null && (var664 > 31 ? var673.high : var673.low) & 1 << var664 != 0) { var670 = true; } else { var670 = false; }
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
                        var var81: ((Int, Int) -> Bool) = (pickFlag0 ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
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
                            if (var700) {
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
                            var708 = Math.floor(cast((var704 < 0 ? -var704 : var704), Int));
                            var var712: Int;
                            var712 = Math.floor(var703 / 2.0);
                            var var713: Int;
                            var713 = var688;
                            var var714: Int;
                            var714 = (var688 < var690 ? 1 : -1);
                            var var715: Bool;
                            var715 = true;
                            if (var700) {
                                for (var719 in var687...var689 + 1) {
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
                                for (var729 in var687...var689 + 1) {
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
                var var744: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                        item5._itemData = dataItem2.byId.get(var27);
                    }
                    var744 = (cast item5._itemData);
                }
                var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item4, var744.props.power);
                followUpAtk.dmgType = DamageType.Electricity;
                followUpAtk.addTag(14);
                tool.atk.AttackUtils.hit(followUpAtk, e1);
            }
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var loadCache2: hxd.res.Resource = loader.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound);
            var var88: hxd.res.Sound = (cast loadCache2 : hxd.res.Sound);
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var var772: hl.NativeArray<hxd.res.Sound> = new hl.NativeArray<hxd.res.Sound>(2);
            var772[0] = var88;
            var772[1] = (cast (loader2.loadCache("sfx/weapon/weapon_electricwhip_release2.wav", hxd.res.Sound)) : hxd.res.Sound);
            var sounds: Array<hxd.res.Sound> = cast hl.types.ArrayObj.alloc(var772);
            var var93: pr.Game = pr.Game.ME;
            var curLevelLAudio: LevelAudio = var93.curLevel.lAudio;
            curLevelLAudio.playEventOn(sounds[(Std.random(2))], this.owner, 1.0, null, null);
            var fx2: Fx = this.owner._level.fx;
            fx2.lightningBoltWhip((e1.cx + e1.xr) * 24.0, (((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - 120.0, (e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0, (Math.random()) * 5.0, 8158428, 16770905, true);
            var fx3: Fx = this.owner._level.fx;
            fx3.lightningBoltWhip((e1.cx + e1.xr) * 24.0, (((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - 120.0, (e1.cx + e1.xr) * 24.0, (((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5), (Math.random()) * 5.0, 16777215, 16777215, true);
            var fx4: Fx = this.owner._level.fx;
            fx4.lightningBoltWhip((e1.cx + e1.xr) * 24.0, (((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - 120.0, (e1.cx + e1.xr) * 24.0, ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5 - 110.0, Math.random() * 5.0, 11184895, 11184729, true);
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
            cd2._setF(1094713344, 0.6 * this.cd.baseFps, false);
        }
        var owner2: Entity = this.owner;
        var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        owner2.setAffectS(61, (get3 == null ? 0.0 : get3.frames) / this.cd.baseFps);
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
        var var54: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var kind5: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var x: Int;
        th.removeIf(function(e: Entity): Bool {
        var var4: Float;
        var var75: Float;
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsCount: String;
        var var33: Bool;
        var var142: Bool;
        var var51: Bool;
        var var54: Bool;
        var var286: Int;
        var var57: Bool;
        var eCd: Bool;
        var var397: Int;
        var var402: Bool;
        var var444: Bool;
        var var71: Bool;
        var var73: Bool;
        var var526: Int;
        var var563: Bool;
        var var632: Bool;
        var var642: Bool;
        var var649: Int;
        var var709: Bool;
        var arg0Owner: Entity = this.owner;
        if (e == null) {
            var4 = 99999.0;
        } else {
            if (e == null) {
                var75 = 99999.0;
            } else {
                var var81: Float = arg0Owner.cx + arg0Owner.xr - (e.cx + e.xr);
                var var94: Float = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var75 = var81 * var81 + var94 * var94;
            }
            var4 = Math.sqrt(var75);
        }
        if (this.item == null) {
            var14 = null;
        } else {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = arg0Item.kind;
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
            var14 = (cast arg0Item._itemData);
        }
        if (!(cast(var14.props.range, Float) < var4)) {
            var arg0Owner2: Entity = this.owner;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = arg0Owner2;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var owner3: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                var33 = owner3.hasColl((e.cx), (e.cy));
            } else {
                var33 = false;
            }
            if (var33) {
                var142 = arg0Owner2.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || arg0Owner2.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var var151: Int = Std.int((arg0Owner2.cx + arg0Owner2.xr) * 24.0 / 24.0);
                var var164: Int = Std.int(((arg0Owner2.cy + arg0Owner2.yr) * 24.0 - arg0Owner2.hei * 0.5) / 24.0);
                var var173: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var186: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var187: Int = var151;
                    var var43: Int = var164;
                    var var44: Int = var173;
                    var var45: Int = var186;
                    var var189: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                    if (!(var151 >= 0 && var151 < var189.wid && var164 >= 0 && var164 < var189.hei) || var189.hasColl(var151, var164) && var189.collisions[var151 + var164 * var189.wid] & 4 == 0) {
                        if (rtFlag0) {
                            var var36: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                            if (var151 >= 0 && var151 < var36.wid && var164 >= 0 && var164 < var36.hei) {
                                if (var36.collisions[var151 + var164 * var36.wid] & 8 != 0) {
                                    if (var36.hasColl(var151, var164 + 1)) {
                                        var rtIndex = var164 - 1;
                                        var51 = var151 >= 0 && var151 < var36.wid && rtIndex >= 0 && rtIndex < var36.hei && var36.collisions[var151 + (rtIndex) * var36.wid] & 512 != 0;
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
                    if (!var51) {
                        var var275: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                        var var277: Int = cast(rtLimit0, Int);
                        var kind5: Int = var151 + var164 * var275.wid;
                        if (kind5 >= var275.fastSpots.length) {
                            var54 = false;
                        } else {
                            var var55: SpotFlags = var275.fastSpots[kind5];
                            if (var55 != null && (var277 > 31 ? var55.high : var55.low) & 1 << var277 != 0) { var54 = true; } else { var54 = false; }
                        }
                    } else {
                        var54 = true;
                    }
                    if (var54) {
                        var var292: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                        if (!(var173 >= 0 && var173 < var292.wid && var186 >= 0 && var186 < var292.hei) || var292.hasColl(var173, var186) && var292.collisions[var173 + var186 * var292.wid] & 4 == 0) {
                            if (rtFlag0) {
                                var var49: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                                if (var173 >= 0 && var173 < var49.wid && var186 >= 0 && var186 < var49.hei) {
                                    if (var49.collisions[var173 + var186 * var49.wid] & 8 != 0) {
                                        if (var49.hasColl(var173, var186 + 1)) {
                                            var rtIndex = var186 - 1;
                                            var57 = var173 >= 0 && var173 < var49.wid && rtIndex >= 0 && rtIndex < var49.hei && var49.collisions[var173 + (rtIndex) * var49.wid] & 512 != 0;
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
                        if (!var57) {
                            var var383: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                            var var385: Int = cast(rtLimit0, Int);
                            var var388: Int = var173 + var186 * var383.wid;
                            if (var388 >= var383.fastSpots.length) {
                                eCd = false;
                            } else {
                                var var393: SpotFlags = var383.fastSpots[var388];
                                if (var393 != null && (var385 > 31 ? var393.high : var393.low) & 1 << var385 != 0) { eCd = true; } else { eCd = false; }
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
                        var var405: Int = var186 - var164;
                        var var406: Int = var173 - var151;
                        var var408: Int = (var405 < 0 ? -var405 : var405);
                        var var410: Int = (var406 < 0 ? -var406 : var406);
                        var var411: Bool = var408 > var410;
                        if (var411) {
                            var187 = var164;
                            var43 = var151;
                            var44 = var186;
                            var45 = var173;
                        }
                        if (var44 < var187) {
                            var var412: Int = var187;
                            var187 = var44;
                            var44 = var412;
                            var var413: Int = var43;
                            var43 = var45;
                            var45 = var413;
                        }
                        var var414: Int = var44 - var187;
                        var var415: Int = var45 - var43;
                        var var417: Int = Math.floor(cast((var415 < 0 ? -var415 : var415), Int));
                        var var421: Int = Math.floor(var414 / 2.0);
                        var var62: Int = var43;
                        var var63: Int = (var43 < var45 ? 1 : -1);
                        var var422: Bool = true;
                        if (var411) {
                            for (var423 in var187...(var44 + 1)) {
                                var var425: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                if (!(var62 >= 0 && var62 < var425.wid && var423 >= 0 && var423 < var425.hei) || (var62 >= 0 && var62 < var425.wid && var423 >= 0 && var423 < var425.hei ? var425.collisions[var62 + var423 * var425.wid] & 1 != 0 : true) && var425.collisions[var62 + var423 * var425.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var458: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var62 >= 0 && var62 < var458.wid && var423 >= 0 && var423 < var458.hei) {
                                            if (var458.collisions[var62 + var423 * var458.wid] & 8 != 0) {
                                                if (var458.hasColl(var62, var423 + 1)) {
                                                    var rtIndex = var423 - 1;
                                                    var71 = var62 >= 0 && var62 < var458.wid && rtIndex >= 0 && rtIndex < var458.hei && var458.collisions[var62 + (rtIndex) * var458.wid] & 512 != 0;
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
                                if (!var71) {
                                    var var512: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var514: Int = cast(rtLimit0, Int);
                                    var var517: Int = var62 + var423 * var512.wid;
                                    if (var517 >= var512.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        var var522: SpotFlags = var512.fastSpots[var517];
                                        if (var522 != null && (var514 > 31 ? var522.high : var522.low) & 1 << var514 != 0) { var73 = true; } else { var73 = false; }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var422 = false;
                                    break;
                                }
                                var421 -= var417;
                                if (var421 < 0) {
                                    var62 += var63;
                                    var421 += var414;
                                }
                            }
                        } else {
                            for (var539 in var187...(var44 + 1)) {
                                var var541: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                if (!(var539 >= 0 && var539 < var541.wid && var62 >= 0 && var62 < var541.hei) || (var539 >= 0 && var539 < var541.wid && var62 >= 0 && var62 < var541.hei ? var541.collisions[var539 + var62 * var541.wid] & 1 != 0 : true) && var541.collisions[var539 + var62 * var541.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var577: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var539 >= 0 && var539 < var577.wid && var62 >= 0 && var62 < var577.hei) {
                                            if (var577.collisions[var539 + var62 * var577.wid] & 8 != 0) {
                                                if (var577.hasColl(var539, var62 + 1)) {
                                                    var rtIndex = var62 - 1;
                                                    var632 = var539 >= 0 && var539 < var577.wid && rtIndex >= 0 && rtIndex < var577.hei && var577.collisions[var539 + (rtIndex) * var577.wid] & 512 != 0;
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
                                if (!var632) {
                                    var var634: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var636: Int = cast(rtLimit0, Int);
                                    var var639: Int = var539 + var62 * var634.wid;
                                    if (var639 >= var634.fastSpots.length) {
                                        var642 = false;
                                    } else {
                                        var var645: SpotFlags = var634.fastSpots[var639];
                                        if (var645 != null && (var636 > 31 ? var645.high : var645.low) & 1 << var636 != 0) { var642 = true; } else { var642 = false; }
                                    }
                                } else {
                                    var642 = true;
                                }
                                if (!var642) {
                                    var422 = false;
                                    break;
                                }
                                var421 -= var417;
                                if (var421 < 0) {
                                    var62 += var63;
                                    var421 += var414;
                                }
                            }
                        }
                        var142 = var422;
                    }
                } else {
                    var var659: Int = var151;
                    var var660: Int = var164;
                    var var661: Int = var173;
                    var var662: Int = var186;
                    var var74: ((Int, Int) -> Bool) = (rtFlag0 ? arg0Owner2.isPositionEmptyWithoutOneWay : arg0Owner2.isPositionEmpty);
                    if (!(var74(var151, var164) && var74(var173, var186))) {
                        var142 = false;
                    } else {
                        var var666: Int = var186 - var164;
                        var var667: Int = var173 - var151;
                        var var669: Int = (var666 < 0 ? -var666 : var666);
                        var var671: Int = (var667 < 0 ? -var667 : var667);
                        var var672: Bool = var669 > var671;
                        if (var672) {
                            var659 = var164;
                            var660 = var151;
                            var661 = var186;
                            var662 = var173;
                        }
                        if (var661 < var659) {
                            var var673: Int = var659;
                            var659 = var661;
                            var661 = var673;
                            var var674: Int = var660;
                            var660 = var662;
                            var662 = var674;
                        }
                        var var675: Int = var661 - var659;
                        var var676: Int = var662 - var660;
                        var var680: Int = Math.floor(cast((var676 < 0 ? -var676 : var676), Int));
                        var var684: Int = Math.floor(var675 / 2.0);
                        var var685: Int = var660;
                        var var686: Int = (var660 < var662 ? 1 : -1);
                        var var687: Bool = true;
                        if (var672) {
                            for (var691 in var659...(var661 + 1)) {
                                if (!var74(var685, var691)) {
                                    var687 = false;
                                    break;
                                }
                                var684 -= var680;
                                if (var684 < 0) {
                                    var685 += var686;
                                    var684 += var675;
                                }
                            }
                        } else {
                            for (var701 in var659...(var661 + 1)) {
                                if (!var74(var701, var685)) {
                                    var687 = false;
                                    break;
                                }
                                var684 -= var680;
                                if (var684 < 0) {
                                    var685 += var686;
                                    var684 += var675;
                                }
                            }
                        }
                        var142 = var687;
                    }
                }
            }
            var709 = !var142;
        } else {
            var709 = true;
        }
        if (!var709) {
            var arg0Owner3: Entity = this.owner;
            var var724: Bool = (e.cy + e.yr) * 24.0 <= (arg0Owner3.cy + arg0Owner3.yr) * 24.0;
            return var724;
        }
        return true;
    });
        var i: Int = 0;
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var16: String;
        if (this.item == null) {
            var9 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item3.kind;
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
            var9 = (cast item3._itemData);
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
                var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var39 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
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
                    var39 = (cast item5._itemData);
                }
                var propsDps: Dynamic = var39.props.dps;
                var var152: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsDps == null) {
                    var152 = 0.0;
                } else {
                    var typeof2: Type.ValueType = Type.typeof(propsDps);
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
                                    var var268: String = (propsDps == null ? null : Std.string(propsDps));
                                    var16 = var268.substr(1, 999);
                                    var152 = cast(Std.parseInt("0x" + var16), Int);
                                }
                            } else {
                                var49 = propsDps;
                                if (var49.length == 1) {
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var var194: Float = var49[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                                        var var207: Float = (Type.typeof(var49[0]) == Type.ValueType.TInt ? Std.int((var194 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0))) : var194);
                                        var152 = var207;
                                    } else {
                                        var152 = var49[0];
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        var152 = (var49[0] + var49[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var var225: Float = var49[0];
                                            var rangeUpper: Float = var49[1];
                                            var152 = var225 + Math.random() * (rangeUpper - var225);
                                        } else {
                                            var var241: Float = var49[0];
                                            var152 = var241 + rangeRng.rand() * (var49[1] - var241);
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
                    var item6: tool.InventItem = this.item;
                    if (item6._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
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
                    var54 = (cast item6._itemData);
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item4, var152 * cast(var54.props.effectCD, Float));
                a.addTag(14);
                a.addTag(7);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var eCd2: tool.Cooldown = e.cd;
                    eCd = e.cd;
                    var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var59 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item7.kind;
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
                        var59 = (cast item7._itemData);
                    }
                    var var340: Float = Math.ffloor(cast(var59.props.effectCD, Float) * 0.5 * eCd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst = eCd2.fastCheck.get(1096810496);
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
                            var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1096810496, var340);
                            eCd2.fastCheck.set(1096810496, cdInst);
                            eCd2.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                var tries: Int = 30;
                while (tries > 0) {
                    x = this.owner.cx + Std.random(6) * (Std.random(2) * 2 - 1);
                    var ownerCy: Int = this.owner.cy;
                    var groundY: Int = this.owner._level.map.getGroundY(x, ownerCy);
                    if (groundY - ownerCy <= 6) {
                        var fx3: Fx = this.owner._level.fx;
                        var owner6: Entity = this.owner;
                        var var394: Float = (owner6.cx + owner6.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
                        var owner7: Entity = this.owner;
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
        var var120:Float;{var up=12;var down=10;    var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
            if(controller2.manualLock||controller2.parent.isLocked||controller2.parent.exclusiveId!=null&&controller2.parent.exclusiveId!=controller2.id||Sys.time()<controller2.parent.suspendTimer)var120=0.;else{
                var controller=controller2.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var120=-1.*var111;else{
                    var controller=controller2.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var120=1.*var111;else var120=0.;}}}
        var var246: Int;
        if (var120 < 0.0) {
            var246 = 1;
        } else {
            var controller3: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var253: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller3.getMovementSticks(true);
            var var269:Float;{var up=12;var down=10;        var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
                if(controller3.manualLock||controller3.parent.isLocked||controller3.parent.exclusiveId!=null&&controller3.parent.exclusiveId!=controller3.id||Sys.time()<controller3.parent.suspendTimer)var269=0.;else{
                    var controller=controller3.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var269=-1.*var253;else{
                        var controller=controller3.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var269=1.*var253;else var269=0.;}}}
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
            var var434:Float;{var up=12;var down=10;        var leftDeadZone4: Null<Float> = controller4.leftDeadZone;
                if(controller4.manualLock||controller4.parent.isLocked||controller4.parent.exclusiveId!=null&&controller4.parent.exclusiveId!=controller4.id||Sys.time()<controller4.parent.suspendTimer)var434=0.;else{
                    var controller=controller4.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var434=-1.*var417;else{
                        var controller=controller4.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var434=1.*var417;else var434=0.;}}}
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
            var var638:Float;{var up=12;var down=10;        var leftDeadZone5: Null<Float> = controller5.leftDeadZone;
                if(controller5.manualLock||controller5.parent.isLocked||controller5.parent.exclusiveId!=null&&controller5.parent.exclusiveId!=controller5.id||Sys.time()<controller5.parent.suspendTimer)var638=0.;else{
                    var controller=controller5.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var638=-1.*var621;else{
                        var controller=controller5.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var638=1.*var621;else var638=0.;}}}
            var777 = !(var638 < 0.0);
        } else {
            var777 = false;
        }
        var var941: Bool;
        if (!var777) {
            var controller6: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var785: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller6.getMovementSticks(true);
            var var802:Float;{var up=12;var down=10;        var leftDeadZone6: Null<Float> = controller6.leftDeadZone;
                if(controller6.manualLock||controller6.parent.isLocked||controller6.parent.exclusiveId!=null&&controller6.parent.exclusiveId!=controller6.id||Sys.time()<controller6.parent.suspendTimer)var802=0.;else{
                    var controller=controller6.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var802=-1.*var785;else{
                        var controller=controller6.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var802=1.*var785;else var802=0.;}}}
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
            var var967:Float;{var up=12;var down=10;        var leftDeadZone7: Null<Float> = controller7.leftDeadZone;
                if(controller7.manualLock||controller7.parent.isLocked||controller7.parent.exclusiveId!=null&&controller7.parent.exclusiveId!=controller7.id||Sys.time()<controller7.parent.suspendTimer)var967=0.;else{
                    var controller=controller7.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var967=-1.*var950;else{
                        var controller=controller7.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var967=1.*var950;else var967=0.;}}}
            var1106 = var967 < 0.0;
        } else {
            var1106 = false;
        }
        if (var1106) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1098907648, 1.5 * this.cd.baseFps, false);
        }
        var map2: LevelMap = this.owner._level.map;
        var spotK: Int = 0;    var var1145: Int = this.owner.cx + 1 + this.owner.cy * map2.wid;
        var var1148: Bool;
        if (var1145 >= map2.fastSpots.length) {
            var1148 = false;
        } else {
            var var73: SpotFlags = map2.fastSpots[var1145];
            if (var73 != null && (spotK > 31 ? var73.high : var73.low) & 1 << spotK != 0) { var1148 = true; } else { var1148 = false; }
        }
        var var1319: Bool;
        if (var1148) {
            var controller8: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1166: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller8.getMovementSticks(true);
            var var1183:Float;{var up=12;var down=10;        var leftDeadZone8: Null<Float> = controller8.leftDeadZone;
                if(controller8.manualLock||controller8.parent.isLocked||controller8.parent.exclusiveId!=null&&controller8.parent.exclusiveId!=controller8.id||Sys.time()<controller8.parent.suspendTimer)var1183=0.;else{
                    var controller=controller8.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var1183=-1.*var1166;else{
                        var controller=controller8.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var1183=1.*var1166;else var1183=0.;}}}
            var1319 = var1183 > 0.0;
        } else {
            var1319 = false;
        }
        if (var1319) {
            this.owner.setPosCase(this.owner.cx + 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var map3: LevelMap = this.owner._level.map;
        var spotK2: Int = 0;    var var1342: Int = this.owner.cx - 1 + this.owner.cy * map3.wid;
        var var1345: Bool;
        if (var1342 >= map3.fastSpots.length) {
            var1345 = false;
        } else {
            var var1348: SpotFlags = map3.fastSpots[var1342];
            if (var1348 != null && (spotK2 > 31 ? var1348.high : var1348.low) & 1 << spotK2 != 0) { var1345 = true; } else { var1345 = false; }
        }
        var var1517: Bool;
        if (var1345) {
            var controller9: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1364: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller9.getMovementSticks(true);
            var var1381:Float;{var up=12;var down=10;        var leftDeadZone9: Null<Float> = controller9.leftDeadZone;
                if(controller9.manualLock||controller9.parent.isLocked||controller9.parent.exclusiveId!=null&&controller9.parent.exclusiveId!=controller9.id||Sys.time()<controller9.parent.suspendTimer)var1381=0.;else{
                    var controller=controller9.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var1381=-1.*var1364;else{
                        var controller=controller9.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var1381=1.*var1364;else var1381=0.;}}}
            var1517 = var1381 > 0.0;
        } else {
            var1517 = false;
        }
        if (var1517) {
            this.owner.setPosCase(this.owner.cx - 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var map4: LevelMap = this.owner._level.map;
        var spotK3: Int = 0;    var var1539: Int = this.owner.cx + this.owner.cy * map4.wid;
        var var1542: Bool;
        if (var1539 >= map4.fastSpots.length) {
            var1542 = false;
        } else {
            var var1545: SpotFlags = map4.fastSpots[var1539];
            if (var1545 != null && (spotK3 > 31 ? var1545.high : var1545.low) & 1 << spotK3 != 0) { var1542 = true; } else { var1542 = false; }
        }
        var var1715: Bool;
        if (var1542) {
            var controller10: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1561: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller10.getMovementSticks(true);
            var var1578:Float;{var up=12;var down=10;        var leftDeadZone10: Null<Float> = controller10.leftDeadZone;
                if(controller10.manualLock||controller10.parent.isLocked||controller10.parent.exclusiveId!=null&&controller10.parent.exclusiveId!=controller10.id||Sys.time()<controller10.parent.suspendTimer)var1578=0.;else{
                    var controller=controller10.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var1578=-1.*var1561;else{
                        var controller=controller10.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var1578=1.*var1561;else var1578=0.;}}}
            var1715 = !(var1578 < 0.0);
        } else {
            var1715 = false;
        }
        if (var1715) {
            this.targetCy = this.owner.cy;
            var controller11: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var var1725: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller11.getMovementSticks(true);
            var var1742:Float;{var up=12;var down=10;        var leftDeadZone11: Null<Float> = controller11.leftDeadZone;
                if(controller11.manualLock||controller11.parent.isLocked||controller11.parent.exclusiveId!=null&&controller11.parent.exclusiveId!=controller11.id||Sys.time()<controller11.parent.suspendTimer)var1742=0.;else{
                    var controller=controller11.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))var1742=-1.*var1725;else{
                        var controller=controller11.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))var1742=1.*var1725;else var1742=0.;}}}
            if (var1742 > 0.0) {
                while (true) {
                    var owner2: Entity = this.owner;
                    var map5: LevelMap = owner2._level.map;
                    var spotK4: Int = 0;                var owner3: Entity = this.owner;
                    var ownerCx: Int = owner3.cx;
                    var var1890: Int = ownerCx + this.targetCy * map5.wid;
                    var var1893: Bool;
                    if (var1890 >= map5.fastSpots.length) {
                        var1893 = false;
                    } else {
                        var var1896: SpotFlags = map5.fastSpots[var1890];
                        if (var1896 != null && (spotK4 > 31 ? var1896.high : var1896.low) & 1 << spotK4 != 0) { var1893 = true; } else { var1893 = false; }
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
            this.targetCy = (((targetCy2 < var1927 ? var1927 : targetCy2)) : Int);
        }
        var var1939: Entity;
        var var24: String;
        if (!isJumping) {
            if (this.owner.affects[11].length > 0) {
                var1939 = this.owner;
                var1939.dy += this.owner.gravity * (this.owner.affects[11].length > 0 ? 2.4 : 1.5);
            } else {
                var owner4: Entity = this.owner;
                var var1966: Float = this.targetCy * 24 - (owner4.cy + owner4.yr) * 24.0;
                var var91: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var91 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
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
                    var91 = (cast item3._itemData);
                }
                var var1988: Float = var1966 / cast(var91.props.limit, Float);
                var heightDiff: Float = (var1988 < -1.0 ? -1.0 : (var1988 > 1.0 ? 1.0 : var1988));
                var var1990: Float = (heightDiff < 0.0 ? -heightDiff : heightDiff);
                var var99: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var99 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind3: tool.InventItemKind = item4.kind;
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
                    var99 = (cast item4._itemData);
                }
                if (cast(var99.props.size, Float) < var1990) {
                    var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var101 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = item5.kind;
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
                        var101 = (cast item5._itemData);
                    }
                    var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props2 = var101.props;
                }
                this.owner.dy = heightDiff;
                if (this.owner.dy <= 0.0) {
                    var cd4: tool.Cooldown = this.cd;
                    cd4._unsetK(1098907648);
                }
                if (this.targetCy > this.owner.cy && !this.cd.fastCheck.exists(1098907648)) {
                    var owner5: Entity = this.owner;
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
            var2080 = (((get5 == null ? 0.0 : get5.frames)) : Float) / dodgeSkill.cd.baseFps > 0.25;
        } else {
            var2080 = false;
        }
        if (var2080) {
            this.owner.dy = 0.0;
            var owner6: Entity = this.owner;
            var bdx2: Float = owner6.bdx;
            var ownerDir: Int = this.owner.dir;
            var var2088: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var2088 = null;
            } else {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind5: tool.InventItemKind = item6.kind;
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
                var2088 = (cast item6._itemData);
            }
            var var2115: Float = ownerDir * cast(var2088.props.speed2, Float);
            var var2122: Float = 0.5 * (1.0 - dodgeSkill.cd._getRatio(721420288));
            owner6.bdx = bdx2 + var2115 * (var2122 < 1.0 ? 1.0 : var2122);
        }
        var cd5: tool.Cooldown = this.cd;
        var cd6: tool.Cooldown = this.cd;
        var var2130: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var2130 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item7.kind;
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
            var2130 = (cast item7._itemData);
        }
        var var2157: Float = cast(var2130.props.effectCD, Float) * cd6.baseFps;
        var var2161: Bool;
        if (cd5.fastCheck.exists(966787072)) {
            var2161 = true;
        } else {
            cd5._setF(966787072, var2157, false);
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
                cd2._setF(423624704, var35, false);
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
                    cd3._setF(1101004800, var72, false);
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
                cd4._setF(423624704, var110, false);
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
