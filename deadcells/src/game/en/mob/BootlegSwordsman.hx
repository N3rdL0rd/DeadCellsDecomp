// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.__ClosureCtx_12588;
class BootlegSwordsman extends en.mob.BootlegBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BootlegSwordsman);
    public static var __eclids: Array<Int> = [25270, 16926, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegSwordsman", dmgTier, lifeTier, reveal);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegSwordsman {
        var e: en.mob.BootlegSwordsman = new en.mob.BootlegSwordsman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_isRunning(): Bool {
        return this.cd.fastCheck.exists(199229440);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedSword.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden, true, null);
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
        this.spr.get_anim().registerStateAnim("rollEnd", 4, 0.6, function(): Bool {
        var get2: LevelMap;
        var var34: LevelMap;
        var arg0Cx: Int;
        var var36: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var59: LevelMap;
        var var61: Int;
        var var62: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var34 = null;
                } else {
                    var34 = this._level.map;
                }
                arg0Cx = this.cx;
                var36 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var34.wid || var36 < 0 || var36 >= var34.hei || var34.collisions[arg0Cx + var36 * var34.wid] & 1 != 0) {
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
                                var59 = null;
                            } else {
                                var59 = this._level.map;
                            }
                            var61 = this.cx;
                            var62 = this.cy;
                            var18 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var59 = null;
                        } else {
                            var59 = this._level.map;
                        }
                        var61 = this.cx;
                        var62 = this.cy;
                        var18 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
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
            if (this.affects[3].length > 0) {
                return this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
            }
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("rolling", 3, null, function(): Bool {
        var var7: Array<Dynamic>;
        if (this.isWalking()) {
            var7 = this.affects[3];
        } else {
            return false;
        }
        return var7.length > 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("bootlegRun", 2, null, function(): Bool {
        if (this.isWalking()) {
            return this.get_isRunning();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("rollEnd", "run", "rollRun", 0.75, null, null);
        this.spr.get_anim().registerTransition("rolling", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var initMeleeAttack: ((String, String, String) -> tool.skill.OldMobSkill) = function(name: String, fxName: String, queueAttackName: String): tool.skill.OldMobSkill {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos(name);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.fxStartFrame = Std.int(cast(inf.props.delay, Float));
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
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
        this.spr.get_anim().stopOnLastFrame();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
        };
        atk.dynOnFxFrame = () -> {
        var fx2: Fx = this._level.fx;
        var var16: Float = cast(inf.chargeAnimSpd, Float) * atk.getCastSpeed();
        fx2.playWeaponFx(this, fxName, var16, null, null, null);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        if (queueAttackName != null) {
            var oldSkill: OldSkill = this.getOldSkill(queueAttackName);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + queueAttackName;
            }
            var var8: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var8, false, 1);
        }
        return;
        };
        atk.dynOnTouchEntity = (__anon_27622).bind(__ClosureCtx_12588.Ctx(this, inf), _);
        return atk;
    };
        var swordAttackA: tool.skill.OldMobSkill = initMeleeAttack("swordAttackA", "fxSaberA", "swordAttackB");
        swordAttackA.canUse = () -> this.cd.fastCheck.exists(1893728256);
        var swordAttackB: tool.skill.OldMobSkill = initMeleeAttack("swordAttackB", "fxSaberB", null);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("roll");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 2.0, null, null, null);
        atk.dynOnChargeComplete = () -> {
        var var7: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var hero2: Entity = pr.Game.ME.hero;
        var heroDir: Int = pr.Game.ME.hero.dir;
        if (hero2 == null) {
            var7 = this.dir;
        } else {
            var var43: Float = this.cx + this.xr;
            var7 = ((hero2.cx + hero2.xr) * 24.0 < var43 * 24.0 ? -1 : 1);
        }
        if (heroDir == var7) {
            atk.interrupt();
            var cd2: tool.Cooldown = this.cd;
            var var60: Float = Math.ffloor(0.01 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(595591168);
            if (get2 == null || var60 >= get2.frames || !false) {
                if (var60 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var60;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(595591168, var60);
                        cd2.fastCheck.set(595591168, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor(cast(this.getOldSkillInfos("swordAttackA").props.duration, Float) * cd4.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1893728256);
            if (get3 == null || var86 >= get3.frames || !false) {
                if (var86 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var86;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1893728256, var86);
                        cd3.fastCheck.set(1893728256, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.queueAttack(swordAttackA, true, 0);
            return;
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        var cd5: tool.Cooldown = this.cd;
        var var144: Float = Math.ffloor(cast(inf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd5.fastCheck.get(595591168);
        if (get4 == null || var144 >= get4.frames || !false) {
            if (var144 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd5.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd5.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var144;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(595591168, var144);
                    cd5.fastCheck.set(595591168, cdInst3);
                    cd5.cdList.push(cdInst3);
                }
            }
        }
        this.lockAiS(cast(inf.props.duration, Float));
        this.setAffectS(3, cast(inf.props.duration, Float), 0.0, null);
        this.disableRepellingForS(cast(inf.props.duration, Float), true);
        this.bump(cast(inf.props.speed, Float) * this.dir, 0.0, null);
        this.queueAttack(swordAttackA, true, 0);
        var cd6: tool.Cooldown = this.cd;
        var cd7: tool.Cooldown = this.cd;
        var var215: Float = Math.ffloor(cast(this.getOldSkillInfos("swordAttackA").props.duration, Float) * cd7.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = cd6.fastCheck.get(1893728256);
        if (get5 == null || var215 >= get5.frames || !false) {
            if (var215 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd6.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd6.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var215;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(1893728256, var215);
                    cd6.fastCheck.set(1893728256, cdInst4);
                    cd6.cdList.push(cdInst4);
                }
            }
        }
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var var6: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd.fastCheck.exists(595591168)) {
            var6 = super.getOldSkillInfos("roll").props.speed;
        } else {
            if (this.get_isRunning()) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var6 = this._infos.props.speed;
            } else {
                var6 = cast 1;
            }
        }
        return moveSpeedMul * cast(var6, Float);
    }

    public override function fixedUpdate(): Void {
        var var26: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            var26 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            var26 = false;
        }
        if (var26) {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (this.aTarget != null && this.queuedOldSkill == null) {
            var cd2: tool.Cooldown = this.cd;
            var var33: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(199229440);
            if (get2 == null || var33 >= get2.frames || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(199229440, var33);
                        cd2.fastCheck.set(199229440, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.BootlegSwordsman.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegSwordsman.__eclids;
    }

    public static function __anon_27622(arg0: __ClosureCtx_12588, inf: Entity): Void {
        tool.atk.AttackUtils.createFromMobAndHit((switch (arg0) { case __ClosureCtx_12588.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_12588.Ctx(_, __param): __param; }).power, null, inf);
    }
}
