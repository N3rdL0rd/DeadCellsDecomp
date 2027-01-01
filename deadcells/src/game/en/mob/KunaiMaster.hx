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
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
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
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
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
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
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
        var animLoop: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                animLoop.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        var animLoop2: AnimManager = this.spr.get_anim();
        var value2 = ["stun"];
        var list2: Array<String> = ["idle", "walk"];
        var spd: Null<Float> = 1.75;
        if (spd == null) {
            spd = 1.0;
        }
        for (item3 in value2) {
            for (item4 in list2) {
                animLoop2.registerTransition(item3, item4, "rise", spd, false, null);
            }
        }
        this.sprScaleX = this.sprScaleY = 0.66;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("first");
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
        var flag: Bool;
        var pf: Platform;
        var arg0Cx: Int;
        var arg0ATarget2: Entity;
        var dir: Int;
        if (!this.flewOnce || this.cd.has("alliesShootLock")) {
            return false;
        }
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
        var value5: Float;
        aiming[0] = true;
        this.count = cast((inf.props.count : Null<Int>), Int);
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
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
        var play: AnimManager = this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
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
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("chain");
        var a2: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        a2.dynOnChargeStart = () -> {
        if (this.count <= 0) {
            a2.interrupt();
        }
        aiming[0] = true;
        var loop: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        this._level.fx.chargeStar(this, inf4.charge, 16580608, null);
        a2.playChargeSfx(null, null);
        return;
    };
        a2.dynOnAttackAnim = () -> {
        aiming[0] = false;
        var play: AnimManager = this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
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
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("swap");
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
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("flee");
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
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var noColl: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        var hasColl: Bool;
        if (noColl) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap2.hasColl(eCx2, eCy2);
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
            var levelMap3: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = (this : Entity)._level.map;
            }
            var levelMap4: LevelMap;
            var flag3: Bool;
            if (!(cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) || levelMap3.hasColl(cx, centerCy) && levelMap3.collisions[cx + centerCy * levelMap3.wid] & 4 == 0) {
                if (flag2) {
                    if ((this : Entity)._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = (this : Entity)._level.map;
                    }
                    if (cx >= 0 && cx < levelMap4.wid && centerCy >= 0 && centerCy < levelMap4.hei) {
                        if (levelMap4.collisions[cx + centerCy * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(cx, centerCy + 1)) {
                                var rtIndex = centerCy - 1;
                                flag3 = cx >= 0 && cx < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[cx + (rtIndex) * levelMap4.wid] & 512 != 0;
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap5.wid;
                if (cellIdx >= levelMap5.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap6: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = (this : Entity)._level.map;
                }
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) || levelMap6.hasColl(eCx, eCenterCy) && levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 4 == 0) {
                    if (flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = (this : Entity)._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap7.wid && eCenterCy >= 0 && eCenterCy < levelMap7.hei) {
                            if (levelMap7.collisions[eCx + eCenterCy * levelMap7.wid] & 8 != 0) {
                                if (levelMap7.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag6 = eCx >= 0 && eCx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[eCx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap8: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap8.wid;
                    if (cellIdx >= levelMap8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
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
            if (flag8) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap9: LevelMap;
                    if (entity._level == null) {
                        levelMap9 = null;
                    } else {
                        levelMap9 = entity._level.map;
                    }
                    var levelMap10: LevelMap;
                    var flag9: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = entity._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag9 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                    } else {
                                        flag9 = true;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = false;
                            }
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = true;
                    }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap11: LevelMap;
                        if (entity._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = entity._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap11.wid;
                        if (cellIdx >= levelMap11.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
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
                    var levelMap12: LevelMap;
                    if (entity._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = entity._level.map;
                    }
                    var levelMap13: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = entity._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                    if (levelMap13.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag11 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = false;
                            }
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap14: LevelMap;
                        if (entity._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = entity._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap14.wid;
                        if (cellIdx >= levelMap14.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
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
        if (flag2) {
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
        var flag13: Bool = absDiff4 > absDiff;
        if (flag13) {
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
        if (flag13) {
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
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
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

    public function shoot(inf: Rows.MobSkillRow, ang: Float): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var speed: Null<Float> = inf.props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this, atk, ang, speed, "smallArrow");
        b.init();
        var p: HParticle = this._level.fx.playAnimOld("shot", super.get_shootX() + Math.cos(ang) * 30.0, this.get_shootY() + Math.sin(ang) * 30.0, this.dir, null, null, null);
        p.scaleX = 1.0;
        p.rotation = ang;
        b.maxDist = (cast 11) * 24.0;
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
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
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
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var distToTarget: Float;
                if (aTarget4 == null) {
                    distToTarget = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget4 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    distToTarget = Math.sqrt(distSq);
                }
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var left: Int;
                    if (-dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                var hasSpaceToJumpBack: Bool;
                hasSpaceToJumpBack = absDiff > 3.0;
                if (distToTarget <= 3.0 && this.swapSkill.isReady() && super.get_pf().wid >= 4 && !hasSpaceToJumpBack && !super.moveBlocked()) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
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
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var dir2: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var left2: Int;
                    if (dir2 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = super.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = cellX - left2;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (absDiff <= 2.0 && super.getOldSkill("flee").isReady()) {
                    super.getOldSkill("flee").prepare(null);
                } else {
                    var dx: Float;
                    dx = this.cx - this.aTarget.cx;
                    if ((dx < 0.0 ? -dx : dx) <= 4.0) {
                        super.lookAtDelayed(this.aTarget);
                        this.move.stop();
                    } else {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var dir3: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float;
                            cellX = this.cx + this.xr;
                            var left3: Int;
                            if (dir3 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                left3 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var diff: Float;
                            diff = cellX - left3;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (absDiff > 5.0) {
                            var move: tool.AutoMove;
                            move = this.move;
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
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
