// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.misc.Bresenham;

class Harpy extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Harpy {
        var e: en.mob.Harpy = new en.mob.Harpy(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35335, 32068, 38538];

    @:s public var attach: tool.FPoint;
    @:s public var wander: tool.FPoint;
    public var flee: OldSkill;
    public var side: Int;
    @:s public var remainingDist: Float = 0.0;
    @:s public var chargeAng: Float;
    @:s public var chargeSpeed: Float;
    @:s public var charging: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Harpy", dmgTier, lifeTier);
        this.radius = 24.0;
        this.hei = 84.0;
        this.resetPhysicData();
        this.wander = new tool.FPoint(0.0, 0.0);
        this.side = 0;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return Std.is(e, en.mob.Harpy);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Harpy.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Harpy0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var loader: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (!flag) {
            return this.isUnconscious();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var loader: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var cx: LevelMap;
        var cx2: Int;
        var cy2: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var cx = (this._level == null ? null : this._level.map); var cx2 = this.cx; var cy2 = this.cy; cx2 >= 0 && cx2 < cx.wid && cy2 >= 0 && cy2 < cx.hei && cx.collisions[cx2 + cy2 * cx.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.get_mvFly() != null && this.get_mvFly().speed > 0.1);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("idle", "stun", "idleToStun", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "idleToWalk", null, null, null);
        this.spr.get_anim().registerTransition("walk", "idle", "walkToIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "*", "stunToWalk", null, null, null);
        this.spr.get_anim().registerTransition("hit", "fall", "hitToFall", null, null, null);
        this.spr.get_anim().registerTransition("atkMelee", "walk", "meleeToWalk", null, null, null);
    }

    public function resetPhysicData(): Void {
        super.disableAllPhysics(true);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.baseWeight = cast(this._infos.weight, Float);
        this.frict = 0.92;
        this.circularRepel = 0.02;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        this.chargeSpeed = cast(inf.props.speed, Float);
        atk.addFrontRect(inf.radius, 1.0, cast 1, null, null);
        atk.canUseOn = function(e: Entity): Bool {
            var levelMap: LevelMap;
            if (!this.charging && !this.cd.has("wokeUp")) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                return !levelMap.hasColl(this.cx, this.cy);
            }
            return false;
        };
        atk.dynOnChargeStart = () -> {
            if (this.get_mvFly() != null && this.get_mvFly().speed > 0.1) {
                this.spr.get_anim().play("walkToLoad", null, null);
            } else {
                this.spr.get_anim().play("idletoDash", null, null);
            }
            this.cancelVelocities();
            this.move.stop();
            atk.playChargeSfx(null, null);
        };
        atk.dynOnCharging = (r) -> {
            this._level.fx.chargeCaster(this, r, 16711680);
            if (this.shouldDecideAttackAngle(atk)) {
                this.decideChargeAng();
            } else {
                var framesToSec: Float = atk.chargeF > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0;
                if (framesToSec > 0.35) {
                    var aTarget: Entity = this.aTarget;
                    var dir: Int = aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1);
                    var dir2: Int = (dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir2) {
                        this.onDirChange(dir2);
                    }
                    @:bypassAccessor this.dir = dir2;
                }
            }
        };
        atk.dynOnChargeComplete = () -> {
            this.spr.get_anim().play("atkDash", null, null).loop(null);
            this.charging = true;
            this.remainingDist = 24.0 * cast(inf.props.distance, Float);
            var aTarget: Entity = this.aTarget;
            this.side = aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1);
            this.move.stop();
            this.cancelVelocities();
            atk.playReleaseSfx(null, null);
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk2.canUse = () -> !this.cd.has("fleeing");
        atk2.addFrontCircle(inf3.radius, null, null);
        atk2.dynOnChargeStart = () -> {
            this.move.stop();
            this.dx *= 0.03;
            this.dy *= 0.03;
            atk2.playChargeSfx(null, null);
            var play: AnimManager = this.spr.get_anim().play("walkToLoadMelee", null, null);
            play.play("loadMeleeLoop", 99999, true);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.5;
            }
        };
        atk2.dynOnChargeComplete = () -> {
            var p: HParticle = this._level.fx.playEnmAnimTop("FxHarpy/fxAtkMelee", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
            this.spr.get_anim().play("atkMelee", null, null);
            atk2.playReleaseSfx(null, null);
        };
        atk2.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf2.id, this, this.onFlee);
        this.flee.setTimers(inf2.charge, inf2.coolDown, null);
    }

    public function decideChargeAng(): Void {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            flag = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.interruptSkills();
            return;
        }
        var angRange: Float = 1.2;
        var aTarget4: Entity = this.aTarget;
        var dir: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir == 1) {
            var aTarget2: Entity = this.aTarget;
            var ang: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang2: Float = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value3: Float = 0.0;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var value4: Float = ang2 - value3;
            while (value4 < -3.141592653589793) {
                value4 += 6.283185307179586;
            }
            while (value4 > 3.141592653589793) {
                value4 -= 6.283185307179586;
            }
            var value5: Float = -angRange * 0.5;
            var value6: Float = angRange * 0.5;
            var value7: Float;
            if (value4 < value5) {
                value7 = value5;
            } else {
                if (value6 < value4) {
                    value7 = value6;
                } else {
                    value7 = value4;
                }
            }
            this.chargeAng = value7;
        } else {
            var aTarget5: Entity = this.aTarget;
            var ang: Float = (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang2: Float = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value10: Float = 3.14;
            while (value10 < -3.141592653589793) {
                value10 += 6.283185307179586;
            }
            while (value10 > 3.141592653589793) {
                value10 -= 6.283185307179586;
            }
            var value11: Float = ang2 - value10;
            while (value11 < -3.141592653589793) {
                value11 += 6.283185307179586;
            }
            while (value11 > 3.141592653589793) {
                value11 -= 6.283185307179586;
            }
            var value12: Float = -angRange * 0.5;
            var value13: Float = angRange * 0.5;
            var value14: Float;
            if (value11 < value12) {
                value14 = value12;
            } else {
                if (value13 < value11) {
                    value14 = value13;
                } else {
                    value14 = value11;
                }
            }
            this.chargeAng = 3.14 + value14;
        }
        var aTarget6: Entity = this.aTarget;
        var dir2: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir3: Int = (dir2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chargeAng, 240.0, 0.3, 12877850, null);
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.1;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        this.cd.setS("fleeing", (1.2 + Math.random() * 1.0000000000000002), false);
        super.cancelVelocities();
        var aTarget: Entity = this.aTarget;
        var a: Float = 3.14 + (aTarget == null ? 0.0 : Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget.cx + aTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0)) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        var s: Float = 0.25 + Math.random() * 0.15000000000000002;
        super.bump(Math.cos(a) * s, Math.sin(a) * s, null);
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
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
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var hasColl: Bool;
        if (dist < (cast 15) * 0.7) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = cx;
            var n7: Int = centerCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap2: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Entity)._level.map;
            }
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
                    }
                    if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                        if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(cx, centerCy + 1)) {
                                var rtIndex = centerCy - 1;
                                flag2 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap4: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                            if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag5 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap7: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag7: Bool = absDiff > absDiff2;
            if (flag7) {
                n6 = centerCy;
                n7 = cx;
                n8 = eCenterCy;
                n9 = eCx;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var diff3: Int = n8 - n6;
            var diff4: Int = n9 - n7;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap;
                    if (entity._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = entity._level.map;
                    }
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (entity._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = entity._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap;
                        if (entity._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = entity._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap;
                    if (entity._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = entity._level.map;
                    }
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (entity._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = entity._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap13: LevelMap;
                        if (entity._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = entity._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag12: Bool = absDiff4 > absDiff;
        if (flag12) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function onAttackTargetChange(old: Entity): Void {
        var flag: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                        var centerY: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    flag = distSq <= 4.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_Harpy_trigger, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function tryToFlee(): Bool {
        if (this.flee.isReady() && !super.isUnconscious() && !super.moveBlocked() && Math.random() < cast(super.getOldSkillInfos("flee").props.chance, Float)) {
            super.interruptSkills();
            super.unlockAi();
            this.flee.prepare(null);
            return true;
        }
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null) {
                (cast e : en.mob.Harpy).tryToFlee();
            }
        }
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        return true;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.Poison && a.dmgType != DamageType.Electricity && !this.cd.hasSetF("fxHit", 0.3 * this.cd.baseFps, false)) {
            this._level.fx.harpyHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        }
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null && Std.random(100) < 25) {
                (cast e : en.mob.Harpy).tryToFlee();
            }
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function behaviourAi(): Void {
        var self = this;
        if (super.isUnconscious() || this.cd.has("skillHooked")) {
            return;
        }
        if (super.hasSkillCharging()) {
            this.dx *= 0.2;
            this.dy *= 0.2;
            return;
        }
        var flag: Bool;
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero)) {
            var aTarget2: en.Hero = (cast this.aTarget : en.Hero);
            if (5 > en.Hero.MAX_NEARBY_DIST) {
                throw 'Cannot count nearby mobs at dist ${5} (max=${en.Hero.MAX_NEARBY_DIST})';
            }
            flag = aTarget2.nearbyMobCounts[5] > 2;
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("friendlyFlee")) {
            var cd2: tool.Cooldown = this.cd;
            var checkedCooldown3 = this.cd;
            cd2.setF("friendlyFlee", (1.0 + Math.random() * 0.5) * checkedCooldown3.baseFps, false);
            if (Std.random(100) < 40) {
                this.tryToFlee();
            }
        }
        if (this.aTarget != null) {
            if (super.lookAtDelayed(this.aTarget)) {
                if (this.cd.has("fleeing")) {
                    var aTarget5: Entity = this.aTarget;
                    var a: Float = 3.14 + ((aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0))) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    var d: Float = (4.0 + Math.random() * 2.0) * 24.0;
                    var moveSpeedMul: Float = super.getMoveSpeedMul();
                    super.get_mvFly().speed = 0.6 * moveSpeedMul;
                    var move: tool.AutoMove = this.move;
                    var aTarget3: Entity = this.aTarget;
                    var offsetX: Float = (aTarget3.cx + aTarget3.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget4: Entity = this.aTarget;
                    move.gotoPixel(offsetX, (aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5 + Math.sin(a) * d);
                } else {
                    if (!this.cd.has("sideSwitch")) {
                        var cd3: tool.Cooldown = this.cd;
                        var checkedCooldown2 = this.cd;
                        cd3.setF("sideSwitch", (2.0 + Math.random()) * checkedCooldown2.baseFps, false);
                        this.side = Std.random(2) * 2 - 1;
                    }
                    super.get_mvFly().speed = super.getMoveSpeedMul();
                    var aTarget6: Entity = this.aTarget;
                    var aTarget7: Entity = this.aTarget;
                    this.move.gotoPixel((aTarget6.cx + aTarget6.xr) * 24.0 + this.side * 25, (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - (20.0 + Math.random() * 10.0));
                }
            }
        } else {
            if (this.attach == null) {
                this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var cd4: tool.Cooldown = this.cd;
                cd4.unset("wander");
            }
            if (!this.cd.has("wander")) {
                var cd5: tool.Cooldown = this.cd;
                var checkedCooldown = this.cd;
                cd5.setF("wander", (1.2 + Math.random() * 1.3) * checkedCooldown.baseFps, false);
                var cellX: Int = Std.int(this.attach.x / 24.0);
                var cellY: Float = this.attach.y / 24.0;
                var cs: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (item in Bresenham.getDisc(cellX, Std.int(cellY), 4)) {
                    var levelMap: LevelMap = (self._level == null ? null : self._level.map);
                    var x2: Int = item.x;
                    var y2: Int = item.y;
                    var noColl: Bool;
                    if (!(levelMap.hasColl(x2, y2))) {
                        var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                        var x3: Int = item.x;
                        var belowItemY: Int = item.y + 1;
                        noColl = !(levelMap2.hasColl(x3, belowItemY));
                    } else {
                        noColl = false;
                    }
                    var noColl2: Bool;
                    if (noColl) {
                        var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                        var leftItemX: Int = item.x - 1;
                        var y3: Int = item.y;
                        noColl2 = !(levelMap3.hasColl(leftItemX, y3));
                    } else {
                        noColl2 = false;
                    }
                    var flag4: Bool;
                    if (noColl2) {
                        var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                        var rightItemX: Int = item.x + 1;
                        var y4: Int = item.y;
                        flag4 = !(levelMap4.hasColl(rightItemX, y4));
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                        var spotK: Int = 17;
                        var cellIdx: Int = item.x + item.y * levelMap5.wid;
                        var flag6: Bool;
                        if (cellIdx >= levelMap5.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap5.fastSpots[cellIdx];
                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag6 = true; } else { flag6 = false; }
                        }
                        flag5 = !flag6;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        cs.push(item);
                    }
                }
                var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast cs : Array<h2d.col.IPoint>));
                h.score(function(element1) {
                    element1;
                    return Std.random(51) * (Std.random(2) * 2 - 1);
                });
                for (e in (cast this._level.entitiesByClass.get(35335) : Array<en.mob.Harpy>)) {
                    if (e != this && !e.destroyed && !e.isOutOfGame) {
                        h.score(function(element2) {
                            element2;
                            var dist: Float;
                            if (e == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (e == null) {
                                    distSq = 99999.0;
                                } else {
                                    var dx: Float = self.cx + self.xr - (e.cx + e.xr);
                                    var selfCenterY: Float = self.cy + self.yr - 0.020833333333333332 * self.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                    distSq = dx * dx + selfCenterY * selfCenterY;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            return -dist / 2.0;
                        });
                    }
                }
                var best: h2d.col.IPoint = h.getBest();
                if (best != null) {
                    var wander: tool.FPoint = this.wander;
                    var attachX: Float = this.attach.x;
                    var bestX: Int = best.x * 24;
                    var attachX2: Float = this.attach.x;
                    wander.x = attachX + (bestX - attachX2);
                    var attachY: Float = this.attach.y;
                    var bestY: Int = best.y * 24;
                    var attachY2: Float = this.attach.y;
                    wander.y = attachY + (bestY - attachY2);
                    super.setDirDelayed(((this.cx + this.xr) * 24.0 < this.wander.x ? 1 : -1));
                }
            }
            var moveSpeedMul2: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = 0.3 * moveSpeedMul2;
            this.move.gotoPixel(this.wander.x, this.wander.y);
            this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
        }
        return;
    }

    public function stopCharge(): Void {
        if (!this.charging) {
            return;
        }
        this.spr.get_anim().stopWithStateAnims();
        this.charging = false;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("postCharge", 0.3 * this.cd.baseFps, false);
        this.dx *= 0.7;
        this.dy *= 0.7;
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.charging) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var inRange: Bool;
            if (e == null) {
                inRange = false;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var xPx: Float;
                    xPx = (this.cx + this.xr) * 24.0;
                    var centerY: Float;
                    centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var eX: Float;
                    eX = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float;
                    eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    distSq = (xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY);
                }
                inRange = distSq <= (this.radius + e.radius) * (this.radius + e.radius);
            }
            var flag2: Bool;
            if (inRange) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1721761792 | (e.__uid & 2097151);
                var frames: Float = 0.35 * this.cd.baseFps;
                var flag3: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag3 = true;
                } else {
                    cd2._setF(n, frames, false);
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e);
                var p: HParticle = this._level.fx.playEnmAnimTop("FxHarpy/fxAtkDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                p.userData = this;
                p.onUpdate = this._level.fx._trackEntity;
                if (a.hitResult == HitResult.Block) {
                    this.stopCharge();
                    this.dx *= -0.5;
                    this.dy *= -0.5;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: level.LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: level.LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap3: level.LevelMap;
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        flag = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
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
        if (!flag && super.isUnconscious() && this.collisionMode == CollisionMode.None && !this.cd.has("skillHooked")) {
            super.setAffectS(63, 4.0);
            super.enableAllPhysics();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.baseWeight = cast(this._infos.weight, Float);
            var levelMap4: level.LevelMap;
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            var cx4: Int = this.cx;
            var cy3: Int = this.cy;
            var flag2: Bool;
            if ((cx4 >= 0 && cx4 < levelMap4.wid && cy3 >= 0 && cy3 < levelMap4.hei ? levelMap4.collisions[cx4 + cy3 * levelMap4.wid] & 1 != 0 : true)) {
                var levelMap5: level.LevelMap;
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                var cx5: Int;
                cx5 = this.cx;
                var aboveCy: Int;
                aboveCy = this.cy - 1;
                flag2 = !(cx5 < 0 || cx5 >= levelMap5.wid || aboveCy < 0 || aboveCy >= levelMap5.hei || levelMap5.collisions[cx5 + aboveCy * levelMap5.wid] & 1 != 0);
            } else {
                flag2 = false;
            }
            if (flag2) {
                super.setPosCase(this.cx, this.cy - 1, null, null);
            }
        } else {
            var flag3: Bool;
            if (this._level != null) {
                var levelMap6: level.LevelMap;
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                if (levelMap6 != null) {
                    var levelMap7: level.LevelMap;
                    if (this._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = this._level.map;
                    }
                    var cx6: Int;
                    cx6 = this.cx;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    if ((cx6 >= 0 && cx6 < levelMap7.wid && belowCy >= 0 && belowCy < levelMap7.hei ? levelMap7.collisions[cx6 + belowCy * levelMap7.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag3 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap8: level.LevelMap;
                            if (this._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = this._level.map;
                            }
                            var cx7: Int;
                            cx7 = this.cx;
                            var cy4: Int;
                            cy4 = this.cy;
                            flag3 = cx7 >= 0 && cx7 < levelMap8.wid && cy4 >= 0 && cy4 < levelMap8.hei && levelMap8.collisions[cx7 + cy4 * levelMap8.wid] & 512 != 0;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            if ((flag3 || !super.isUnconscious()) && this.collisionMode != CollisionMode.None) {
                this.resetPhysicData();
            }
        }
        var flag4: Bool;
        if (super.isUnconscious() && !this.cd.has("skillHooked")) {
            var levelMap9: level.LevelMap;
            if (this._level == null) {
                levelMap9 = null;
            } else {
                levelMap9 = this._level.map;
            }
            var cx8: Int = this.cx;
            var belowCy: Int = this.cy + 1;
            flag4 = cx8 < 0 || cx8 >= levelMap9.wid || belowCy < 0 || belowCy >= levelMap9.hei || levelMap9.collisions[cx8 + belowCy * levelMap9.wid] & 1 != 0;
        } else {
            flag4 = false;
        }
        var flag5: Bool;
        if (flag4) {
            var levelMap10: level.LevelMap;
            if (this._level == null) {
                levelMap10 = null;
            } else {
                levelMap10 = this._level.map;
            }
            var cx9: Int = this.cx;
            var aboveCy: Int = this.cy - 1;
            flag5 = cx9 < 0 || cx9 >= levelMap10.wid || aboveCy < 0 || aboveCy >= levelMap10.hei || levelMap10.collisions[cx9 + aboveCy * levelMap10.wid] & 1 != 0;
        } else {
            flag5 = false;
        }
        var flag6: Bool;
        if (flag5) {
            var levelMap11: level.LevelMap;
            if (this._level == null) {
                levelMap11 = null;
            } else {
                levelMap11 = this._level.map;
            }
            var cx10: Int = this.cx;
            var cy5: Int = this.cy;
            flag6 = cx10 < 0 || cx10 >= levelMap11.wid || cy5 < 0 || cy5 >= levelMap11.hei || levelMap11.collisions[cx10 + cy5 * levelMap11.wid] & 1 != 0;
        } else {
            flag6 = false;
        }
        if (flag6) {
            super.removeAllAffects(8);
            super.removeAllAffects(46);
        }
        var flyRadius: Int = 24;
        for (e in (cast this._level.entitiesByClass.get(35335) : Array<en.mob.Harpy>)) {
            var flag7: Bool;
            if (e != this && !e.destroyed) {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var value2: Float;
                    value2 = 0.020833333333333332;
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - value2 * this.hei - (e.cy + e.yr - value2 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                flag7 = distSq <= 36.0;
            } else {
                flag7 = false;
            }
            if (flag7) {
                var d: Float;
                if (e == null) {
                    d = 99999.0;
                } else {
                    var xPx: Float;
                    xPx = (this.cx + this.xr) * 24.0;
                    var centerY: Float;
                    centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var eX: Float;
                    eX = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float;
                    eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY);
                }
                var r: Int;
                r = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float;
                    a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float;
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
        var oldX: Float = (this.cx + this.xr) * 24.0;
        var oldY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        super.fixedUpdate();
        if (this.charging && (super.isUnconscious() || super.moveBlocked())) {
            this.stopCharge();
        }
        if (this.charging) {
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            this.remainingDist -= Math.sqrt((xPx - oldX) * (xPx - oldX) + (centerY - oldY) * (centerY - oldY));
            if (this.remainingDist <= 0.0) {
                this.stopCharge();
            } else {
                var s: Float;
                s = this.chargeSpeed;
                if (this.affects[133].length > 0) {
                    s *= super.get_slowFactor();
                }
                this.dx = Math.cos(this.chargeAng) * s;
                this.dy = Math.sin(this.chargeAng) * s;
            }
        }
        if (this.cd.has("postCharge")) {
            this.dx *= 0.7;
            this.dy *= 0.7;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Harpy.__eclids;
    }
}
