// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class KunaiMaster extends en.Mob {
    public static var __eclids: Array<Int> = [46303, 32068, 38538];

    public var swapSkill: OldSkill;
    public var fleeRange: Int;
    public var fleeSkill: OldSkill;
    public var count: Int;
    @:s public var flewOnce: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "KunaiMaster", dmgTier, lifeTier);
        this.hei = 66.0;
        this.radius = 24.0;
        this.count = 0;
        this.flewOnce = false;
        super.setAffectS(48, 99999.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.KunaiMaster {
        var e: en.mob.KunaiMaster = new en.mob.KunaiMaster(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 40.8;
    }

    public override function onBreach(attackData: tool.atk.AttackData): Void {
        super.onBreach(attackData);
        this.cancelChain();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/kunai.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.kunai0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.25);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.has("crouching"));
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        anim.registerStateAnim("walk", 1, this.infos.props.walkAnimSpeed, this.isWalking);
        anim = this.spr.get_anim();
        anim.registerStateAnim("idle", 0, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atk", "*", "atkIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atkUp", "*", "atkUpIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("atkDown", "*", "atkDownIdle", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("*", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransitions(["land"], ["idle"], "rise");
        this.spr.get_anim().registerTransitions(["stun"], ["idle", "walk"], "rise", 1.75);
        this.sprScaleX = this.sprScaleY = 0.66;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("first");
        var lastShootAng: Array<Float> = (untyped [0.0]);
        var ang: Array<Float> = (untyped [0.0]);
        var aiming: Array<Bool> = (untyped [true]);
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.canUse = function(): Bool {
        var arg0ATarget: Entity;
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var pf: Platform;
        var arg0Cx: Int;
        var arg0ATarget2: Entity;
        var dir: Int;
        if (!this.flewOnce || this.cd.has("alliesShootLock")) {
            return false;
        }
        var flag: Bool;
        {
            if (this.getOldSkill("flee").isReady()) {
                arg0ATarget = this.aTarget;
                if (arg0ATarget == null) {
                    dist = 99999.0;
                } else {
                    if (arg0ATarget == null) {
                        distSq = 99999.0;
                    } else {
                        dx = this.cx + this.xr - (arg0ATarget.cx + arg0ATarget.xr);
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0ATarget.cy + arg0ATarget.yr - 0.020833333333333332 * arg0ATarget.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist >= 4.0;
            } else {
                flag = true;
            }
        }
        if (!flag) {
            if (this.get_pf() != null) {
                pf = this.get_pf();
                arg0Cx = this.cx;
                arg0ATarget2 = this.aTarget;
                if (arg0ATarget2 == null) {
                    dir = this.dir;
                } else {
                    dir = ((this.cx + this.xr) * 24.0 > (arg0ATarget2.cx + arg0ATarget2.xr) * 24.0 ? -1 : 1);
                }
            } else {
                return false;
            }
            return (-dir == -1 ? arg0Cx - pf.left : pf.left + pf.wid - 1 - arg0Cx) <= 3;
        }
        return true;
    };
        a.addSurroundingCircle((cast Const.value0("ShootRange")) * 0.8);
        a.dynOnChargeStart = () -> {
        aiming[0] = true;
        this.count = cast((inf.props.count : Null<Int>), Int);
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        this._level.fx.chargeStarFree(this.get_shootX() - this.dir * 24, this.get_shootY(), inf.charge, 16580608);
        for (e in this._level.getEntities(en.mob.KunaiMaster)) {
            if (e.life > 0 && !e.destroyed && e != this) {
                e.cd.setF("alliesShootLock", cast(inf.props.lock, Float) * e.cd.baseFps, false);
            }
        }
        a.playChargeSfx(null, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        aiming[0] = false;
        this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null).setSpeed(cast(inf.execAnimSpd, Float));
        a.playReleaseSfx(null, null);
        return;
    };
        a.dynOnCharging = function(r: Float): Void {
            this._level.fx.chargeCircleToDot(this.get_shootX() - this.dir * 24, this.get_shootY(), 24.0, r, 16632320, 16580608);
            if (aiming[0]) {
                var rtAim: Float = (this.getClampedShootAng(this.aTarget, (this.dir == 1 ? 0.0 : 3.14), cast(inf.props.ang, Float)) : Float);
                ang[0] = rtAim;
            }
        };
        a.dynOnExecute = function(r: Float): Void {
            lastShootAng[0] = ang[0];
            this.shoot(inf, ang[0]);
            var this2: en.mob.KunaiMaster = this;
            var count: Int = this2.count - 1;
            this2.count = count;
            if (count > 0) {
                var oldSkill: OldSkill = this.getOldSkill("chain");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "chain";
                }
                this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            }
        };
        a.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        var inf4: Data.Mob_skill = super.getOldSkillInfos("chain");
        var a2: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        a2.dynOnChargeStart = () -> {
        if (this.count <= 0) {
            a2.interrupt();
        }
        aiming[0] = true;
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null).setSpeed(cast(inf4.chargeAnimSpd, Float));
        this._level.fx.chargeStar(this, inf4.charge, 16580608, null);
        a2.playChargeSfx(null, null);
        return;
    };
        a2.dynOnAttackAnim = () -> {
        aiming[0] = false;
        this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null).setSpeed(cast(inf4.execAnimSpd, Float));
        a2.playReleaseSfx(null, null);
        return;
    };
        a2.dynOnCharging = function(r: Float): Void {
            this._level.fx.chargeCircleToDot(this.get_shootX(), this.get_shootY(), 24.0, r, 16632320, 16580608);
            if (aiming[0]) {
                var rtAim: Float = (this.getClampedShootAng(this.aTarget, lastShootAng[0], cast(inf4.props.ang, Float)) : Float);
                ang[0] = rtAim;
            }
        };
        a2.dynOnExecute = function(r: Float): Void {
            lastShootAng[0] = ang[0];
            this.shoot(inf4, ang[0]);
            var this2: en.mob.KunaiMaster = this;
            var count: Int = this2.count - 1;
            this2.count = count;
            if (count > 0) {
                var oldSkill: OldSkill = this.getOldSkill("chain");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "chain";
                }
                this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            }
        };
        a2.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("swap");
        this.swapSkill = new OldSkill(inf2.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swapSkill.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swapSkill.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swapSkill.data, Int) * 0.4, 0.0, null);
        this.swapSkill.playReleaseSfx(null, null);
        this.flewOnce = true;
    });
        this.swapSkill.useSoundsFromMob(inf2);
        this.swapSkill.setTimers(inf2.charge, inf2.coolDown, null);
        this.swapSkill.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("flee");
        this.fleeSkill = super.createOldSkill(inf3.id, null);
        this.fleeSkill.setTimers(inf3.charge, inf3.coolDown, null);
        this.fleeSkill.useSoundsFromMob(inf3);
        this.fleeRange = cast(inf3.props.range, Int);
        this.fleeSkill.dynOnExecute = (inf) -> {
        this.cd.setF("fleeing", cast(inf3.props.duration, Float) * this.cd.baseFps, false);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget: Entity = this.aTarget;
        mvWalk.hJump(-(aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) * cast(inf3.props.distance, Float), 0.5, cast(inf3.props.speed, Float), false);
        this.cd.setF("smokeLand", 2.0 * this.cd.baseFps, false);
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        this.fleeSkill.playReleaseSfx(null, null);
        this.flewOnce = true;
        return;
    };
    }

    public function cancelChain(): Void {
        super.resetQueuedOldSkill();
        this.count = 0;
    }

    public function getAnimIdFromShootAng(a: Float): String {
        var d: Float = 0.1;
        while (a < -3.141592653589793) {
            a += 6.283185307179586;
        }
        while (a > 3.141592653589793) {
            a -= 6.283185307179586;
        }
        if (-d >= a && a >= -3.14 + d) {
            return "atkUp";
        }
        return (a >= d && 3.14 - d >= a ? "atkDown" : "atk");
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var noColl: Bool;
        if ((cast Const.value0("DetectRange")) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap = this.getLevelMap();
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        if (noColl) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            return this.sightCheck(e, flag2);
        }
        return false;
    }

    public function getClampedShootAng(e: Entity, baseAng: Float, maxAngDelta: Float): Float {
        var dir: Int = this.dir;
        var dir3: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var flag: Bool;
        if (dir == dir3) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= 3.0;
        } else {
            flag = true;
        }
        if (flag) {
            return (this.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        }
        var ang: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - super.get_shootX()));
        var a: Float = ang + Math.random() * 0.06 * (Std.random(2) * 2 - 1);
        var value6: Float = a;
        while (value6 < -3.141592653589793) {
            value6 += 6.283185307179586;
        }
        while (value6 > 3.141592653589793) {
            value6 -= 6.283185307179586;
        }
        var baseAng2: Float = baseAng;
        while (baseAng2 < -3.141592653589793) {
            baseAng2 += 6.283185307179586;
        }
        while (baseAng2 > 3.141592653589793) {
            baseAng2 -= 6.283185307179586;
        }
        var da: Float = value6 - baseAng2;
        while (da < -3.141592653589793) {
            da += 6.283185307179586;
        }
        while (da > 3.141592653589793) {
            da -= 6.283185307179586;
        }
        if (da < -maxAngDelta) {
            a = baseAng - maxAngDelta;
        } else {
            if (maxAngDelta < da) {
                a = baseAng + maxAngDelta;
            }
        }
        return a;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var f: Float = super.getDiminishingFactor(60, 3, 10, null);
            super.setAffectS(8, 0.45 * f);
            this.cancelChain();
        }
        super.setAffectS(49, 3.5);
    }

    public function shoot(inf: Data.Mob_skill, ang: Float): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var b: en.Bullet = en.Bullet.shoot(this, atk, ang, inf.props.speed, "smallArrow");
        var p: HParticle = this._level.fx.playAnimOld("shot", super.get_shootX() + Math.cos(ang) * 30.0, this.get_shootY() + Math.sin(ang) * 30.0, this.dir, null, null, null);
        p.scaleX = 1.0;
        p.rotation = ang;
        b.maxDist = (cast Const.value0("ShootRange")) * 24.0;
        b.tail = en.BulletTail.Line(310637, 1.0, null);
        var bSpr: HSprite = b.spr;
        bSpr.set(null, "kunai");
        b.sprScaleX = b.sprScaleY = 2.0;
        atk.onHit = function(from: Entity, e: Entity): Void {
            if (atk.isSuccess()) {
                var f: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                e.setAffectS(90, cast(inf.props.duration, Float), Const.scaleMobValueToTier(inf.props.dps, Std.int(f)), null);
            }
        };
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && this.getLevelMap() != null) {
            var groundMap: LevelMap = this.getLevelMap();
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = this.getLevelMap();
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag || super.get_pf() == null) {
            return;
        }
        var queuedSkill: tool.skill.OldMobSkill = null;
        if ((this.queuedOldSkill == null ? false : (queuedSkill == null ? true : this.queuedOldSkill.a == queuedSkill)) || super.hasSkillCharging()) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.aTarget.get_pf() == super.get_pf()) {
                var aTarget4: Entity = this.aTarget;
                var distToTarget: Float;
                if (aTarget4 == null) {
                    distToTarget = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget4 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    distToTarget = Math.sqrt(distSq);
                }
                var aTarget2: Entity = this.aTarget;
                var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (-dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                var hasSpaceToJumpBack: Bool = absDiff > 3.0;
                if (distToTarget <= 3.0 && this.swapSkill.isReady() && super.get_pf().wid >= 4 && !hasSpaceToJumpBack && !super.moveBlocked()) {
                    var aTarget3: Entity = this.aTarget;
                    var swapSkill: OldSkill;
                    swapSkill = this.swapSkill;
                    swapSkill.prepare(((aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) : Int));
                } else {
                    if (hasSpaceToJumpBack && (this.fleeRange >= distToTarget || !this.flewOnce)) {
                        if (!super.moveBlocked() && super.lookAtDelayed(this.aTarget) && this.fleeSkill.isReady()) {
                            this.move.stop();
                            this.fleeSkill.prepare(null);
                        }
                    } else {
                        if (distToTarget <= 8.0) {
                            super.lookAtDelayed(this.aTarget);
                            this.move.stop();
                        } else {
                            this.move.goto(this.aTarget.cx, this.aTarget.cy);
                        }
                    }
                }
            } else {
                var aTarget5: Entity = this.aTarget;
                var dir2: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left2: Int;
                    if (dir2 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf2: Platform = super.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left2;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (absDiff <= 2.0 && super.getOldSkill("flee").isReady()) {
                    super.getOldSkill("flee").prepare(null);
                } else {
                    var dx: Float = this.cx - this.aTarget.cx;
                    if ((dx < 0.0 ? -dx : dx) <= 4.0) {
                        super.lookAtDelayed(this.aTarget);
                        this.move.stop();
                    } else {
                        var aTarget6: Entity = this.aTarget;
                        var dir3: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float = this.cx + this.xr;
                            var left3: Int;
                            if (dir3 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf3: Platform = super.get_pf();
                                left3 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var diff: Float = cellX - left3;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (absDiff > 5.0) {
                            var move: tool.AutoMove;
                            move = this.move;
                            var pf4: Platform = super.get_pf();
                            var aTarget7: Entity = this.aTarget;
                            move.goto(((aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)) == -1 ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                        } else {
                            this.move.stop();
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("fleeing") && !this.cd.hasSetF("fleeFx", 0.03 * this.cd.baseFps, false) && !super.invisibilitySuspended()) {
            tool.OnionSkin.fromEntity(this, null, 1472999, 0.6);
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.Hero)) {
            super.setAffectS(49, 3.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.KunaiMaster.__eclids;
    }
}
