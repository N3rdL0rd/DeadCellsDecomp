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
            var active: Bool = this.active;
            if (!active) {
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
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0 + this.owner.dir * 24;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - 36.0;
    }

    public function tick(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var value: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        var flag: Bool;
        if (ownerCd.fastCheck.exists(1281359872)) {
            flag = true;
        } else {
            ownerCd._setF(1281359872, value, false);
            flag = false;
        }
        if (flag) {
            return;
        }
        var ratio: Float = this.ticks / cast(super.get_curSkillInf().props.limit, Float);
        if (ratio >= cast(super.get_curSkillInf().props.threshold, Float) && !this.critFeedback) {
            super.setCritFeedback(null);
        }
        this.ticks++;
        var c:Null<Int> = ratio < cast(super.get_curSkillInf().props.threshold, Float) ? super.get_curSkillInf().glowColor : ((cast(super.get_curSkillInf().props.scale,Float) >= ratio ? 16762368 : (!(this.ticks >= cast(super.get_curSkillInf().props.limit, Float)) ? 16728064 : 16711680)):Int);
        var range: Int = Std.int(cast 11);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam931):
                    enumParam = enumParam931;
                case Active(enumParam932):
                    enumParam = enumParam932;
                case Talisman(enumParam933):
                    enumParam = enumParam933;
                case BagItem(enumParam934):
                    enumParam = enumParam934;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam935):
                    enumParam = enumParam935;
                case PreciousLoot(enumParam936):
                    enumParam = enumParam936;
                case Meta(enumParam937):
                    enumParam = enumParam937;
                case Perk(enumParam938):
                    enumParam = enumParam938;
                case Skin(enumParam939):
                    enumParam = enumParam939;
                case Head(enumParam940):
                    enumParam = enumParam940;
                case Aspect(enumParam941):
                    enumParam = enumParam941;
                case BossRushStatueUnlock(enumParam942):
                    enumParam = enumParam942;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var owner12: en.Hero = this.owner;
        var th: tool.TargetHelper = owner12._team.get_targetHelper().init(owner12);
        th.filterByArea(this.areas != null ? this.areas[super.get_cycle()] : null);
        th.filterBySight(null, 30);
        th.filterUntargetables();
        th.breakables(-10.0);
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        th.closestTo(th.owner, area.widPx / 24.0, 1.0);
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
                var flag2: Bool;
                if (d < range) {
                    var map2: LevelMap = this.owner._level.map;
                    var n: Int = this.owner.cx + this.owner.dir * d;
                    var n2: Int = Std.int(this.get_shootY() / 24.0);
                    if (map2.hasColl(n, n2)) {
                        var map3: LevelMap = this.owner._level.map;
                    var spotK = 30;
                        var n3: Int = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * map3.wid;
                        if (n3 >= map3.fastSpots.length) {
                            flag2 = false;
                        } else {
                            var fastSpot: SpotFlags = map3.fastSpots[n3];
                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                        }
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (!flag2) {
                    break;
                }
                d++;
            }
            var value2: Float = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            var value3 = this.get_shootY() + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), value2, value3, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.owner._level.fx.lightningBolt(this.get_shootX(), this.get_shootY(), value2, value3, (8.0 + Math.random() * 7.0) * this.curveDir, cast(c, Int), cast(c, Int), null, null, null);
            FlashLight.create(this.owner._level, value2, value3, cast(c, Int), 144.0, 0.8, null, null);
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), value2, value3);
        }
        var value4: Null<Float> = 0.1 + ratio * 0.08;
        var value5: Null<Float> = 0.1;
        if (value5 == null) {
            value5 = 0.1;
        }
        if (value4 == null) {
            value4 = 0.35;
        }
        this.owner._level.fx.customMask(cast(c,Int), cast(value4,Float), 0.04, cast(value5,Float), cast(value5,Float) * 1.5, null);
        if (this.ticks >= cast(super.get_curSkillInf().props.limit, Float)) {
            var propsPower: Dynamic = inf.props.power2;
            var trR0_var2: libs.Rand = null;
            var trR0_var3: Bool = false;
            var propsPower3: Float;
            if (propsPower == null) {
                propsPower3 = 0.0;
            } else {
                var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
                switch (trR0_typeof2) {
                    case TInt, TFloat:
                        propsPower3 = cast(propsPower, Float);
                    case TBool:
                        propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var trR0_var15: Array<Float> = propsPower;
                        if (trR0_var15.length == 1) {
                            if (trR0_var3 || Cdb.NO_RANDOM) {
                                propsPower3 = trR0_var15[0];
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
                                propsPower3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                            }
                        } else {
                            if (trR0_var3) {
                                propsPower3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                            } else {
                                if (trR0_var2 == null) {
                                    var trR0_var94: Float = trR0_var15[0];
                                    var trR0_var100: Float = trR0_var15[1];
                                    propsPower3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                } else {
                                    var trR0_var110: Float = trR0_var15[0];
                                    var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                    trR0_var2.seed = trR0_var118;
                                    propsPower3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                }
                            }
                        }
                    case TClass(String):
                        propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                    default:
                        propsPower3 = 0.0;
                }
            }
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, propsPower3 * (1.0 + this.item.getDamageBonus()), this.owner._level.map.mobDmgTier + 1);
            ad.dmgType = DamageType.ElectricityOverflow;
            ad.addTag(8);
            ad.addTag(7);
            tool.atk.AttackUtils.hit(ad, this.owner);
            if (this.owner != null) {
                var owner13: en.Hero = this.owner;
                var flag3: Bool = owner13._level != null && (owner13._level == null ? null : owner13._level.map) != null && ((owner13._level == null ? null : owner13._level.map).hasColl(owner13.cx, owner13.cy + 1) && owner13.yr >= (owner13._level == null ? null : owner13._level.map).getGroundYr(owner13.cx, owner13.cy, owner13.xr, owner13.yr) && owner13.dy == 0.0 || !owner13.ignoreSlopes && Math.abs(owner13.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner13._level == null ? null : owner13._level.map); var slopeX: Int = owner13.cx; var slopeY: Int = owner13.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag3) {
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
        var flag: Bool;
        var flag2: Bool;
        var a: tool.atk.AttackData;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            flag2 = !flag;
        } else {
            flag2 = true;
        }
        if (flag2) {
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
}
