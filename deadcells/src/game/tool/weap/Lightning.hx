// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_8229;
import tool.Cooldown.Weapon;
import en.Active;
import UserStats;
class Lightning extends tool.Cooldown.Weapon {
    public var ticks: Int;
    public var curveDir: Int;
    public var active: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.curveDir = Std.random(2) * 2 - 1;
        this.disableSounds = true;
        for (s in this.skills) {
            s.dynOnChargeStart = () -> {
        this.ticks = 0;
        s.playChargeSfx(null, null);
        this.owner.weaponsManager.onWeaponExecute(this);
        return;
    };
            s.dynOnCharging = (this_) -> {
        if (this_ >= 1.0) {
            this.tick();
            var active2: Bool = this.active;
            if (!active2) {
                this.active = true;
                s.playReleaseSfx(1.0, this.isActive, true, 0.2, null);
            }
        }
        return;
    };
            s.dynOnInterrupt = (this_) -> {
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.chargeCancel((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5);
        this.dynOnInterrupt(s, this_);
        if (this.critFeedback) {
            this.stopCritFeedback();
        }
        this.active = false;
        return;
    };
        }
    }

    public function isActive(): Bool {
        if (this.active) {
            return !this.destroyed;
        }
        return false;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 24;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - 36.0;
    }

