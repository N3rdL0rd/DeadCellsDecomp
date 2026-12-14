// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12944;
import tool.Cooldown.__ClosureCtx_12948;
class Enforcer extends en.Mob {
    public static var __eclids: Array<Int> = [25112, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Enforcer);

    public var shielded: Bool;
    public var shieldHealth: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shielded = true;
        super(lvl, x, y, "Enforcer", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        var maxLife2: Int = this.maxLife;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.shieldHealth = maxLife2 * cast(this._infos.props.prct, Float);
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Enforcer {
        var e: en.mob.Enforcer = new en.mob.Enforcer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Enforcer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stunSHIELD", 110, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return this.shielded;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("fallSHIELD", 104, null, function(): Bool {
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
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return this.shielded;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("landSHIELD", 103, null, function(): Bool {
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
        if (var18 && this.cd.fastCheck.exists(65011712)) {
            return this.shielded;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walkSHIELD", 101, null, function(): Bool {
        if (this.isWalking()) {
            return this.shielded;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idleSHIELD", 100, null, () -> this.shielded, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("run", 2, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var28: Array<String> = ["idleSHIELD", "walkSHIELD"];
        var var125_src = ["landSHIELD"];
        for (var125 in var125_src) {
            for (var128 in var28) {
                anim.registerTransition(var125, var128, "riseSHIELD", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stunSHIELD", "idleSHIELD", "stunIdleSHIELD", null, null, null);
        var anim2: AnimManager = this.spr.get_anim();
        var var158: Array<String> = ["idle", "walk"];
        var var162_src = ["land"];
        for (var162 in var162_src) {
            for (var168 in var158) {
                anim2.registerTransition(var162, var168, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim3: AnimManager = this.spr.get_anim();
        var var200: Array<String> = ["loadAtkASHIELD"];
        var var204_src = ["idleSHIELD", "walkSHIELD"];
        for (var204 in var204_src) {
            for (var210 in var200) {
                anim3.registerTransition(var204, var210, "idleLoadAtkASHIELD", 1.0, false, null);
            }
        }
        var anim4: AnimManager = this.spr.get_anim();
        var var234: Array<String> = ["loadAtkB"];
        var var238_src = ["idleSHIELD", "walkSHIELD"];
        for (var238 in var238_src) {
            for (var244 in var234) {
                anim4.registerTransition(var238, var244, "idleLoadAtkB", 1.0, false, null);
            }
        }
        var anim5: AnimManager = this.spr.get_anim();
        var var268: Array<String> = ["loadAtkC1"];
        var var271: Null<Float> = cast 2;
        if (var271 == null) {
            var271 = 1.0;
        }
        var var277_src = ["idle", "run"];
        for (var277 in var277_src) {
            for (var283 in var268) {
                anim5.registerTransition(var277, var283, "idleLoadAtkC1", var271, false, null);
            }
        }
        this.spr.get_anim().registerTransition("atkC1", "loadAtkC2", "atkC1LoadAtkC2", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("shieldedSlash", "fxEnforcerAtkA/fxEnforcerAtkA");
        fxs.set("shieldlessSlash1", "fxEnforcerAtkC1/fxEnforcerAtkC1");
        fxs.set("shieldlessSlash2", "fxEnforcerAtkC2/fxEnforcerAtkC2");
        var initAtk: ((String, Bool, Bool, String) -> ((Entity) -> Void)) = (this_, skillName, bump, needShield) -> {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos(this_);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded == bump;
        atk.dynOnChargeStart = () -> {
        var var5: Int;
        var var36: Float;
        if (!bump && this.aTarget != null && !this.moveBlocked()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var5 = this.dir;
            } else {
                var36 = this.cx + this.xr;
                var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var36 * 24.0 ? -1 : 1);
            }
            var var44: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var44) {
                this.onDirChange(var44);
            }
            this.dir = var44;
        }
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0, (this.cy + this.yr) * 24.0);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnimTop(fxs.get(this_), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.2, atk.getCastSpeed(), null);
        if (!this.shielded) {
            var var51: Float = 16777215 >>> 16;
            var var57: Float = var51 + ((14756869 >>> 16) - var51) * 1.0;
            p.r = Std.int((var57 > 0.0 ? var57 + 0.5 : (var57 < 0.0 ? var57 - 0.5 : 0.0))) / 255.0;
            var var71: Float = 16777215 >>> 8 & 255;
            var var79: Float = var71 + ((14756869 >>> 8 & 255) - var71) * 1.0;
            p.g = Std.int((var79 > 0.0 ? var79 + 0.5 : (var79 < 0.0 ? var79 - 0.5 : 0.0))) / 255.0;
            var var91: Float = 16777215 & 255;
            var var97: Float = var91 + ((14756869 & 255) - var91) * 1.0;
            p.b = Std.int((var97 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0))) / 255.0;
        }
        if (needShield != null) {
            var oldSkill: OldSkill = this.getOldSkill(needShield);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + needShield;
            }
            var var114: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var114, false, null);
        }
        return;
        };
        var var22: ((Entity) -> Void) = (__anon_27896).bind(__ClosureCtx_12948.Ctx(skillName, this, inf), _);
        atk.dynOnTouchEntity = var22;
        return var22;
    };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shieldBash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = (__anon_27899).bind(__ClosureCtx_12944.Ctx(this, inf, atk));
        atk.dynOnChargeComplete = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var32: Bool;
        var var30: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var33: Int;
        var var122: en.mob.Enforcer;
        var e1Cx2: Int;
        var var125: Int;
        var e1Cy2: Int;
        var sightCheckCase2: Bool;
        var var128: en.mob.Enforcer;
        var e1Cx3: Int;
        var var131: Int;
        var e1Cy3: Int;
        var var136: Bool;
        var var137: Bool;
        var var138: en.mob.Enforcer;
        var cx3: Int;
        var cx2: Float;
        var var140: en.mob.Enforcer;
        var xr2: Float;
        var var146: Int;
        var var147: en.mob.Enforcer;
        var cy2: Int;
        var cy3: Float;
        var var150: en.mob.Enforcer;
        var yr2: Float;
        var var153: Float;
        var var154: en.mob.Enforcer;
        var hei2: Float;
        var var160: Int;
        var e1Cx4: Float;
        var e1Xr: Float;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var var172: Float;
        var e1Hei: Float;
        var var178: Int;
        var var179: Int;
        var var46: Int;
        var var47: Int;
        var var48: Int;
        var var181: LevelMap;
        var wid3: Int;
        var var200: Bool;
        var wid5: Int;
        var var35: LevelMap;
        var var54: Bool;
        var var267: LevelMap;
        var var269: Int;
        var wid6: Int;
        var var272: Int;
        var var57: Bool;
        var var58: SpotFlags;
        var var277: Int;
        var var283: LevelMap;
        var wid7: Int;
        var var305: Bool;
        var wid8: Int;
        var var52: LevelMap;
        var var61: Bool;
        var var374: LevelMap;
        var var376: Int;
        var wid9: Int;
        var var379: Int;
        var var62: Bool;
        var var384: SpotFlags;
        var var388: Int;
        var var393: Bool;
        var var396: Int;
        var var397: Int;
        var var399: Int;
        var var401: Int;
        var var402: Bool;
        var var403: Int;
        var var404: Int;
        var var405: Int;
        var var406: Int;
        var var408: Int;
        var var412: Int;
        var var66: Int;
        var var67: Int;
        var var413: Bool;
        var var69: Int;
        var var416: LevelMap;
        var wid4: Int;
        var var435: Bool;
        var wid10: Int;
        var var449: LevelMap;
        var var75: Bool;
        var var503: LevelMap;
        var var505: Int;
        var wid11: Int;
        var var508: Int;
        var var77: Bool;
        var var513: SpotFlags;
        var var517: Int;
        var var523: Int;
        var var529: Int;
        var var532: LevelMap;
        var wid12: Int;
        var var554: Bool;
        var wid13: Int;
        var var568: LevelMap;
        var var623: Bool;
        var var625: LevelMap;
        var var627: Int;
        var wid14: Int;
        var var630: Int;
        var var633: Bool;
        var var636: SpotFlags;
        var var640: Int;
        var var646: Int;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var653: Int;
        var var78: ((Int, Int) -> Bool);
        var var659: Int;
        var var660: Int;
        var var662: Int;
        var var664: Int;
        var var665: Bool;
        var var666: Int;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var673: Int;
        var var677: Int;
        var var678: Int;
        var var679: Int;
        var var680: Bool;
        var var683: Int;
        var var687: Int;
        var var693: Int;
        var var697: Int;
        var var707: en.mob.Enforcer;
        var dir2: Int;
        var dir3: Float;
        var var710: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var715: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var aHitResult: HitResult;
        var e1Cx5: Int;
        var dir4: Int;
        var var736: Int;
        var var757: Int;
        var var769: Float;
        var var773: Float;
        var var779: Float;
        var pf2: Platform;
        var var788: Float;
        tool.OnionSkin.fromEntity(this, null, 15902208, 0.4);
        var res: HitResult = HitResult.Miss;
        var radius2: Float = inf.radius;
        var x: Int = this.cx + (Std.int(radius2) - 2) * this.dir;
        if (this._team == null) {
            e = null;
        } else {
            var var101: tool.Team = this._team;
            e = var101.opponentsIterator.reset(var101);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (atk.getTouchingAreaFor(e1) != null) {
                var var26: Entity = this;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var32 = false;
                } else {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var30 = this._level.map;
                    }
                    e1Cx = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var30.wid && e1Cy >= 0 && e1Cy < var30.hei) {
                        wid2 = var30.wid;
                        var33 = e1Cx + e1Cy * var30.wid;
                        var33 = var30.collisions[var33];
                        var33 = var33 & 1;
                        var32 = var33 != 0;
                    } else {
                        var32 = true;
                    }
                }
                if (var32) {
                    var122 = this;
                    e1Cx2 = e1.cx;
                    var125 = e1.cx - 1;
                    e1Cy2 = e1.cy;
                    sightCheckCase2 = var122.sightCheckCase(var125, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var128 = this;
                        e1Cx3 = e1.cx;
                        var131 = e1.cx + 1;
                        e1Cy3 = e1.cy;
                        var136 = var128.sightCheckCase(var131, e1.cy, false, null);
                    } else {
                        var136 = true;
                    }
                    var137 = var136;
                } else {
                    var138 = this;
                    cx3 = var138.cx;
                    cx2 = var138.cx;
                    var140 = this;
                    xr2 = var140.xr;
                    var146 = Std.int((cx2 + var140.xr) * 24.0 / 24.0);
                    var147 = this;
                    cy2 = var147.cy;
                    cy3 = var147.cy;
                    var150 = this;
                    yr2 = var150.yr;
                    var153 = (cy3 + var150.yr) * 24.0;
                    var154 = this;
                    hei2 = var154.hei;
                    var160 = Std.int((var153 - var154.hei * 0.5) / 24.0);
                    e1Cx4 = e1.cx;
                    e1Xr = e1.xr;
                    var33 = Std.int((e1Cx4 + e1.xr) * 24.0 / 24.0);
                    e1Cy4 = e1.cy;
                    e1Cy5 = e1.cy;
                    e1Yr = e1.yr;
                    var172 = (e1Cy5 + e1.yr) * 24.0;
                    e1Hei = e1.hei;
                    var178 = Std.int((var172 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var179 = var146;
                        var46 = var160;
                        var47 = var33;
                        var48 = var178;
                        if (var26._level == null) {
                            var181 = null;
                        } else {
                            var181 = var26._level.map;
                        }
                        if (var146 >= 0 && var146 < var181.wid && var160 >= 0 && var160 < var181.hei) {
                            if (var146 >= 0 && var146 < var181.wid && var160 >= 0 && var160 < var181.hei) {
                                wid3 = var181.wid;
                                var200 = var181.collisions[var146 + var160 * var181.wid] & 1 != 0;
                            } else {
                                var200 = true;
                            }
                            if (var200) {
                                wid5 = var181.wid;
                                if (var181.collisions[var146 + var160 * var181.wid] & 4 == 0) {
                                    if (false) {
                                        if (var26._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = var26._level.map;
                                        }
                                        if (var146 >= 0 && var146 < var35.wid && var160 >= 0 && var160 < var35.hei) {
                                            if (var35.collisions[var146 + var160 * var35.wid] & 8 != 0) {
                                                if (var146 < 0 || var146 >= var35.wid || var160 + 1 < 0 || var160 + 1 >= var35.hei || var35.collisions[var146 + (var160 + 1) * var35.wid] & 1 != 0) {
                                                    var54 = var146 >= 0 && var146 < var35.wid && var160 - 1 >= 0 && var160 - 1 < var35.hei && var35.collisions[var146 + (var160 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var54 = true;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                var54 = true;
                            }
                        } else {
                            if (false) {
                                if (var26._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = var26._level.map;
                                }
                                if (var146 >= 0 && var146 < var35.wid && var160 >= 0 && var160 < var35.hei) {
                                    if (var35.collisions[var146 + var160 * var35.wid] & 8 != 0) {
                                        if (var146 < 0 || var146 >= var35.wid || var160 + 1 < 0 || var160 + 1 >= var35.hei || var35.collisions[var146 + (var160 + 1) * var35.wid] & 1 != 0) {
                                            var54 = var146 >= 0 && var146 < var35.wid && var160 - 1 >= 0 && var160 - 1 < var35.hei && var35.collisions[var146 + (var160 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = false;
                            }
                        }
                        if (!var54) {
                            if (var26._level == null) {
                                var267 = null;
                            } else {
                                var267 = var26._level.map;
                            }
                            var269 = cast(null, Int);
                            wid6 = var267.wid;
                            var272 = var146 + var160 * var267.wid;
                            if (var272 >= var267.fastSpots.length) {
                                var57 = false;
                            } else {
                                var58 = var267.fastSpots[var272];
                                if (var58 != null) {
                                    if (var269 > 31) {
                                        var277 = var58.high;
                                    } else {
                                        var277 = var58.low;
                                    }
                                    var57 = var277 & 1 << var269 != 0;
                                } else {
                                    var57 = false;
                                }
                            }
                        } else {
                            var57 = true;
                        }
                        if (var57) {
                            if (var26._level == null) {
                                var283 = null;
                            } else {
                                var283 = var26._level.map;
                            }
                            if (var33 >= 0 && var33 < var283.wid && var178 >= 0 && var178 < var283.hei) {
                                if (var33 >= 0 && var33 < var283.wid && var178 >= 0 && var178 < var283.hei) {
                                    wid7 = var283.wid;
                                    var305 = var283.collisions[var33 + var178 * var283.wid] & 1 != 0;
                                } else {
                                    var305 = true;
                                }
                                if (var305) {
                                    wid8 = var283.wid;
                                    if (var283.collisions[var33 + var178 * var283.wid] & 4 == 0) {
                                        if (false) {
                                            if (var26._level == null) {
                                                var52 = null;
                                            } else {
                                                var52 = var26._level.map;
                                            }
                                            if (var33 >= 0 && var33 < var52.wid && var178 >= 0 && var178 < var52.hei) {
                                                if (var52.collisions[var33 + var178 * var52.wid] & 8 != 0) {
                                                    if (var33 < 0 || var33 >= var52.wid || var178 + 1 < 0 || var178 + 1 >= var52.hei || var52.collisions[var33 + (var178 + 1) * var52.wid] & 1 != 0) {
                                                        var61 = var33 >= 0 && var33 < var52.wid && var178 - 1 >= 0 && var178 - 1 < var52.hei && var52.collisions[var33 + (var178 - 1) * var52.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    var61 = true;
                                }
                            } else {
                                if (false) {
                                    if (var26._level == null) {
                                        var52 = null;
                                    } else {
                                        var52 = var26._level.map;
                                    }
                                    if (var33 >= 0 && var33 < var52.wid && var178 >= 0 && var178 < var52.hei) {
                                        if (var52.collisions[var33 + var178 * var52.wid] & 8 != 0) {
                                            if (var33 < 0 || var33 >= var52.wid || var178 + 1 < 0 || var178 + 1 >= var52.hei || var52.collisions[var33 + (var178 + 1) * var52.wid] & 1 != 0) {
                                                var61 = var33 >= 0 && var33 < var52.wid && var178 - 1 >= 0 && var178 - 1 < var52.hei && var52.collisions[var33 + (var178 - 1) * var52.wid] & 512 != 0;
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            }
                            if (!var61) {
                                if (var26._level == null) {
                                    var374 = null;
                                } else {
                                    var374 = var26._level.map;
                                }
                                var376 = cast(null, Int);
                                wid9 = var374.wid;
                                var379 = var33 + var178 * var374.wid;
                                if (var379 >= var374.fastSpots.length) {
                                    var62 = false;
                                } else {
                                    var384 = var374.fastSpots[var379];
                                    if (var384 != null) {
                                        if (var376 > 31) {
                                            var388 = var384.high;
                                        } else {
                                            var388 = var384.low;
                                        }
                                        var62 = var388 & 1 << var376 != 0;
                                    } else {
                                        var62 = false;
                                    }
                                }
                            } else {
                                var62 = true;
                            }
                            var393 = !var62;
                        } else {
                            var393 = true;
                        }
                        if (var393) {
                            var137 = false;
                        } else {
                            var396 = var178 - var160;
                            var397 = var33 - var146;
                            var399 = (var396 < 0 ? -var396 : var396);
                            var401 = (var397 < 0 ? -var397 : var397);
                            var402 = var399 > var401;
                            if (var399 > var401) {
                                var179 = var160;
                                var46 = var146;
                                var47 = var178;
                                var48 = var33;
                            }
                            if (var47 < var179) {
                                var403 = var179;
                                var179 = var47;
                                var47 = var403;
                                var404 = var46;
                                var46 = var48;
                                var48 = var404;
                            }
                            var405 = var47 - var179;
                            var406 = var48 - var46;
                            var408 = Math.floor((var48 - var46 < 0 ? -var406 : var406));
                            var412 = Math.floor(var405 / 2.0);
                            var66 = var46;
                            var67 = (var46 < var48 ? 1 : -1);
                            var413 = true;
                            if (var402) {
                                var69 = var47 + 1;
                                for (var414 in var179...var69) {
                                    if (var26._level == null) {
                                        var416 = null;
                                    } else {
                                        var416 = var26._level.map;
                                    }
                                    if (var66 >= 0 && var66 < var416.wid && var414 >= 0 && var414 < var416.hei) {
                                        if (var66 >= 0 && var66 < var416.wid && var414 >= 0 && var414 < var416.hei) {
                                            wid4 = var416.wid;
                                            var435 = var416.collisions[var66 + var414 * var416.wid] & 1 != 0;
                                        } else {
                                            var435 = true;
                                        }
                                        if (var435) {
                                            wid10 = var416.wid;
                                            if (var416.collisions[var66 + var414 * var416.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var26._level == null) {
                                                        var449 = null;
                                                    } else {
                                                        var449 = var26._level.map;
                                                    }
                                                    if (var66 >= 0 && var66 < var449.wid && var414 >= 0 && var414 < var449.hei) {
                                                        if (var449.collisions[var66 + var414 * var449.wid] & 8 != 0) {
                                                            if (var66 < 0 || var66 >= var449.wid || var414 + 1 < 0 || var414 + 1 >= var449.hei || var449.collisions[var66 + (var414 + 1) * var449.wid] & 1 != 0) {
                                                                var75 = var66 >= 0 && var66 < var449.wid && var414 - 1 >= 0 && var414 - 1 < var449.hei && var449.collisions[var66 + (var414 - 1) * var449.wid] & 512 != 0;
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
                                            if (var26._level == null) {
                                                var449 = null;
                                            } else {
                                                var449 = var26._level.map;
                                            }
                                            if (var66 >= 0 && var66 < var449.wid && var414 >= 0 && var414 < var449.hei) {
                                                if (var449.collisions[var66 + var414 * var449.wid] & 8 != 0) {
                                                    if (var66 < 0 || var66 >= var449.wid || var414 + 1 < 0 || var414 + 1 >= var449.hei || var449.collisions[var66 + (var414 + 1) * var449.wid] & 1 != 0) {
                                                        var75 = var66 >= 0 && var66 < var449.wid && var414 - 1 >= 0 && var414 - 1 < var449.hei && var449.collisions[var66 + (var414 - 1) * var449.wid] & 512 != 0;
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
                                    if (!var75) {
                                        if (var26._level == null) {
                                            var503 = null;
                                        } else {
                                            var503 = var26._level.map;
                                        }
                                        var505 = cast(null, Int);
                                        wid11 = var503.wid;
                                        var508 = var66 + var414 * var503.wid;
                                        if (var508 >= var503.fastSpots.length) {
                                            var77 = false;
                                        } else {
                                            var513 = var503.fastSpots[var508];
                                            if (var513 != null) {
                                                if (var505 > 31) {
                                                    var517 = var513.high;
                                                } else {
                                                    var517 = var513.low;
                                                }
                                                var77 = var517 & 1 << var505 != 0;
                                            } else {
                                                var77 = false;
                                            }
                                        }
                                    } else {
                                        var77 = true;
                                    }
                                    if (!var77) {
                                        var413 = false;
                                        break;
                                    }
                                    var523 = var412 - var408;
                                    var412 = var523;
                                    if (var523 < 0) {
                                        var66 += var67;
                                        var412 += var405;
                                    }
                                }
                            } else {
                                var529 = var47 + 1;
                                for (var530 in var179...var529) {
                                    if (var26._level == null) {
                                        var532 = null;
                                    } else {
                                        var532 = var26._level.map;
                                    }
                                    if (var530 >= 0 && var530 < var532.wid && var66 >= 0 && var66 < var532.hei) {
                                        if (var530 >= 0 && var530 < var532.wid && var66 >= 0 && var66 < var532.hei) {
                                            wid12 = var532.wid;
                                            var554 = var532.collisions[var530 + var66 * var532.wid] & 1 != 0;
                                        } else {
                                            var554 = true;
                                        }
                                        if (var554) {
                                            wid13 = var532.wid;
                                            if (var532.collisions[var530 + var66 * var532.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var26._level == null) {
                                                        var568 = null;
                                                    } else {
                                                        var568 = var26._level.map;
                                                    }
                                                    if (var530 >= 0 && var530 < var568.wid && var66 >= 0 && var66 < var568.hei) {
                                                        if (var568.collisions[var530 + var66 * var568.wid] & 8 != 0) {
                                                            if (var530 < 0 || var530 >= var568.wid || var66 + 1 < 0 || var66 + 1 >= var568.hei || var568.collisions[var530 + (var66 + 1) * var568.wid] & 1 != 0) {
                                                                var623 = var530 >= 0 && var530 < var568.wid && var66 - 1 >= 0 && var66 - 1 < var568.hei && var568.collisions[var530 + (var66 - 1) * var568.wid] & 512 != 0;
                                                            } else {
                                                                var623 = true;
                                                            }
                                                        } else {
                                                            var623 = false;
                                                        }
                                                    } else {
                                                        var623 = false;
                                                    }
                                                } else {
                                                    var623 = false;
                                                }
                                            } else {
                                                var623 = true;
                                            }
                                        } else {
                                            var623 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var26._level == null) {
                                                var568 = null;
                                            } else {
                                                var568 = var26._level.map;
                                            }
                                            if (var530 >= 0 && var530 < var568.wid && var66 >= 0 && var66 < var568.hei) {
                                                if (var568.collisions[var530 + var66 * var568.wid] & 8 != 0) {
                                                    if (var530 < 0 || var530 >= var568.wid || var66 + 1 < 0 || var66 + 1 >= var568.hei || var568.collisions[var530 + (var66 + 1) * var568.wid] & 1 != 0) {
                                                        var623 = var530 >= 0 && var530 < var568.wid && var66 - 1 >= 0 && var66 - 1 < var568.hei && var568.collisions[var530 + (var66 - 1) * var568.wid] & 512 != 0;
                                                    } else {
                                                        var623 = true;
                                                    }
                                                } else {
                                                    var623 = false;
                                                }
                                            } else {
                                                var623 = false;
                                            }
                                        } else {
                                            var623 = false;
                                        }
                                    }
                                    if (!var623) {
                                        if (var26._level == null) {
                                            var625 = null;
                                        } else {
                                            var625 = var26._level.map;
                                        }
                                        var627 = cast(null, Int);
                                        wid14 = var625.wid;
                                        var630 = var530 + var66 * var625.wid;
                                        if (var630 >= var625.fastSpots.length) {
                                            var633 = false;
                                        } else {
                                            var636 = var625.fastSpots[var630];
                                            if (var636 != null) {
                                                if (var627 > 31) {
                                                    var640 = var636.high;
                                                } else {
                                                    var640 = var636.low;
                                                }
                                                var633 = var640 & 1 << var627 != 0;
                                            } else {
                                                var633 = false;
                                            }
                                        }
                                    } else {
                                        var633 = true;
                                    }
                                    if (!var633) {
                                        var413 = false;
                                        break;
                                    }
                                    var646 = var412 - var408;
                                    var412 = var646;
                                    if (var646 < 0) {
                                        var66 += var67;
                                        var412 += var405;
                                    }
                                }
                            }
                            var137 = var413;
                        }
                    } else {
                        var650 = var146;
                        var651 = var160;
                        var652 = var33;
                        var653 = var178;
                        if (false) {
                            var78 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var78 = this.isPositionEmpty;
                        }
                        if (var78(var146, var160) && var78(var33, var178)) {
                            var659 = var178 - var160;
                            var660 = var33 - var146;
                            var662 = (var659 < 0 ? -var659 : var659);
                            var664 = (var660 < 0 ? -var660 : var660);
                            var665 = var662 > var664;
                            if (var662 > var664) {
                                var650 = var160;
                                var651 = var146;
                                var652 = var178;
                                var653 = var33;
                            }
                            if (var652 < var650) {
                                var666 = var650;
                                var650 = var652;
                                var652 = var666;
                                var667 = var651;
                                var651 = var653;
                                var653 = var667;
                            }
                            var668 = var652 - var650;
                            var669 = var653 - var651;
                            var673 = Math.floor((var653 - var651 < 0 ? -var669 : var669));
                            var677 = Math.floor(var668 / 2.0);
                            var678 = var651;
                            var679 = (var651 < var653 ? 1 : -1);
                            var680 = true;
                            if (var665) {
                                var683 = var652 + 1;
                                for (var684 in var650...var683) {
                                    if (!var78(var678, var684)) {
                                        var680 = false;
                                        break;
                                    }
                                    var687 = var677 - var673;
                                    var677 = var687;
                                    if (var687 < 0) {
                                        var678 += var679;
                                        var677 += var668;
                                    }
                                }
                            } else {
                                var693 = var652 + 1;
                                for (var694 in var650...var693) {
                                    if (!var78(var694, var678)) {
                                        var680 = false;
                                        break;
                                    }
                                    var697 = var677 - var673;
                                    var677 = var697;
                                    if (var697 < 0) {
                                        var678 += var679;
                                        var677 += var668;
                                    }
                                }
                            }
                            var137 = var680;
                        } else {
                            var137 = false;
                        }
                    }
                }
            } else {
                var137 = false;
            }
            if (var137) {
                var var702: en.mob.Enforcer = this;
                var var703: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                var power3: Dynamic = var703.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(var702, var703.power, null, e1);
                if (a.isSuccess()) {
                    var707 = this;
                    dir2 = var707.dir;
                    dir3 = var707.dir;
                    var710 = inf;
                    props2 = var710.props;
                    e1.bump(dir3 * cast(var710.props.bump, Float), 0.0, null);
                    var715 = inf;
                    props3 = var715.props;
                    e1.setAffectS(8, cast(var715.props.stunTime, Float), 0.0, null);
                }
                if (Std.is(e1, en.Hero)) {
                    aHitResult = a.hitResult;
                    res = a.hitResult;
                    if (res != HitResult.Miss) {
                        e1Cx5 = e1.cx;
                        dir4 = this.dir;
                        var33 = 2;
                        x = e1Cx5 - dir4 * 2;
                    }
                }
            }
        }
        if (this.get_pf() != null) {
            var var87: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            var dir5: Int = this.dir;
            if (dir5 == -1) {
                var736 = pf.left;
            } else {
                var736 = pf.left + pf.wid - 1;
            }
            x = var87(var736, x);
        }
        this.setPosCase(x, this.cy, null, null);
        if (res != HitResult.Block) {
            var var750: Float = this.dir * 0.4;
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var757 = (var750 > 0.0 ? 1 : -1);
                var769 = 0.5 + (this.dx + this.bdx + (var750 < 0.0 ? -var750 : var750)) * 5.0;
                if (this.get_pf() == null) {
                    var773 = 0.0;
                } else {
                    var779 = this.cx + this.xr;
                    if (var757 == -1) {
                        var33 = this.get_pf().left;
                    } else {
                        pf2 = this.get_pf();
                        var33 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var788 = var779 - var33;
                    var773 = (var788 < 0.0 ? -var788 : var788);
                }
                if (var769 < var773) {
                    this.bump(var750, 0.0, true);
                }
            }
        }
        this._level.fx.dash(this, this.dir, 7628951, -50);
        return;
    };
        initAtk("shieldedSlash", false, true, null);
        initAtk("shieldlessSlash1", false, false, "shieldlessSlash2");
        initAtk("shieldlessSlash2", true, false, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var12: Bool;
        var var53: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var95: Float;
        var var27: Bool;
        var var100: Null<Float>;
        var play2: AnimManager;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var184: Float;
        var var189: Int;
        var var198: Float;
        var var200: Float;
        var var204: Float;
        var var206: Int;
        var pf: Platform;
        var var213: Float;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var50: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(515899392)) {
                var12 = true;
            } else {
                var53 = Math.ffloor(var50 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(515899392);
                if (get2 == null || var53 >= get2.frames || !false) {
                    if (var53 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var53;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(515899392, var53);
                            cd2.fastCheck.set(515899392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (this.shielded) {
                if (this.affects[28].length <= 0) {
                    var95 = this.shieldHealth - a.finalMissedDmg;
                    this.shieldHealth = var95;
                    var27 = var95 <= 0.0;
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            if (var27) {
                this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_enforcer_shield_break.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
                var100 = 0.1;
                if (var100 == null) {
                    var100 = 0.35;
                }
                this._level.fx.customMask(2142719, cast(var100, Float), 0.04, 0.1, 0.15000000000000002, null);
                this._level.fx.wood((this.cx + this.xr) * 24.0 + 20.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 25, this.dir);
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.source.dir * 0.1, -0.3, null);
                }
                this.shielded = false;
                super.interruptSkills();
                super.removeAllAffects(96);
                super.lockAiS(0.5);
                play2 = this.spr.get_anim().play("hit", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.3;
                }
                cd3 = this.cd;
                get3 = cd3.fastCheck.get(1944059904);
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
                var184 = -this.dir * 0.5;
                if (this.life > 0 && !this.destroyed) {
                    var189 = (var184 > 0.0 ? 1 : -1);
                    var198 = 0.5 + (this.dx + this.bdx + (var184 < 0.0 ? -var184 : var184)) * 5.0;
                    if (super.get_pf() == null) {
                        var200 = 0.0;
                    } else {
                        var204 = this.cx + this.xr;
                        if (var189 == -1) {
                            var206 = super.get_pf().left;
                        } else {
                            pf = super.get_pf();
                            var206 = pf.left + pf.wid - 1 + 1;
                        }
                        var213 = var204 - var206;
                        var200 = (var213 < 0.0 ? -var213 : var213);
                    }
                    if (var198 < var200) {
                        super.bump(var184, 0.0, true);
                    }
                }
                super.setGlowColor(16347714, 14756869, null, null);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (this.shielded && super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
    }

    public override function getMoveSpeedMul(): Float {
        var var9: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (!this.shielded) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.maxSpeed;
        } else {
            var9 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float);
    }

    public override function postUpdate(): Void {
        var var13: Bool;
        var var29: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        super.postUpdate();
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.shielded) {
            var cd2: tool.Cooldown = this.cd;
            var var24: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1946157056)) {
                var13 = true;
            } else {
                var29 = Math.ffloor(var24 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1946157056);
                if (get2 == null || var29 >= get2.frames || !false) {
                    if (var29 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var29;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1946157056, var29);
                            cd2.fastCheck.set(1946157056, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var47 = !var13;
        } else {
            var47 = false;
        }
        if (var47) {
            this._level.fx.simpleSmoke(super.get_headX(), super.get_headY(), 1447446);
        }
    }

    public override function fixedUpdate(): Void {
        var var4: LevelMap;
        var var45: LevelMap;
        var cx2: Int;
        var var47: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var71: LevelMap;
        var var73: Int;
        var var74: Int;
        var var25: Bool;
        var var101: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var117: Bool;
        var var127: Bool;
        var var132: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var152: Bool;
        super.fixedUpdate();
        if (this.shielded) {
            if (this._level != null) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                if (var4 != null) {
                    if (this._level == null) {
                        var45 = null;
                    } else {
                        var45 = this._level.map;
                    }
                    cx2 = this.cx;
                    var47 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var45.wid || var47 < 0 || var47 >= var45.hei || var45.collisions[cx2 + var47 * var45.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var71 = null;
                                } else {
                                    var71 = this._level.map;
                                }
                                var73 = this.cx;
                                var74 = this.cy;
                                var19 = var73 >= 0 && var73 < var71.wid && var74 >= 0 && var74 < var71.hei && var71.collisions[var73 + var74 * var71.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var71 = null;
                            } else {
                                var71 = this._level.map;
                            }
                            var73 = this.cx;
                            var74 = this.cy;
                            var19 = var73 >= 0 && var73 < var71.wid && var74 >= 0 && var74 < var71.hei && var71.collisions[var73 + var74 * var71.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19 && !super.isUnconscious() && !super.moveBlocked() && (this.isHeroDirectAttacking() || this.isArrowIncoming() || this.isBarrelIncoming())) {
            var cd2: tool.Cooldown = this.cd;
            var var96: Float = 2.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1948254208)) {
                var25 = true;
            } else {
                var101 = Math.ffloor(var96 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1948254208);
                if (get2 == null || var101 >= get2.frames || !false) {
                    if (var101 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var101;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1948254208, var101);
                            cd2.fastCheck.set(1948254208, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var25 = false;
            }
            var117 = !var25;
        } else {
            var117 = false;
        }
        if (var117) {
            var cd3: tool.Cooldown = this.cd;
            var var123: Float = 0.6 * this.cd.baseFps;
            if (cd3.fastCheck.exists(1944059904)) {
                var127 = true;
            } else {
                var132 = Math.ffloor(var123 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(1944059904);
                if (get3 == null || var132 >= get3.frames || !false) {
                    if (var132 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var132;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1944059904, var132);
                            cd3.fastCheck.set(1944059904, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var127 = false;
            }
            var152 = !var127;
        } else {
            var152 = false;
        }
        if (var152) {
            this.stopEverything();
            super.lockAiS(1.0);
            var play2: AnimManager = this.spr.get_anim().play("hitSHIELD", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.0;
            }
            this.spr.setFrame(3);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "blocking") {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function isHeroDirectAttacking(): Bool {
        var var33: Bool;
        var var48: Int;
        var aTarget2: Entity;
        var var59: Float;
        var var61: Float;
        var var68: Float;
        var var81: Float;
        var var28: Bool;
        var var94: Float;
        var var96: Float;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var33 = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            var33 = true;
        }
        if (!var33 && Std.is(this.aTarget, en.Hero)) {
            var hero: en.Hero = (cast this.aTarget : en.Hero);
            if (!hero.isChargingSkill()) {
                return false;
            }
            for (weapon in hero.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.isCharging() && weapon.itemInf.group == 6) {
                    return false;
                }
            }
            var aTarget4: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget4 == null) {
                var48 = this.dir;
            } else {
                var48 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 == var48) {
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var59 = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        var61 = 99999.0;
                    } else {
                        var68 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        var61 = var68 * var68 + var81 * var81;
                    }
                    var59 = Math.sqrt(var61);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var28 = var59 <= cast(this._infos.props.near, Float);
            } else {
                var28 = false;
            }
            if (var28) {
                var94 = this.cy - this.aTarget.cy;
                var96 = (var94 < 0.0 ? -var94 : var94);
            } else {
                return false;
            }
            return var96 <= 2.0;
        }
        return false;
    }

    public function isArrowIncoming(): Bool {
        var dir2: Int;
        var var26: Int;
        var var44: Float;
        var var19: Bool;
        var var59: Float;
        var var22: Bool;
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            dir2 = this.dir;
            if (b == null) {
                var26 = this.dir;
            } else {
                var26 = ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 == var26) {
                var44 = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var19 = (var44 < 0.0 ? -var44 : var44) <= cast(this._infos.props.near, Float);
            } else {
                var19 = false;
            }
            if (var19) {
                var59 = b.cy + b.yr - (this.cy + this.yr);
                var22 = (var59 < 0.0 ? -var59 : var59) <= 2.0;
            } else {
                var22 = false;
            }
            if (var22) {
                return true;
            }
        }
        return false;
    }

    public function isBarrelIncoming(): Bool {
        var dir2: Int;
        var var26: Int;
        var var44: Float;
        var var19: Bool;
        var var59: Float;
        var var22: Bool;
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
            dir2 = this.dir;
            if (b == null) {
                var26 = this.dir;
            } else {
                var26 = ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 == var26) {
                var44 = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var19 = (var44 < 0.0 ? -var44 : var44) <= cast(this._infos.props.near, Float);
            } else {
                var19 = false;
            }
            if (var19) {
                var59 = b.cy + b.yr - (this.cy + this.yr);
                var22 = (var59 < 0.0 ? -var59 : var59) <= 4.0;
            } else {
                var22 = false;
            }
            if (var22 && b.dir == -this.dir && (b.bdx != 0.0 || b.dx != 0.0)) {
                return true;
            }
        }
        return false;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Enforcer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Enforcer.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.shielded ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var shieldHealth2: Float = this.shieldHealth;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), shieldHealth2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, shieldHealth2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shielded");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shieldHealth");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Enforcer.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shielded = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.shielded = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shieldHealth = float;
    }

    public static function __anon_27896(bump: __ClosureCtx_12948, this_: Entity): Void {
        var var14: Bool;
        var var10: LevelMap;
        var var97: Bool;
        var var141: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var143: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var229: LevelMap;
        var var231: Int;
        var var234: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var239: Int;
        var var245: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var336: LevelMap;
        var var338: Int;
        var var341: Int;
        var var46: Bool;
        var var346: SpotFlags;
        var var350: Int;
        var var355: Bool;
        var var358: Int;
        var var359: Int;
        var var361: Int;
        var var363: Int;
        var var364: Bool;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var370: Int;
        var var374: Int;
        var var50: Int;
        var var51: Int;
        var var375: Bool;
        var var53: Int;
        var var378: LevelMap;
        var wid2: Int;
        var var397: Bool;
        var wid3: Int;
        var var411: LevelMap;
        var var59: Bool;
        var var465: LevelMap;
        var var467: Int;
        var wid4: Int;
        var var470: Int;
        var var61: Bool;
        var var475: SpotFlags;
        var var479: Int;
        var var485: Int;
        var var491: Int;
        var var494: LevelMap;
        var wid5: Int;
        var var516: Bool;
        var wid6: Int;
        var var530: LevelMap;
        var var585: Bool;
        var var587: LevelMap;
        var var589: Int;
        var wid7: Int;
        var var592: Int;
        var var595: Bool;
        var var598: SpotFlags;
        var var602: Int;
        var var608: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var62: ((Int, Int) -> Bool);
        var var621: Int;
        var var622: Int;
        var var624: Int;
        var var626: Int;
        var var627: Bool;
        var var628: Int;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Bool;
        var var645: Int;
        var var649: Int;
        var var655: Int;
        var var659: Int;
        var var6: Entity = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; });
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if ((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; })._level == null) {
                var10 = null;
            } else {
                var10 = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; })._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var14 = this_Cx < 0 || this_Cx >= var10.wid || this_Cy < 0 || this_Cy >= var10.hei || var10.collisions[this_Cx + this_Cy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var97 = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).sightCheckCase(this_.cx - 1, this_.cy, false, null) || (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var106: Int = Std.int(((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).cx + (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).xr) * 24.0 / 24.0);
            var var120: Int = Std.int((((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).cy + (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).yr) * 24.0 - (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).hei * 0.5) / 24.0);
            var var129: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var140: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var141 = var106;
                var30 = var120;
                var31 = var129;
                var32 = var140;
                if (var6._level == null) {
                    var143 = null;
                } else {
                    var143 = var6._level.map;
                }
                if (var106 >= 0 && var106 < var143.wid && var120 >= 0 && var120 < var143.hei) {
                    if (var106 < 0 || var106 >= var143.wid || var120 < 0 || var120 >= var143.hei || var143.collisions[var106 + var120 * var143.wid] & 1 != 0 && var143.collisions[var106 + var120 * var143.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                                if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                    if (var106 < 0 || var106 >= var17.wid || var120 + 1 < 0 || var120 + 1 >= var17.hei || var17.collisions[var106 + (var120 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                            if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                if (var106 < 0 || var106 >= var17.wid || var120 + 1 < 0 || var120 + 1 >= var17.hei || var17.collisions[var106 + (var120 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var229 = null;
                    } else {
                        var229 = var6._level.map;
                    }
                    var231 = cast(null, Int);
                    var234 = var106 + var120 * var229.wid;
                    if (var234 >= var229.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var229.fastSpots[var234];
                        if (var42 != null) {
                            if (var231 > 31) {
                                var239 = var42.high;
                            } else {
                                var239 = var42.low;
                            }
                            var41 = var239 & 1 << var231 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var245 = null;
                    } else {
                        var245 = var6._level.map;
                    }
                    if (var129 >= 0 && var129 < var245.wid && var140 >= 0 && var140 < var245.hei) {
                        if (var129 < 0 || var129 >= var245.wid || var140 < 0 || var140 >= var245.hei || var245.collisions[var129 + var140 * var245.wid] & 1 != 0 && var245.collisions[var129 + var140 * var245.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                    if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                        if (var129 < 0 || var129 >= var36.wid || var140 + 1 < 0 || var140 + 1 >= var36.hei || var36.collisions[var129 + (var140 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                    if (var129 < 0 || var129 >= var36.wid || var140 + 1 < 0 || var140 + 1 >= var36.hei || var36.collisions[var129 + (var140 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var336 = null;
                        } else {
                            var336 = var6._level.map;
                        }
                        var338 = cast(null, Int);
                        var341 = var129 + var140 * var336.wid;
                        if (var341 >= var336.fastSpots.length) {
                            var46 = false;
                        } else {
                            var346 = var336.fastSpots[var341];
                            if (var346 != null) {
                                if (var338 > 31) {
                                    var350 = var346.high;
                                } else {
                                    var350 = var346.low;
                                }
                                var46 = var350 & 1 << var338 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var355 = !var46;
                } else {
                    var355 = true;
                }
                if (var355) {
                    var97 = false;
                } else {
                    var358 = var140 - var120;
                    var359 = var129 - var106;
                    var361 = (var358 < 0 ? -var358 : var358);
                    var363 = (var359 < 0 ? -var359 : var359);
                    var364 = var361 > var363;
                    if (var361 > var363) {
                        var141 = var120;
                        var30 = var106;
                        var31 = var140;
                        var32 = var129;
                    }
                    if (var31 < var141) {
                        var365 = var141;
                        var141 = var31;
                        var31 = var365;
                        var366 = var30;
                        var30 = var32;
                        var32 = var366;
                    }
                    var367 = var31 - var141;
                    var368 = var32 - var30;
                    var370 = Math.floor((var32 - var30 < 0 ? -var368 : var368));
                    var374 = Math.floor(var367 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var375 = true;
                    if (var364) {
                        var53 = var31 + 1;
                        for (var376 in var141...var53) {
                            if (var6._level == null) {
                                var378 = null;
                            } else {
                                var378 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                    wid2 = var378.wid;
                                    var397 = var378.collisions[var50 + var376 * var378.wid] & 1 != 0;
                                } else {
                                    var397 = true;
                                }
                                if (var397) {
                                    wid3 = var378.wid;
                                    if (var378.collisions[var50 + var376 * var378.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var411 = null;
                                            } else {
                                                var411 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var50 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var411 = null;
                                    } else {
                                        var411 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                        if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var50 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var465 = null;
                                } else {
                                    var465 = var6._level.map;
                                }
                                var467 = cast(null, Int);
                                wid4 = var465.wid;
                                var470 = var50 + var376 * var465.wid;
                                if (var470 >= var465.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var475 = var465.fastSpots[var470];
                                    if (var475 != null) {
                                        if (var467 > 31) {
                                            var479 = var475.high;
                                        } else {
                                            var479 = var475.low;
                                        }
                                        var61 = var479 & 1 << var467 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var375 = false;
                                break;
                            }
                            var485 = var374 - var370;
                            var374 = var485;
                            if (var485 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    } else {
                        var491 = var31 + 1;
                        for (var492 in var141...var491) {
                            if (var6._level == null) {
                                var494 = null;
                            } else {
                                var494 = var6._level.map;
                            }
                            if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                    wid5 = var494.wid;
                                    var516 = var494.collisions[var492 + var50 * var494.wid] & 1 != 0;
                                } else {
                                    var516 = true;
                                }
                                if (var516) {
                                    wid6 = var494.wid;
                                    if (var494.collisions[var492 + var50 * var494.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var530 = null;
                                            } else {
                                                var530 = var6._level.map;
                                            }
                                            if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                                if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                                    if (var492 < 0 || var492 >= var530.wid || var50 + 1 < 0 || var50 + 1 >= var530.hei || var530.collisions[var492 + (var50 + 1) * var530.wid] & 1 != 0) {
                                                        var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                                    } else {
                                                        var585 = true;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = true;
                                    }
                                } else {
                                    var585 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var530 = null;
                                    } else {
                                        var530 = var6._level.map;
                                    }
                                    if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                        if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                            if (var492 < 0 || var492 >= var530.wid || var50 + 1 < 0 || var50 + 1 >= var530.hei || var530.collisions[var492 + (var50 + 1) * var530.wid] & 1 != 0) {
                                                var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                            } else {
                                                var585 = true;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = false;
                                    }
                                } else {
                                    var585 = false;
                                }
                            }
                            if (!var585) {
                                if (var6._level == null) {
                                    var587 = null;
                                } else {
                                    var587 = var6._level.map;
                                }
                                var589 = cast(null, Int);
                                wid7 = var587.wid;
                                var592 = var492 + var50 * var587.wid;
                                if (var592 >= var587.fastSpots.length) {
                                    var595 = false;
                                } else {
                                    var598 = var587.fastSpots[var592];
                                    if (var598 != null) {
                                        if (var589 > 31) {
                                            var602 = var598.high;
                                        } else {
                                            var602 = var598.low;
                                        }
                                        var595 = var602 & 1 << var589 != 0;
                                    } else {
                                        var595 = false;
                                    }
                                }
                            } else {
                                var595 = true;
                            }
                            if (!var595) {
                                var375 = false;
                                break;
                            }
                            var608 = var374 - var370;
                            var374 = var608;
                            if (var608 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    }
                    var97 = var375;
                }
            } else {
                var612 = var106;
                var613 = var120;
                var614 = var129;
                var615 = var140;
                if (false) {
                    var62 = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).isPositionEmptyWithoutOneWay;
                } else {
                    var62 = (switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).isPositionEmpty;
                }
                if (var62(var106, var120) && var62(var129, var140)) {
                    var621 = var140 - var120;
                    var622 = var129 - var106;
                    var624 = (var621 < 0 ? -var621 : var621);
                    var626 = (var622 < 0 ? -var622 : var622);
                    var627 = var624 > var626;
                    if (var624 > var626) {
                        var612 = var120;
                        var613 = var106;
                        var614 = var140;
                        var615 = var129;
                    }
                    if (var614 < var612) {
                        var628 = var612;
                        var612 = var614;
                        var614 = var628;
                        var629 = var613;
                        var613 = var615;
                        var615 = var629;
                    }
                    var630 = var614 - var612;
                    var631 = var615 - var613;
                    var635 = Math.floor((var615 - var613 < 0 ? -var631 : var631));
                    var639 = Math.floor(var630 / 2.0);
                    var640 = var613;
                    var641 = (var613 < var615 ? 1 : -1);
                    var642 = true;
                    if (var627) {
                        var645 = var614 + 1;
                        for (var646 in var612...var645) {
                            if (!var62(var640, var646)) {
                                var642 = false;
                                break;
                            }
                            var649 = var639 - var635;
                            var639 = var649;
                            if (var649 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    } else {
                        var655 = var614 + 1;
                        for (var656 in var612...var655) {
                            if (!var62(var656, var640)) {
                                var642 = false;
                                break;
                            }
                            var659 = var639 - var635;
                            var639 = var659;
                            if (var659 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    }
                    var97 = var642;
                } else {
                    var97 = false;
                }
            }
        }
        if (!var97) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }), (switch (bump) { case __ClosureCtx_12948.Ctx(_, _, __param): __param; }).power, null, this_);
        if (a.isSuccess() && (switch (bump) { case __ClosureCtx_12948.Ctx(__param, _, _): __param; })) {
            this_.bump((switch (bump) { case __ClosureCtx_12948.Ctx(_, __param, _): __param; }).dir * cast((switch (bump) { case __ClosureCtx_12948.Ctx(_, _, __param): __param; }).props.bump, Float), 0.2, null);
        }
    }

    public static function __anon_27899(arg0: __ClosureCtx_12944): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12944.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).delayer.addS(null, function() {
        var var5: String;
        var anim: AnimManager = (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var5 = anim.stack[0].group;
        } else {
            var5 = null;
        }
        if (var5 == (switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).execAnim) {
            (switch (arg0) { case __ClosureCtx_12944.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkBIdle", null, null);
        }
    }, (switch (arg0) { case __ClosureCtx_12944.Ctx(_, __param, _): __param; }).lockAiAfter);
    }
}
