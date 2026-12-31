// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var get2: SpriteLib = Assets.lib.get("atlas/Harpy.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Harpy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var loader: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (!flag) {
            return this.isUnconscious();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 10, null, function(): Bool {
        var get2: LevelMap;
        var n: LevelMap;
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
            return this.cd.fastCheck.exists(65011712);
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
            if (!this.charging && !this.cd.fastCheck.exists(1711276032)) {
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
        atk.dynOnCharging = (this_) -> {
            this._level.fx.chargeCaster(this, this_, 16711680);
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.canUse = () -> !this.cd.fastCheck.exists(559939584);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
            this.move.stop();
            this.dx *= 0.03;
            this.dy *= 0.03;
            atk1.playChargeSfx(null, null);
            var play: AnimManager = this.spr.get_anim().play("walkToLoadMelee", null, null);
            play.play("loadMeleeLoop", 99999, true);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.5;
            }
        };
        atk1.dynOnChargeComplete = () -> {
            var p: HParticle = this._level.fx.playEnmAnimTop("FxHarpy/fxAtkMelee", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
            this.spr.get_anim().play("atkMelee", null, null);
            atk1.playReleaseSfx(null, null);
        };
        atk1.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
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
            var value: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var value3: Float = 0.0;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var value4: Float = value2 - value3;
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
            var value8: Float = (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var value9: Float = value8;
            while (value9 < -3.141592653589793) {
                value9 += 6.283185307179586;
            }
            while (value9 > 3.141592653589793) {
                value9 -= 6.283185307179586;
            }
            var value10: Float = 3.14;
            while (value10 < -3.141592653589793) {
                value10 += 6.283185307179586;
            }
            while (value10 > 3.141592653589793) {
                value10 -= 6.283185307179586;
            }
            var value11: Float = value9 - value10;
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
        this.cd._setS(559939584, (1.2 + Math.random() * 1.0000000000000002), false);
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
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var hasColl: Bool;
        if (value < (cast 15) * 0.7) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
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
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Entity)._level.map;
            }
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                        if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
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
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                            if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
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
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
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
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap;
                    if (this2._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = this2._level.map;
                    }
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = this2._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap;
                    if (this2._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = this2._level.map;
                    }
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = this2._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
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
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var value2: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value3: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        value = value2 * value2 + value3 * value3;
                    }
                    flag = value <= 4.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_Harpy_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.Poison && a.dmgType != DamageType.Electricity && !this.cd._hasSetF(1715470336, 0.3 * this.cd.baseFps, false)) {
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
        if (super.isUnconscious() || this.cd.fastCheck.exists(1717567488)) {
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
        if (flag && !this.cd.fastCheck.exists(648019968)) {
            var cd2: tool.Cooldown = this.cd;
            var checkedCooldown3 = this.cd;
            cd2._setF(648019968, (1.0 + Math.random() * 0.5) * checkedCooldown3.baseFps, false);
            if (Std.random(100) < 40) {
                this.tryToFlee();
            }
        }
        if (this.aTarget != null) {
            if (super.lookAtDelayed(this.aTarget)) {
                if (this.cd.fastCheck.exists(559939584)) {
                    var aTarget5: Entity = this.aTarget;
                    var a: Float = 3.14 + ((aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0))) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    var d: Float = (4.0 + Math.random() * 2.0) * 24.0;
                    var moveSpeedMul: Float = super.getMoveSpeedMul();
                    super.get_mvFly().speed = 0.6 * moveSpeedMul;
                    var move: tool.AutoMove = this.move;
                    var aTarget3: Entity = this.aTarget;
                    var value: Float = (aTarget3.cx + aTarget3.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget4: Entity = this.aTarget;
                    move.gotoPixel(value, (aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5 + Math.sin(a) * d);
                } else {
                    if (!this.cd.fastCheck.exists(650117120)) {
                        var cd3: tool.Cooldown = this.cd;
                        var checkedCooldown2 = this.cd;
                        cd3._setF(650117120, (2.0 + Math.random()) * checkedCooldown2.baseFps, false);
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
                cd4._unsetK(645922816);
            }
            if (!this.cd.fastCheck.exists(645922816)) {
                var cd5: tool.Cooldown = this.cd;
                var checkedCooldown = this.cd;
                cd5._setF(645922816, (1.2 + Math.random() * 1.3) * checkedCooldown.baseFps, false);
                var n: Int = Std.int(this.attach.x / 24.0);
                var value2: Float = this.attach.y / 24.0;
                var cs: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (item in Bresenham.getDisc(n, Std.int(value2), 4)) {
                    var levelMap: LevelMap = (self._level == null ? null : self._level.map);
                    var x2: Int = item.x;
                    var y2: Int = item.y;
                    var flag2: Bool;
                    if (!(levelMap.hasColl(x2, y2))) {
                        var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                        var x3: Int = item.x;
                        var n2: Int = item.y + 1;
                        flag2 = !(levelMap2.hasColl(x3, n2));
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                        var n3: Int = item.x - 1;
                        var y3: Int = item.y;
                        flag3 = !(levelMap3.hasColl(n3, y3));
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                        var n4: Int = item.x + 1;
                        var y4: Int = item.y;
                        flag4 = !(levelMap4.hasColl(n4, y4));
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                        var spotK: Int = 17;
                        var n5: Int = item.x + item.y * levelMap5.wid;
                        var flag6: Bool;
                        if (n5 >= levelMap5.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap5.fastSpots[n5];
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
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35335) : Array<en.mob.Harpy>)) {
                    if (e != this && !e.destroyed && !e.isOutOfGame) {
                        h.score(function(element2) {
                            element2;
                            var value3: Float;
                            if (e == null) {
                                value3 = 99999.0;
                            } else {
                                var value4: Float;
                                if (e == null) {
                                    value4 = 99999.0;
                                } else {
                                    var value5: Float = self.cx + self.xr - (e.cx + e.xr);
                                    var value6: Float = self.cy + self.yr - 0.020833333333333332 * self.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                    value4 = value5 * value5 + value6 * value6;
                                }
                                value3 = Math.sqrt(value4);
                            }
                            return -value3 / 2.0;
                        });
                    }
                }
                var best: h2d.col.IPoint = h.getBest();
                if (best != null) {
                    var wander: tool.FPoint = this.wander;
                    var attachX: Float = this.attach.x;
                    var n6: Int = best.x * 24;
                    var attachX2: Float = this.attach.x;
                    wander.x = attachX + (n6 - attachX2);
                    var attachY: Float = this.attach.y;
                    var n7: Int = best.y * 24;
                    var attachY2: Float = this.attach.y;
                    wander.y = attachY + (n7 - attachY2);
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
        cd2._setF(1719664640, 0.3 * this.cd.baseFps, false);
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
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1 == null) {
                flag = false;
            } else {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            var flag2: Bool;
            if (flag) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1721761792 | (e1.__uid & 2097151);
                var value6: Float = 0.35 * this.cd.baseFps;
                var flag3: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag3 = true;
                } else {
                    cd2._setF(n, value6, false);
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1);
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
                var n: Int;
                n = this.cy + 1;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (!flag && super.isUnconscious() && this.collisionMode == CollisionMode.None && !this.cd.fastCheck.exists(1717567488)) {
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
                var n2: Int;
                n2 = this.cy - 1;
                flag2 = !(cx5 < 0 || cx5 >= levelMap5.wid || n2 < 0 || n2 >= levelMap5.hei || levelMap5.collisions[cx5 + n2 * levelMap5.wid] & 1 != 0);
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
                    var n3: Int;
                    n3 = this.cy + 1;
                    if ((cx6 >= 0 && cx6 < levelMap7.wid && n3 >= 0 && n3 < levelMap7.hei ? levelMap7.collisions[cx6 + n3 * levelMap7.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (super.isUnconscious() && !this.cd.fastCheck.exists(1717567488)) {
            var levelMap9: level.LevelMap;
            if (this._level == null) {
                levelMap9 = null;
            } else {
                levelMap9 = this._level.map;
            }
            var cx8: Int = this.cx;
            var n4: Int = this.cy + 1;
            flag4 = cx8 < 0 || cx8 >= levelMap9.wid || n4 < 0 || n4 >= levelMap9.hei || levelMap9.collisions[cx8 + n4 * levelMap9.wid] & 1 != 0;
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
            var n5: Int = this.cy - 1;
            flag5 = cx9 < 0 || cx9 >= levelMap10.wid || n5 < 0 || n5 >= levelMap10.hei || levelMap10.collisions[cx9 + n5 * levelMap10.wid] & 1 != 0;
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
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35335) : Array<en.mob.Harpy>)) {
            var flag7: Bool;
            if (e != this && !e.destroyed) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - value2 * this.hei - (e.cy + e.yr - value2 * e.hei);
                    value = value3 * value3 + value4 * value4;
                }
                flag7 = value <= 36.0;
            } else {
                flag7 = false;
            }
            if (flag7) {
                var d: Float;
                if (e == null) {
                    d = 99999.0;
                } else {
                    var value5: Float;
                    value5 = (this.cx + this.xr) * 24.0;
                    var value6: Float;
                    value6 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value7: Float;
                    value7 = (e.cx + e.xr) * 24.0;
                    var value8: Float;
                    value8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8);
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
        var value9: Float = (this.cx + this.xr) * 24.0;
        var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        super.fixedUpdate();
        if (this.charging && (super.isUnconscious() || super.moveBlocked())) {
            this.stopCharge();
        }
        if (this.charging) {
            var value11: Float = (this.cx + this.xr) * 24.0;
            var value12: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            this.remainingDist -= Math.sqrt((value11 - value9) * (value11 - value9) + (value12 - value10) * (value12 - value10));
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
        if (this.cd.fastCheck.exists(1719664640)) {
            this.dx *= 0.7;
            this.dy *= 0.7;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Harpy.__eclids;
    }
}