    public function tick(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var153: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        var var14: Bool;
        if (ownerCd.fastCheck.exists(1281359872)) {
            var14 = true;
        } else {
            ownerCd._setF(1281359872, var153, false);
            var14 = false;
        }
        if (var14) {
            return;
        }
        var ratio: Float = this.ticks / cast(super.get_curSkillInf().props.limit, Float);
        if (ratio >= cast(super.get_curSkillInf().props.threshold, Float) && !this.critFeedback) {
            super.setCritFeedback(null);
        }
        this.ticks++;
        var c:Null<Int> = ratio < cast(super.get_curSkillInf().props.threshold, Float) ? super.get_curSkillInf().glowColor : ((cast(super.get_curSkillInf().props.scale,Float) >= ratio ? 16762368 : (!(this.ticks >= cast(super.get_curSkillInf().props.limit, Float)) ? 16728064 : 16711680)):Int);
        var range: Int = Std.int(cast 11);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var30: String;
            switch (kind2) {
                case Weapon(enumParam931):
                    var30 = enumParam931;
                case Active(enumParam932):
                    var30 = enumParam932;
                case Talisman(enumParam933):
                    var30 = enumParam933;
                case BagItem(enumParam934):
                    var30 = enumParam934;
                case __D_Passive:
                    var30 = null;
                case Consumable(enumParam935):
                    var30 = enumParam935;
                case PreciousLoot(enumParam936):
                    var30 = enumParam936;
                case Meta(enumParam937):
                    var30 = enumParam937;
                case Perk(enumParam938):
                    var30 = enumParam938;
                case Skin(enumParam939):
                    var30 = enumParam939;
                case Head(enumParam940):
                    var30 = enumParam940;
                case Aspect(enumParam941):
                    var30 = enumParam941;
                case BossRushStatueUnlock(enumParam942):
                    var30 = enumParam942;
            }
            item3._itemData = dataItem.byId.get(var30);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var owner12: en.Hero = this.owner;
        var th: tool.TargetHelper = owner12._team.get_targetHelper().init(owner12);
        th.filterByArea(this.areas != null ? this.areas[super.get_cycle()] : null);
        th.filterBySight(null, 30);
        th.filterUntargetables();
        th.breakables(-10.0);
        var var229: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        th.closestTo(th.owner, var229.widPx / 24.0, 1.0);
        var e: Entity = th.getBest();
        if (e != null) {
            this.owner._level.fx.lightningBolt(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, (8.0 + Math.random() * 7.0) * this.curveDir, cast(c, Int), cast(c, Int), null, null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.addTag(14);
            a.dmgType = DamageType.Electricity;
            a.setTag(2, ratio >= cast(super.get_curSkillInf().props.threshold, Float));
            a.setTag(1, !(this.ticks >= cast(super.get_curSkillInf().props.limit, Float)));
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
                e.setAffectS(91, cast 3, dotDmg, null);
                if (!e.cd.fastCheck.exists(1283457024)) {
                    var d1: Float = 0.1 + Math.random() * 0.19999999999999998;
                    e.setAffectS(16, d1);
                    var eCd: tool.Cooldown = e.cd;
                    eCd._setF(1283457024, (d1 + 0.2) * e.cd.baseFps, false);
                }
            }
            this.curveDir *= -1;
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            FlashLight.create(e._level, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(c, Int), 144.0, 0.8, null, null);
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
        } else {
            var d: Int = 0;
            while (true) {
                var var70: Bool;
                if (d < range) {
                    var map2: LevelMap = this.owner._level.map;
                    var var379: Int = this.owner.cx + this.owner.dir * d;
                    var var383: Int = Std.int(this.get_shootY() / 24.0);
                    if (map2.hasColl(var379, var383)) {
                        var map3: LevelMap = this.owner._level.map;
                    var spotK = 30;
                        var var408: Int = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * map3.wid;
                        if (var408 >= map3.fastSpots.length) {
                            var70 = false;
                        } else {
                            var var71: SpotFlags = map3.fastSpots[var408];
                            if (var71 != null && (spotK > 31 ? var71.high : var71.low) & 1 << spotK != 0) { var70 = true; } else { var70 = false; }
                        }
                    } else {
                        var70 = true;
                    }
                } else {
                    var70 = false;
                }
                if (!var70) {
                    break;
                }
                d++;
            }
            var var434: Float = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            var var444 = this.get_shootY() + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), var434, var444, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.owner._level.fx.lightningBolt(this.get_shootX(), this.get_shootY(), var434, var444, (8.0 + Math.random() * 7.0) * this.curveDir, cast(c, Int), cast(c, Int), null, null, null);
            FlashLight.create(this.owner._level, var434, var444, cast(c, Int), 144.0, 0.8, null, null);
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), var434, var444);
        }
        var var482: Null<Float> = 0.1 + ratio * 0.08;
        var var484: Null<Float> = 0.1;
        if (var484 == null) {
            var484 = 0.1;
        }
        if (var482 == null) {
            var482 = 0.35;
        }
        this.owner._level.fx.customMask(cast(c,Int), cast(var482,Float), 0.04, cast(var484,Float), cast(var484,Float) * 1.5, null);
        if (this.ticks >= cast(super.get_curSkillInf().props.limit, Float)) {
            var propsPower2: Dynamic = inf.props.power2;
            var trR0_var2: libs.Rand = null;
            var trR0_var3: Bool = false;
            var var509: Float;
            if (propsPower2 == null) {
                var509 = 0.0;
            } else {
                var trR0_typeof2: Type.ValueType = Type.typeof(propsPower2);
                switch (trR0_typeof2) {
                    case TInt, TFloat:
                        var509 = cast(propsPower2, Float);
                    case TBool:
                        var509 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var trR0_var15: Array<Float> = propsPower2;
                        if (trR0_var15.length == 1) {
                            if (trR0_var3 || Cdb.NO_RANDOM) {
                                var509 = trR0_var15[0];
                            } else {
                                var trR0_var41: Float = trR0_var15[0];
                                var trR0_var19: Float;
                                if (trR0_var2 == null) {
                                    trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                    trR0_var2.seed = trR0_var51;
                                    trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var trR0_var63: Float = trR0_var41 * trR0_var19;
                                var509 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                            }
                        } else {
                            if (trR0_var3) {
                                var509 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                            } else {
                                if (trR0_var2 == null) {
                                    var trR0_var94: Float = trR0_var15[0];
                                    var trR0_var100: Float = trR0_var15[1];
                                    var509 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                } else {
                                    var trR0_var110: Float = trR0_var15[0];
                                    var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                    trR0_var2.seed = trR0_var118;
                                    var509 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                }
                            }
                        }
                    case TClass(String):
                        var509 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                    default:
                        var509 = 0.0;
                }
            }
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, var509 * (1.0 + this.item.getDamageBonus()), this.owner._level.map.mobDmgTier + 1);
            ad.dmgType = DamageType.ElectricityOverflow;
            ad.addTag(8);
            ad.addTag(7);
            tool.atk.AttackUtils.hit(ad, this.owner);
            if (this.owner != null) {
                var owner13: en.Hero = this.owner;
                var var710: Bool = owner13._level != null && (owner13._level == null ? null : owner13._level.map) != null && ((owner13._level == null ? null : owner13._level.map).hasColl(owner13.cx, owner13.cy + 1) && owner13.yr >= (owner13._level == null ? null : owner13._level.map).getGroundYr(owner13.cx, owner13.cy, owner13.xr, owner13.yr) && owner13.dy == 0.0 || !owner13.ignoreSlopes && Math.abs(owner13.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner13._level == null ? null : owner13._level.map); var slopeX: Int = owner13.cx; var slopeY: Int = owner13.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var710) {
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt0 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt0, 0.0);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt1 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt1, 0.1);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt2 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt2, 0.2);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt3 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt3, 0.30000000000000004);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt4 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt4, 0.4);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt5 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt5, 0.5);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt6 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt6, 0.6000000000000001);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt7 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt7, 0.7000000000000001);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt8 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt8, 0.8);
                    var rpFx = this.owner._level.fx.electricGround;
                    var rpOwnerX = this.owner;
                    var rpX = (rpOwnerX.cx + rpOwnerX.xr) * 24.0;
                    var rpOwnerY = this.owner;
                    var rpY = (rpOwnerY.cy + rpOwnerY.yr) * 24.0;
                    var rpColor = cast(c, Int);
                    var rpBolt9 = function():Void {rpFx(rpX, rpY, rpColor);};
                    this.owner.delayer.addS(null, rpBolt9, 0.9);
                }
                this.owner.bump(-this.owner.dir * (0.02 + Math.random() * 0.02), 0.0, null);
            }
            if (ad.lastHitTarget != null && Std.is(ad.lastHitTarget, en.Hero) && ad.lastHitTarget.life <= 0) {
                var userUserStats: UserStats = pr.Game.ME.user.userStats;
                userUserStats.deathBySuicide++;
            }
        }
    }

    public function checkForQuadTreeElementsOnWay(startX: Float, startY: Float, endX: Float, endY: Float): Void {
        var var17: Bool;
        var var66: Bool;
        var a: tool.atk.AttackData;
        if (this.owner._level != null) {
            var var11: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var17 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var17 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var11 != null) {
                        var17 = infosFlagsProps.gameplayFlags & 1 << cast(var11, Int) != 0;
                    } else {
                        if (null != null) {
                            var17 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var17 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var66 = !var17;
        } else {
            var66 = true;
        }
        if (var66) {
            return;
        }
        var startCaseX: Int = Std.int(startX * 0.041666666666666664);
        var startCaseY: Int = Std.int(startY * 0.041666666666666664);
        var endCaseX: Int = Std.int(endX * 0.041666666666666664);
        var endCaseY: Int = Std.int(endY * 0.041666666666666664);
        var casesOnWay: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(startCaseX, startCaseY, endCaseX, endCaseY, null);
        for (checkCase in casesOnWay) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == checkCase.x && entity.cy == checkCase.y) {
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    tool.atk.AttackUtils.hit(a, entity);
                    break;
                }
            }
        }
    }

    public static function __anon_36218(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36219(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36220(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36221(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36222(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36223(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36224(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36225(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36226(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36227(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }
}
