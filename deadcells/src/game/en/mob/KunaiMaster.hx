// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13299;
import tool.Cooldown.__ClosureCtx_13301;
import tool.Cooldown.__ClosureCtx_13308;
import tool.Cooldown.__ClosureCtx_13310;
import tool.Cooldown.__ClosureCtx_13317;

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
        e.init();
        return e;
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
        var get2: SpriteLib = Assets.lib.get("atlas/kunai.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/kunai0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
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
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280));
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            return this.cd.fastCheck.exists(65011712);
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
        var value3: Null<Float> = 1.75;
        if (value3 == null) {
            value3 = 1.0;
        }
        for (item3 in value2) {
            for (item4 in list2) {
                animLoop2.registerTransition(item3, item4, "rise", value3, false, null);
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
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var flag: Bool;
        var pf: Platform;
        var arg0Cx: Int;
        var arg0ATarget2: Entity;
        var dir: Int;
        if (!this.flewOnce || this.cd.fastCheck.exists(557842432)) {
            return false;
        }
        {
            if (this.getOldSkill("flee").isReady()) {
                arg0ATarget = this.aTarget;
                if (arg0ATarget == null) {
                    value = 99999.0;
                } else {
                    if (arg0ATarget == null) {
                        value2 = 99999.0;
                    } else {
                        value3 = this.cx + this.xr - (arg0ATarget.cx + arg0ATarget.xr);
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0ATarget.cy + arg0ATarget.yr - 0.020833333333333332 * arg0ATarget.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value >= 4.0;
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
        a.addSurroundingCircle((cast 11) * 0.8);
        a.dynOnChargeStart = () -> {
        var value5: Float;
        aiming[0] = true;
        this.count = cast((inf.props.count : Null<Int>), Int);
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this._level.fx.chargeStarFree(this.get_shootX() - this.dir * 24, this.get_shootY(), inf.charge, 16580608);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 46303) : Array<en.mob.KunaiMaster>)) {
            if (e.life > 0 && !e.destroyed && e != this) {
                e.cd._setF(557842432, cast(inf.props.lock, Float) * e.cd.baseFps, false);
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
        a.dynOnCharging = function(value6: Float): Void {
            this._level.fx.chargeCircleToDot(this.get_shootX() - this.dir * 24, this.get_shootY(), 24.0, value6, 16632320, 16580608);
            if (aiming[0]) {
                var rtAim: Float = (this.getClampedShootAng(this.aTarget, (this.dir == 1 ? 0.0 : 3.14), cast(inf.props.ang, Float)) : Float);
                ang[0] = rtAim;
            }
        };
        a.dynOnExecute = function(value6: Float): Void {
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("chain");
        var a1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        a1.dynOnChargeStart = () -> {
        if (this.count <= 0) {
            a1.interrupt();
        }
        aiming[0] = true;
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        this._level.fx.chargeStar(this, inf1.charge, 16580608, null);
        a1.playChargeSfx(null, null);
        return;
    };
        a1.dynOnAttackAnim = () -> {
        aiming[0] = false;
        var play: AnimManager = this.spr.get_anim().play(this.getAnimIdFromShootAng(ang[0]), null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        a1.playReleaseSfx(null, null);
        return;
    };
        a1.dynOnCharging = function(value6: Float): Void {
            this._level.fx.chargeCircleToDot(this.get_shootX(), this.get_shootY(), 24.0, value6, 16632320, 16580608);
            if (aiming[0]) {
                var rtAim: Float = (this.getClampedShootAng(this.aTarget, lastShootAng[0], cast(inf1.props.ang, Float)) : Float);
                ang[0] = rtAim;
            }
        };
        a1.dynOnExecute = function(value6: Float): Void {
            lastShootAng[0] = ang[0];
            this.shoot(inf1, ang[0]);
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
        a1.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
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
        this.cd._setF(559939584, cast(inf3.props.duration, Float) * this.cd.baseFps, false);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget: Entity = this.aTarget;
        mvWalk.hJump(-(aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) * cast(inf3.props.distance, Float), 0.5, cast(inf3.props.speed, Float), false);
        this.cd._setF(562036736, 2.0 * this.cd.baseFps, false);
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
        var flag: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= value) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            flag = !(levelMap.hasColl(eCx, eCy));
        } else {
            flag = false;
        }
        var hasColl: Bool;
        if (flag) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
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
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap3: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = (this : Entity)._level.map;
            }
            var levelMap4: LevelMap;
            var flag3: Bool;
            if (!(n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) || levelMap3.hasColl(n2, n3) && levelMap3.collisions[n2 + n3 * levelMap3.wid] & 4 == 0) {
                if (flag2) {
                    if ((this : Entity)._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = (this : Entity)._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap4.wid && n3 >= 0 && n3 < levelMap4.hei) {
                        if (levelMap4.collisions[n2 + n3 * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag3 = n2 >= 0 && n2 < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[n2 + (rtIndex) * levelMap4.wid] & 512 != 0;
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
                var n11: Int;
                n11 = n2 + n3 * levelMap5.wid;
                if (n11 >= levelMap5.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[n11];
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
                if (!(n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) || levelMap6.hasColl(n4, n5) && levelMap6.collisions[n4 + n5 * levelMap6.wid] & 4 == 0) {
                    if (flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei) {
                            if (levelMap7.collisions[n4 + n5 * levelMap7.wid] & 8 != 0) {
                                if (levelMap7.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag6 = n4 >= 0 && n4 < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[n4 + (rtIndex) * levelMap7.wid] & 512 != 0;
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
                    var n13: Int;
                    n13 = n4 + n5 * levelMap8.wid;
                    if (n13 >= levelMap8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[n13];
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
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag8: Bool = n16 > n17;
            if (flag8) {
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
            if (flag8) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap9: LevelMap;
                    if (this2._level == null) {
                        levelMap9 = null;
                    } else {
                        levelMap9 = this2._level.map;
                    }
                    var levelMap10: LevelMap;
                    var flag9: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (this2._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = this2._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap11.wid;
                        if (n29 >= levelMap11.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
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
                    var levelMap12: LevelMap;
                    if (this2._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = this2._level.map;
                    }
                    var levelMap13: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        if (flag2) {
                            if (this2._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = this2._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap14.wid;
                        if (n33 >= levelMap14.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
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
        if (flag2) {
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
        var flag13: Bool = n40 > n42;
        if (flag13) {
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
        if (flag13) {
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

    public function getClampedShootAng(e: Entity, baseAng: Float, maxAngDelta: Float): Float {
        var dir: Int = this.dir;
        var dir3: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var flag: Bool;
        if (dir == dir3) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 3.0;
        } else {
            flag = true;
        }
        if (flag) {
            return (this.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        }
        var value5: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - super.get_shootX()));
        var a: Float = value5 + Math.random() * 0.06 * (Std.random(2) * 2 - 1);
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
        atk.onHit = function(entity: Entity, __lam1: Entity): Void {
            if (atk.isSuccess()) {
                var f: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                __lam1.setAffectS(90, cast(inf.props.duration, Float), Const.scaleMobValueToTier(inf.props.dps, Std.int(f)), null);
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
                    var value: Float;
                    if (aTarget4 == null) {
                        value = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value2: Float;
                        value2 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var value3: Float;
                        value3 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        value = value2 * value2 + value3 * value3;
                    }
                    distToTarget = Math.sqrt(value);
                }
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                var value4: Float;
                if (super.get_pf() == null) {
                    value4 = 0.0;
                } else {
                    var value5: Float;
                    value5 = this.cx + this.xr;
                    var left: Int;
                    if (-dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value6: Float;
                    value6 = value5 - left;
                    value4 = (value6 < 0.0 ? -value6 : value6);
                }
                var hasSpaceToJumpBack: Bool;
                hasSpaceToJumpBack = value4 > 3.0;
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
                var value7: Float;
                if (super.get_pf() == null) {
                    value7 = 0.0;
                } else {
                    var value8: Float;
                    value8 = this.cx + this.xr;
                    var left2: Int;
                    if (dir2 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = super.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value9: Float;
                    value9 = value8 - left2;
                    value7 = (value9 < 0.0 ? -value9 : value9);
                }
                if (value7 <= 2.0 && super.getOldSkill("flee").isReady()) {
                    super.getOldSkill("flee").prepare(null);
                } else {
                    var value10: Float;
                    value10 = this.cx - this.aTarget.cx;
                    if ((value10 < 0.0 ? -value10 : value10) <= 4.0) {
                        super.lookAtDelayed(this.aTarget);
                        this.move.stop();
                    } else {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var dir3: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var value11: Float;
                        if (super.get_pf() == null) {
                            value11 = 0.0;
                        } else {
                            var value12: Float;
                            value12 = this.cx + this.xr;
                            var left3: Int;
                            if (dir3 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                left3 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var value13: Float;
                            value13 = value12 - left3;
                            value11 = (value13 < 0.0 ? -value13 : value13);
                        }
                        if (value11 > 5.0) {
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
        if (this.cd.fastCheck.exists(559939584) && !this.cd._hasSetF(589299712, 0.03 * this.cd.baseFps, false) && !super.invisibilitySuspended()) {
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
