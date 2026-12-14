// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_14185;
import tool.Cooldown.__ClosureCtx_14183;
class StompSkeleton extends en.Mob {
    public static var N_CONSECUTIVE_STOMPS: Int = 6;
    public static var STOMP_LEN: Float = 62.4;
    public static var __eclids: Array<Int> = [16423, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.StompSkeleton);

    public var moveTargetX: Float;
    public var moveTargetY: Float;
    public var moveTargetTime: Float;
    public var moveTargetReached: Bool;
    public var vx: tool.SmoothDamp.Ref;
    public var vy: tool.SmoothDamp.Ref;
    public var consecutiveStompCount: Int;
    public var stompGroundY: Int;
    public var stompGroundXMin: Int;
    public var stompGroundXMax: Int;
    public var stompGroundXStart: Int;
    public var hellStompInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var hellStomp: tool.skill.OldMobSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vx = new tool.SmoothDamp.Ref(0.0);
        super(lvl, x, y, "StompSkeleton", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        super.setAffectResist(23, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(133, 1.0);
        this.moveTargetReached = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.StompSkeleton {
        var e: en.mob.StompSkeleton = new en.mob.StompSkeleton(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
            var map2: LevelMap = this._level.map;
            var cx2: Int = this.cx;
            var groundY: Int = map2.getGroundY(cx2, this.cy);
            var pf: Platform = map2.platformGrid[cx2 + groundY * map2.wid];
            super.setPosCase(this.cx, pf.walkY, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/StompSkeleton.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/StompSkeleton0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkPreLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkLand", "idle", "atkLandIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hellStompInf = super.getOldSkillInfos("stompHell");
        this.hellStomp = super.createOldMobSkill(this.hellStompInf);
        this.hellStomp.addFrontRect(this.hellStompInf.radius, 3.0, null, null, null);
        this.hellStomp.dynOnChargeStart = function() {
        this.hellStomp.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkPreLoad", null, null).loop(null);
        this.stompGroundY = this.get_pf().walkY;
        this.stompGroundXMin = this.get_pf().left;
        var pf: Platform = this.get_pf();
        this.stompGroundXMax = pf.left + pf.wid - 1;
        this.stompGroundXStart = this.cx;
    };
        this.hellStomp.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.stopMove();
        this.consecutiveStompCount = en.mob.StompSkeleton.N_CONSECUTIVE_STOMPS;
        var arg0Cd: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(142606336);
        if (get2 == null || var32 >= get2.frames || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(142606336, var32);
                    arg0Cd.fastCheck.set(142606336, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var play2: AnimManager = this.spr.get_anim().play("atkLoad", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.play("atk", 1, true);
        this.lockAiS(99999.0);
        this.hasGravity = false;
        this.setDepth(Const.DP_FOREGROUND);
        this.collisionMode = CollisionMode.None;
    };
        this.hellStomp.dynOnInterrupt = (_arg) -> this.stopHellStomp();
        this.hellStomp.canUse = () -> this.get_pf() != null;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontRect(inf.radius, 3.0, null, null, null);
        a.dynOnExecute = (__anon_28797).bind(__ClosureCtx_14183.Ctx(this, inf, a), _);
    }

    public override function fixedUpdate(): Void {
        var var61: Bool;
        var keepLeft: Bool;
        var keepRight: Bool;
        var var85: Int;
        var cxL: Int;
        var cxR: Int;
        var var20: LevelMap;
        var var89: Int;
        var var23: Bool;
        var var103: LevelMap;
        var stompGroundY2: Int;
        var var123: Bool;
        var var29: (Void -> Void);
        var var139: LevelMap;
        var var143: Int;
        var var35: Bool;
        var var161: LevelMap;
        var stompGroundY3: Int;
        var var181: Bool;
        var var198: (Void -> Void);
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var play2: AnimManager;
        var anim: AnimManager;
        var targetX: Float;
        var chargeY: Float;
        var var306: Float;
        var var312: Float;
        var cd3: tool.Cooldown;
        var var328: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.moveToStep();
        super.fixedUpdate();
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var61 = !(aTarget2.life > 0 && !aTarget2.destroyed);
        } else {
            var61 = true;
        }
        if (var61) {
            if (this.cd.fastCheck.exists(142606336)) {
                this.stopHellStomp();
            }
            return;
        }
        if (this.cd.fastCheck.exists(142606336)) {
            if (this.cd.fastCheck.exists(144703488)) {
                this.dy += cast(this.hellStompInf.props.speed, Float);
                if ((this.cy + this.yr) * 24.0 >= this.stompGroundY * 24) {
                    keepLeft = true;
                    keepRight = true;
                    var85 = this.stompGroundXMax - this.stompGroundXMin;
                    for (d in 0...var85) {
                        cxL = this.cx + d * -1;
                        cxR = this.cx + d;
                        if (keepLeft) {
                            if (this._level == null) {
                                var20 = null;
                            } else {
                                var20 = this._level.map;
                            }
                            var89 = this.stompGroundY + 1;
                            var23 = cxL < 0 || cxL >= var20.wid || var89 < 0 || var89 >= var20.hei || var20.collisions[cxL + var89 * var20.wid] & 1 != 0;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (this._level == null) {
                                var103 = null;
                            } else {
                                var103 = this._level.map;
                            }
                            stompGroundY2 = this.stompGroundY;
                            var123 = !(cxL < 0 || cxL >= var103.wid || stompGroundY2 < 0 || stompGroundY2 >= var103.hei || var103.collisions[cxL + stompGroundY2 * var103.wid] & 1 != 0);
                            keepLeft = var123;
                        } else {
                            var123 = false;
                            keepLeft = false;
                        }
                        if (var123) {
                            var29 = (__anon_28798).bind(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxL + 0.5) * 24.0, (this.stompGroundY + 1) * 24, this.hellStompInf.props.power2));
                            this.delayer.addS(null, var29, d * 0.05);
                        }
                        if (keepRight) {
                            if (this._level == null) {
                                var139 = null;
                            } else {
                                var139 = this._level.map;
                            }
                            var143 = this.stompGroundY + 1;
                            var35 = cxR < 0 || cxR >= var139.wid || var143 < 0 || var143 >= var139.hei || var139.collisions[cxR + var143 * var139.wid] & 1 != 0;
                        } else {
                            var35 = false;
                        }
                        if (var35) {
                            if (this._level == null) {
                                var161 = null;
                            } else {
                                var161 = this._level.map;
                            }
                            stompGroundY3 = this.stompGroundY;
                            var181 = !(cxR < 0 || cxR >= var161.wid || stompGroundY3 < 0 || stompGroundY3 >= var161.hei || var161.collisions[cxR + stompGroundY3 * var161.wid] & 1 != 0);
                            keepRight = var181;
                        } else {
                            var181 = false;
                            keepRight = false;
                        }
                        if (var181) {
                            var198 = (__anon_28799).bind(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxR + 0.5) * 24.0, (this.stompGroundY + 1) * 24, this.hellStompInf.props.power2));
                            this.delayer.addS(null, var198, d * 0.05);
                        }
                    }
                    this._level.viewport.shakeS(0.0, 1.5, 1.0);
                    this._level.viewport.bumpAng(1.57, 2.0);
                    this.hellStomp.playHitSfx(null, null, false, 0.0, null);
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(144703488);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    super.cancelVelocities();
                    this.consecutiveStompCount--;
                    play2 = this.spr.get_anim().play("atkLand", null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = (this.consecutiveStompCount == 0 ? 1.0 : 3.0);
                    }
                    if (this.consecutiveStompCount > 0) {
                        anim = this.spr.get_anim();
                        anim.play("atkLoad", 1, true);
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = 0.5;
                        }
                        anim.play("atk", 99999, true);
                    }
                }
            } else {
                if (this.consecutiveStompCount > 0) {
                    targetX = this.stompGroundXStart * 24 + en.mob.StompSkeleton.STOMP_LEN * (en.mob.StompSkeleton.N_CONSECUTIVE_STOMPS - this.consecutiveStompCount + 1) * this.dir;
                    chargeY = (this.stompGroundY - cast(this.hellStompInf.props.height, Float)) * 24.0;
                    if (!(targetX < this.stompGroundXMin * 24) && !(this.stompGroundXMax * 24 < targetX)) {
                        this.moveTo(targetX, chargeY, 0.15);
                        var306 = (this.cx + this.xr) * 24.0;
                        var312 = (this.cy + this.yr) * 24.0;
                        if (Math.sqrt((var306 - targetX) * (var306 - targetX) + (var312 - chargeY) * (var312 - chargeY)) < 2.0) {
                            this.stopMove();
                            cd3 = this.cd;
                            var328 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                            get3 = cd3.fastCheck.get(144703488);
                            if (get3 == null || var328 >= get3.frames || !false) {
                                if (var328 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd3.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd3.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var328;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(144703488, var328);
                                        cd3.fastCheck.set(144703488, cdInst);
                                        cd3.cdList.push(cdInst);
                                    }
                                }
                            }
                            super.setAffectS(63, 99999.0, 0.0, null);
                        }
                    } else {
                        this.stopHellStomp();
                    }
                } else {
                    this.stopHellStomp();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(144703488)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var9 = true;
            } else {
                var31 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || var31 >= get2.frames || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var31);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var47 = !var9;
        } else {
            var47 = false;
        }
        if (var47) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
        }
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        if (this.cd.fastCheck.exists(142606336)) {
            this.stopHellStomp();
        }
    }

    public function stopHellStomp(): Void {
        super.unlockAi();
        super.lockAiS(this.hellStompInf.lockAiAfter);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(142606336);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(144703488);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.hasGravity = true;
        this.stopMove();
        this.spr.get_anim().stopWithStateAnims();
        super.setDepth(Const.DP_ROOM_MAIN);
        this.collisionMode = CollisionMode.Normal;
        super.bump(0.0, -0.2, null);
    }

    public function shockWaveHit(x: Float, y: Float, power: Dynamic): Void {
        var e: tool.Team.TeamIterator;
        var var38: Float;
        var var46: Float;
        var var25: Bool;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var77: Bool;
        this._level.fx.behemothAttack(x, y);
        if (this._team == null) {
            e = null;
        } else {
            var var33: tool.Team = this._team;
            e = var33.opponentsIterator.reset(var33);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var38 = (e1.cx + e1.xr) * 24.0;
            var46 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var38 - x) * (var38 - x) + (var46 - y) * (var46 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var56: Int = 2084569088 | (this.__uid & 2097151);
                var var59: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var56)) {
                    var25 = true;
                } else {
                    var64 = Math.ffloor(var59 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var56);
                    if (get2 == null || var64 >= get2.frames || !false) {
                        if (var64 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var64;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var56, var64);
                                e1Cd.fastCheck.set(var56, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var77 = !var25;
            } else {
                var77 = false;
            }
            if (var77) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function moveTo(targetX: Float, targetY: Float, time: Float): Void {
        this.moveTargetX = targetX;
        this.moveTargetY = targetY;
        this.moveTargetTime = time;
        this.moveTargetReached = false;
    }

    public function moveToStep(): Void {
        var dt: Float = 0.03333333333333333;
        if (this.moveTargetReached) {
            return;
        }
        var var17: Float = (this.cx + this.xr) * 24.0;
        var var22: Float = (this.cy + this.yr) * 24.0;
        var moveTargetX2: Float = this.moveTargetX;
        if (Math.sqrt((var17 - moveTargetX2) * (var17 - moveTargetX2) + (var22 - this.moveTargetY) * (var22 - this.moveTargetY)) < 2.0) {
            this.moveTargetReached = true;
            return;
        }
        tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, this.moveTargetX / 24.0, this.vx, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
        tool.SmoothDamp.update((this.cy + this.yr) * 24.0 / 24.0, this.moveTargetY / 24.0, this.vy, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
        this.dx = this.vx.value / 30.0;
        this.dy = this.vy.value / 30.0;
    }

    public function stopMove(): Void {
        this.vx.value = 0.0;
        this.vy.value = 0.0;
        this.moveTargetReached = true;
        super.cancelVelocities();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.StompSkeleton.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.StompSkeleton.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var moveTargetX2: Float = this.moveTargetX;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), moveTargetX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, moveTargetX2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var moveTargetY2: Float = this.moveTargetY;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), moveTargetY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, moveTargetY2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var moveTargetTime2: Float = this.moveTargetTime;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), moveTargetTime2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, moveTargetTime2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var var86: Int = (this.moveTargetReached ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out5.b);
        var pos2: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos2 + 1;
        b2[pos2] = var86;
        var consecutiveStompCount2: Int = this.consecutiveStompCount;
        if (consecutiveStompCount2 >= 0 && consecutiveStompCount2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = consecutiveStompCount2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), consecutiveStompCount2);
            @:privateAccess out8.pos += 4;
        }
        var stompGroundY2: Int = this.stompGroundY;
        if (stompGroundY2 >= 0 && stompGroundY2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = stompGroundY2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), stompGroundY2);
            @:privateAccess out11.pos += 4;
        }
        var stompGroundXStart2: Int = this.stompGroundXStart;
        if (stompGroundXStart2 >= 0 && stompGroundXStart2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out12.b);
            var pos7: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos7 + 1;
            b7[pos7] = stompGroundXStart2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out13.b);
            var pos8: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos8 + 1;
            b8[pos8] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), stompGroundXStart2);
            @:privateAccess out14.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("moveTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetReached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("consecutiveStompCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("stompGroundY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("stompGroundXStart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.StompSkeleton.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.vx = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetY = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetTime = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.moveTargetReached = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var33: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var35: Int = input3.get(inPos3);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.consecutiveStompCount = var35;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var44: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var46: Int = input4.get(inPos4);
        if (var46 == 128) {
            var46 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompGroundY = var46;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var55: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var57: Int = input5.get(inPos5);
        if (var57 == 128) {
            var57 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompGroundXStart = var57;
    }

    public static function __anon_28797(arg0: __ClosureCtx_14183, inf: Float): Void {
        var var14: Int;
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_14183.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var mvWalk: tool.mv.MobWalk = (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).get_mvWalk();
        var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).aTarget;
        if (aTarget2 == null) {
            var14 = (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var34: Float = (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).xr;
            var14 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var34 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast((switch (arg0) { case __ClosureCtx_14183.Ctx(_, __param, _): __param; }).props.distance, Float);
        mvWalk.hJump(-var14 * propsDistance, 0.5, 1.2, false);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).cd;
        var var59: Float = Math.ffloor(2.0 * (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(562036736);
        if (get2 == null || var59 >= get2.frames || !false) {
            if (var59 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var59;
                } else {
                    cdInst = new tool.Cooldown.CdInst(562036736, var59);
                    cd2.fastCheck.set(562036736, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; })._level.fx.landSmoke(((switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14183.Ctx(__param, _, _): __param; }).yr) * 24.0, null);
    }

    public static function __anon_28798(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_28799(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }
}
