// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_14200;
class Stomper extends en.Mob {
    public static var __eclids: Array<Int> = [36422, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Stomper);

    public var stomp: tool.CPoint;
    public var stompTcx: Int;
    public var jumpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var useIdleA: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.useIdleA = true;
        super(lvl, x, y, "Stomper", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.setAffectResist(8, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Stomper {
        var e: en.mob.Stomper = new en.mob.Stomper(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get4: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get4, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/stomper0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var var8: Float;
        var var7: Bool;
        var get3: tool.Cooldown.CdInst;
        var var25: Float;
        if (this.cd.fastCheck.exists(1226833920)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(1226833920);
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
            var7 = var8 / this.cd.baseFps > 0.1;
        } else {
            var7 = false;
        }
        if (!var7) {
            if (this.cd.fastCheck.exists(73400320)) {
                get3 = this.cd.fastCheck.get(73400320);
                if (get3 == null) {
                    var25 = 0.0;
                } else {
                    var25 = get3.frames;
                }
            } else {
                return false;
            }
            return var25 / this.cd.baseFps >= 0.1;
        }
        return true;
    }, true, null);
        this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var get4: LevelMap;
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
                get4 = null;
            } else {
                get4 = this._level.map;
            }
            if (get4 != null) {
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
            return this.cd.fastCheck.exists(2086666240);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("jumpLoop", 11, null, function(): Bool {
        var get4: LevelMap;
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
                get4 = null;
            } else {
                get4 = this._level.map;
            }
            if (get4 != null) {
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
        var get4: LevelMap;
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
                get4 = null;
            } else {
                get4 = this._level.map;
            }
            if (get4 != null) {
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
        this.spr.get_anim().registerStateAnim("walk", 3, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idleB", 2, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return !this.useIdleA;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idleA", 1, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return this.useIdleA;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        this.spr.get_anim().registerTransition("jumpLoop", "idle", "jumpLoopIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.75;
        this.stomp = new tool.CPoint(0, 0);
        this.stompTcx = -1;
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2065694720);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2065694720, var21);
                        cd2.fastCheck.set(-2065694720, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var count: Array<Int> = [0];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var var2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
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
            return !this.cd.fastCheck.exists(1226833920);
        }
        return false;
    };
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.dynOnChargeStart = (__anon_28809).bind(__ClosureCtx_14200.Ctx(count, inf, atk, this));
        atk.dynOnAttackAnim = () -> {
        var var66: Float;
        var var72: Float;
        var var75: Int;
        var pf: Platform;
        var var83: Float;
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var var47: Float = cast(inf.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var72 = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var83 = var72 - var75;
                var66 = (var83 < 0.0 ? -var83 : var83);
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = (__anon_28811).bind(__ClosureCtx_14200.Ctx(count, inf, atk, this), _);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        this.jumpInf = inf1;
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        s.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnAttackAnim = __anon_28813;
        s.dynOnExecute = (inf) -> {
        var var9: Float;
        var d: Float;
        var cdInst: tool.Cooldown.CdInst;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (this.aTarget == null) {
            var9 = 999.0;
        } else {
            var var36: Int = this.cx - this.aTarget.cx;
            var9 = (var36 < 0 ? -var36 : var36) - 2;
        }
        if (propsDistance < var9) {
            d = propsDistance;
        } else {
            d = var9;
        }
        this.get_mvWalk().hJump(this.dir * d, cast(inf1.props.height, Float), cast(inf1.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        var var61: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || var61 >= get2.frames || !false) {
            if (var61 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var61;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var61);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().stopWithStateAnims();
        s.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 36422) : Array<en.mob.Stomper>)) {
            var1.push(var8);
        }
        return var1;
    };
    }

    public override function onLand(floors: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.3, 1.0);
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            super.getOldSkill("jump").playHitSfx(null, null, false, 0.0, null);
            var t: Float = this.jumpInf.lockAiAfter;
            var cd3: tool.Cooldown = this.cd;
            var var46: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-2063597568);
            if (get3 == null || var46 >= get3.frames || !false) {
                if (var46 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var46;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2063597568, var46);
                        cd3.fastCheck.set(-2063597568, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            super.lockAiS(t);
        }
    }

    public function getStompTcx(maxDist: Float): Int {
        var var5: Float;
        var var16: Int;
        var pf: Platform;
        var var25: Float;
        var cx2: Int = this.cx;
        var dir2: Int = this.dir;
        if (super.get_pf() == null) {
            var5 = 0.0;
        } else {
            var var14: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var16 = super.get_pf().left;
            } else {
                pf = super.get_pf();
                var16 = pf.left + pf.wid - 1 + 1;
            }
            var var23: Float = var14 - var16;
            var5 = (var23 < 0.0 ? -var23 : var23);
        }
        if (var5 < maxDist) {
            var25 = var5;
        } else {
            var25 = maxDist;
        }
        return cx2 + Std.int(var25 * this.dir);
    }

    public override function onTouch(e: Entity): Void {
        var eCd: tool.Cooldown;
        var var39: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (e.canBeHitBy(this) && super.isOpponent(e) && this.cd.fastCheck.exists(1226833920) && !e.cd.fastCheck.exists(-2061500416)) {
            if (e.affects[3].length <= 0 && !Std.is(e, en.Interactive)) {
                eCd = e.cd;
                var39 = Math.ffloor(cast(this.jumpInf.props.effectCD, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2061500416);
                if (get2 == null || var39 >= get2.frames || !false) {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2061500416, var39);
                            eCd.fastCheck.set(-2061500416, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                e.setAffectS(8, cast(this.jumpInf.props.stunTime, Float), 0.0, null);
                e.bump(this.dir * cast(this.jumpInf.props.bump, Float), -0.1, null);
            }
        }
    }

    public override function behaviourAi(): Void {
        var var9: LevelMap;
        var var85: LevelMap;
        var cx2: Int;
        var var88: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var111: LevelMap;
        var var113: Int;
        var var114: Int;
        var aTarget2: Entity;
        var var35: Bool;
        var var134: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var166: Bool;
        var var172: Int;
        var var178: Int;
        var var184: Int;
        var var190: Int;
        var var191: Int;
        var var192: Int;
        var var193: Int;
        var var43: Int;
        var var195: LevelMap;
        var var228: LevelMap;
        var var48: Bool;
        var var282: LevelMap;
        var var284: Int;
        var var287: Int;
        var var51: Bool;
        var var52: SpotFlags;
        var var292: Int;
        var var298: LevelMap;
        var var25: LevelMap;
        var var54: Bool;
        var var389: LevelMap;
        var var391: Int;
        var var394: Int;
        var var55: Bool;
        var var399: SpotFlags;
        var var403: Int;
        var var408: Bool;
        var var411: Int;
        var var412: Int;
        var var414: Int;
        var var416: Int;
        var var417: Bool;
        var var418: Int;
        var var419: Int;
        var var420: Int;
        var var421: Int;
        var var423: Int;
        var var427: Int;
        var var59: Int;
        var var60: Int;
        var var428: Bool;
        var var62: Int;
        var var431: LevelMap;
        var wid2: Int;
        var var450: Bool;
        var wid3: Int;
        var var464: LevelMap;
        var var68: Bool;
        var var518: LevelMap;
        var var520: Int;
        var wid4: Int;
        var var523: Int;
        var var70: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var528: SpotFlags;
        var var532: Int;
        var var538: Int;
        var var544: Int;
        var var547: LevelMap;
        var wid5: Int;
        var var569: Bool;
        var wid6: Int;
        var var583: LevelMap;
        var var638: Bool;
        var var640: LevelMap;
        var var642: Int;
        var wid7: Int;
        var var645: Int;
        var var648: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var651: SpotFlags;
        var var655: Int;
        var var661: Int;
        var var665: Int;
        var var666: Int;
        var var667: Int;
        var var668: Int;
        var var71: ((Int, Int) -> Bool);
        var var672: Int;
        var var673: Int;
        var var675: Int;
        var var677: Int;
        var var678: Bool;
        var var679: Int;
        var var680: Int;
        var var681: Int;
        var var682: Int;
        var var686: Int;
        var var690: Int;
        var var691: Int;
        var var692: Int;
        var var693: Bool;
        var var696: Int;
        var var700: Int;
        var var706: Int;
        var var710: Int;
        var aTarget3: Entity;
        var var716: Int;
        var var725: Float;
        var var22: Float;
        var var730: Int;
        var pf: Platform;
        var var40: Float;
        var var738: Float;
        var var741: Bool;
        var var751: Float;
        var var754: Bool;
        var var762: LevelMap;
        var var765: LevelMap;
        var cx4: Int;
        var var770: Int;
        var yr3: Float;
        var var790: LevelMap;
        var var822: Bool;
        var var802: LevelMap;
        var var804: Int;
        var var805: Int;
        var aTarget4: Entity;
        var var832: LevelMap;
        var var835: LevelMap;
        var cx5: Int;
        var var840: Int;
        var yr4: Float;
        var var860: LevelMap;
        var var894: Bool;
        var var874: LevelMap;
        var var876: Int;
        var var877: Int;
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            if (!super.hasSkillCharging()) {
                if (this._level != null) {
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    if (var9 != null) {
                        if (this._level == null) {
                            var85 = null;
                        } else {
                            var85 = this._level.map;
                        }
                        cx2 = this.cx;
                        var88 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var85.wid || var88 < 0 || var88 >= var85.hei || var85.collisions[cx2 + var88 * var85.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var13 = null;
                            } else {
                                var13 = this._level.map;
                            }
                            groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var23 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var111 = null;
                                    } else {
                                        var111 = this._level.map;
                                    }
                                    var113 = this.cx;
                                    var114 = this.cy;
                                    var23 = var113 >= 0 && var113 < var111.wid && var114 >= 0 && var114 < var111.hei && var111.collisions[var113 + var114 * var111.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var111 = null;
                                } else {
                                    var111 = this._level.map;
                                }
                                var113 = this.cx;
                                var114 = this.cy;
                                var23 = var113 >= 0 && var113 < var111.wid && var114 >= 0 && var114 < var111.hei && var111.collisions[var113 + var114 * var111.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
            if (var23 && this.queuedOldSkill == null && this.aTarget.get_pf() == super.get_pf()) {
                aTarget2 = this.aTarget;
                if (!Std.is(aTarget2, en.inter.Door) && !Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var35 = false;
                } else {
                    if (this._level == null) {
                        var134 = null;
                    } else {
                        var134 = this._level.map;
                    }
                    cx3 = aTarget2.cx;
                    cy2 = aTarget2.cy;
                    var35 = cx3 < 0 || cx3 >= var134.wid || cy2 < 0 || cy2 >= var134.hei || var134.collisions[cx3 + cy2 * var134.wid] & 1 != 0;
                }
                if (var35) {
                    var166 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, false, null) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, false, null);
                } else {
                    var172 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var178 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var184 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var190 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var191 = var172;
                        var192 = var178;
                        var193 = var184;
                        var43 = var190;
                        if (this._level == null) {
                            var195 = null;
                        } else {
                            var195 = this._level.map;
                        }
                        if (var172 >= 0 && var172 < var195.wid && var178 >= 0 && var178 < var195.hei) {
                            if (var172 < 0 || var172 >= var195.wid || var178 < 0 || var178 >= var195.hei || var195.collisions[var172 + var178 * var195.wid] & 1 != 0 && var195.collisions[var172 + var178 * var195.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var228 = null;
                                    } else {
                                        var228 = this._level.map;
                                    }
                                    if (var172 >= 0 && var172 < var228.wid && var178 >= 0 && var178 < var228.hei) {
                                        if (var228.collisions[var172 + var178 * var228.wid] & 8 != 0) {
                                            if (var172 < 0 || var172 >= var228.wid || var178 + 1 < 0 || var178 + 1 >= var228.hei || var228.collisions[var172 + (var178 + 1) * var228.wid] & 1 != 0) {
                                                var48 = var172 >= 0 && var172 < var228.wid && var178 - 1 >= 0 && var178 - 1 < var228.hei && var228.collisions[var172 + (var178 - 1) * var228.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var228 = null;
                                } else {
                                    var228 = this._level.map;
                                }
                                if (var172 >= 0 && var172 < var228.wid && var178 >= 0 && var178 < var228.hei) {
                                    if (var228.collisions[var172 + var178 * var228.wid] & 8 != 0) {
                                        if (var172 < 0 || var172 >= var228.wid || var178 + 1 < 0 || var178 + 1 >= var228.hei || var228.collisions[var172 + (var178 + 1) * var228.wid] & 1 != 0) {
                                            var48 = var172 >= 0 && var172 < var228.wid && var178 - 1 >= 0 && var178 - 1 < var228.hei && var228.collisions[var172 + (var178 - 1) * var228.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var282 = null;
                            } else {
                                var282 = this._level.map;
                            }
                            var284 = cast(null, Int);
                            var287 = var172 + var178 * var282.wid;
                            if (var287 >= var282.fastSpots.length) {
                                var51 = false;
                            } else {
                                var52 = var282.fastSpots[var287];
                                if (var52 != null) {
                                    if (var284 > 31) {
                                        var292 = var52.high;
                                    } else {
                                        var292 = var52.low;
                                    }
                                    var51 = var292 & 1 << var284 != 0;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            var51 = true;
                        }
                        if (var51) {
                            if (this._level == null) {
                                var298 = null;
                            } else {
                                var298 = this._level.map;
                            }
                            if (var184 >= 0 && var184 < var298.wid && var190 >= 0 && var190 < var298.hei) {
                                if (var184 < 0 || var184 >= var298.wid || var190 < 0 || var190 >= var298.hei || var298.collisions[var184 + var190 * var298.wid] & 1 != 0 && var298.collisions[var184 + var190 * var298.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var25 = null;
                                        } else {
                                            var25 = this._level.map;
                                        }
                                        if (var184 >= 0 && var184 < var25.wid && var190 >= 0 && var190 < var25.hei) {
                                            if (var25.collisions[var184 + var190 * var25.wid] & 8 != 0) {
                                                if (var184 < 0 || var184 >= var25.wid || var190 + 1 < 0 || var190 + 1 >= var25.hei || var25.collisions[var184 + (var190 + 1) * var25.wid] & 1 != 0) {
                                                    var54 = var184 >= 0 && var184 < var25.wid && var190 - 1 >= 0 && var190 - 1 < var25.hei && var25.collisions[var184 + (var190 - 1) * var25.wid] & 512 != 0;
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
                                if (false) {
                                    if (this._level == null) {
                                        var25 = null;
                                    } else {
                                        var25 = this._level.map;
                                    }
                                    if (var184 >= 0 && var184 < var25.wid && var190 >= 0 && var190 < var25.hei) {
                                        if (var25.collisions[var184 + var190 * var25.wid] & 8 != 0) {
                                            if (var184 < 0 || var184 >= var25.wid || var190 + 1 < 0 || var190 + 1 >= var25.hei || var25.collisions[var184 + (var190 + 1) * var25.wid] & 1 != 0) {
                                                var54 = var184 >= 0 && var184 < var25.wid && var190 - 1 >= 0 && var190 - 1 < var25.hei && var25.collisions[var184 + (var190 - 1) * var25.wid] & 512 != 0;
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
                                if (this._level == null) {
                                    var389 = null;
                                } else {
                                    var389 = this._level.map;
                                }
                                var391 = cast(null, Int);
                                var394 = var184 + var190 * var389.wid;
                                if (var394 >= var389.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var399 = var389.fastSpots[var394];
                                    if (var399 != null) {
                                        if (var391 > 31) {
                                            var403 = var399.high;
                                        } else {
                                            var403 = var399.low;
                                        }
                                        var55 = var403 & 1 << var391 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var408 = !var55;
                        } else {
                            var408 = true;
                        }
                        if (var408) {
                            var166 = false;
                        } else {
                            var411 = var190 - var178;
                            var412 = var184 - var172;
                            var414 = (var411 < 0 ? -var411 : var411);
                            var416 = (var412 < 0 ? -var412 : var412);
                            var417 = var414 > var416;
                            if (var414 > var416) {
                                var191 = var178;
                                var192 = var172;
                                var193 = var190;
                                var43 = var184;
                            }
                            if (var193 < var191) {
                                var418 = var191;
                                var191 = var193;
                                var193 = var418;
                                var419 = var192;
                                var192 = var43;
                                var43 = var419;
                            }
                            var420 = var193 - var191;
                            var421 = var43 - var192;
                            var423 = Math.floor((var43 - var192 < 0 ? -var421 : var421));
                            var427 = Math.floor(var420 / 2.0);
                            var59 = var192;
                            var60 = (var192 < var43 ? 1 : -1);
                            var428 = true;
                            if (var417) {
                                var62 = var193 + 1;
                                for (var429 in var191...var62) {
                                    if (this._level == null) {
                                        var431 = null;
                                    } else {
                                        var431 = this._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var431.wid && var429 >= 0 && var429 < var431.hei) {
                                        if (var59 >= 0 && var59 < var431.wid && var429 >= 0 && var429 < var431.hei) {
                                            wid2 = var431.wid;
                                            var450 = var431.collisions[var59 + var429 * var431.wid] & 1 != 0;
                                        } else {
                                            var450 = true;
                                        }
                                        if (var450) {
                                            wid3 = var431.wid;
                                            if (var431.collisions[var59 + var429 * var431.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var464 = null;
                                                    } else {
                                                        var464 = this._level.map;
                                                    }
                                                    if (var59 >= 0 && var59 < var464.wid && var429 >= 0 && var429 < var464.hei) {
                                                        if (var464.collisions[var59 + var429 * var464.wid] & 8 != 0) {
                                                            if (var59 < 0 || var59 >= var464.wid || var429 + 1 < 0 || var429 + 1 >= var464.hei || var464.collisions[var59 + (var429 + 1) * var464.wid] & 1 != 0) {
                                                                var68 = var59 >= 0 && var59 < var464.wid && var429 - 1 >= 0 && var429 - 1 < var464.hei && var464.collisions[var59 + (var429 - 1) * var464.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var464 = null;
                                            } else {
                                                var464 = this._level.map;
                                            }
                                            if (var59 >= 0 && var59 < var464.wid && var429 >= 0 && var429 < var464.hei) {
                                                if (var464.collisions[var59 + var429 * var464.wid] & 8 != 0) {
                                                    if (var59 < 0 || var59 >= var464.wid || var429 + 1 < 0 || var429 + 1 >= var464.hei || var464.collisions[var59 + (var429 + 1) * var464.wid] & 1 != 0) {
                                                        var68 = var59 >= 0 && var59 < var464.wid && var429 - 1 >= 0 && var429 - 1 < var464.hei && var464.collisions[var59 + (var429 - 1) * var464.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    if (!var68) {
                                        if (this._level == null) {
                                            var518 = null;
                                        } else {
                                            var518 = this._level.map;
                                        }
                                        var520 = cast(null, Int);
                                        wid4 = var518.wid;
                                        var523 = var59 + var429 * var518.wid;
                                        if (var523 >= var518.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            fastSpots2 = cast var518.fastSpots;
                                            var528 = var518.fastSpots[var523];
                                            if (var528 != null) {
                                                if (var520 > 31) {
                                                    var532 = var528.high;
                                                } else {
                                                    var532 = var528.low;
                                                }
                                                var70 = var532 & 1 << var520 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var428 = false;
                                        break;
                                    }
                                    var538 = var427 - var423;
                                    var427 = var538;
                                    if (var538 < 0) {
                                        var59 += var60;
                                        var427 += var420;
                                    }
                                }
                            } else {
                                var544 = var193 + 1;
                                for (var545 in var191...var544) {
                                    if (this._level == null) {
                                        var547 = null;
                                    } else {
                                        var547 = this._level.map;
                                    }
                                    if (var545 >= 0 && var545 < var547.wid && var59 >= 0 && var59 < var547.hei) {
                                        if (var545 >= 0 && var545 < var547.wid && var59 >= 0 && var59 < var547.hei) {
                                            wid5 = var547.wid;
                                            var569 = var547.collisions[var545 + var59 * var547.wid] & 1 != 0;
                                        } else {
                                            var569 = true;
                                        }
                                        if (var569) {
                                            wid6 = var547.wid;
                                            if (var547.collisions[var545 + var59 * var547.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var583 = null;
                                                    } else {
                                                        var583 = this._level.map;
                                                    }
                                                    if (var545 >= 0 && var545 < var583.wid && var59 >= 0 && var59 < var583.hei) {
                                                        if (var583.collisions[var545 + var59 * var583.wid] & 8 != 0) {
                                                            if (var545 < 0 || var545 >= var583.wid || var59 + 1 < 0 || var59 + 1 >= var583.hei || var583.collisions[var545 + (var59 + 1) * var583.wid] & 1 != 0) {
                                                                var638 = var545 >= 0 && var545 < var583.wid && var59 - 1 >= 0 && var59 - 1 < var583.hei && var583.collisions[var545 + (var59 - 1) * var583.wid] & 512 != 0;
                                                            } else {
                                                                var638 = true;
                                                            }
                                                        } else {
                                                            var638 = false;
                                                        }
                                                    } else {
                                                        var638 = false;
                                                    }
                                                } else {
                                                    var638 = false;
                                                }
                                            } else {
                                                var638 = true;
                                            }
                                        } else {
                                            var638 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var583 = null;
                                            } else {
                                                var583 = this._level.map;
                                            }
                                            if (var545 >= 0 && var545 < var583.wid && var59 >= 0 && var59 < var583.hei) {
                                                if (var583.collisions[var545 + var59 * var583.wid] & 8 != 0) {
                                                    if (var545 < 0 || var545 >= var583.wid || var59 + 1 < 0 || var59 + 1 >= var583.hei || var583.collisions[var545 + (var59 + 1) * var583.wid] & 1 != 0) {
                                                        var638 = var545 >= 0 && var545 < var583.wid && var59 - 1 >= 0 && var59 - 1 < var583.hei && var583.collisions[var545 + (var59 - 1) * var583.wid] & 512 != 0;
                                                    } else {
                                                        var638 = true;
                                                    }
                                                } else {
                                                    var638 = false;
                                                }
                                            } else {
                                                var638 = false;
                                            }
                                        } else {
                                            var638 = false;
                                        }
                                    }
                                    if (!var638) {
                                        if (this._level == null) {
                                            var640 = null;
                                        } else {
                                            var640 = this._level.map;
                                        }
                                        var642 = cast(null, Int);
                                        wid7 = var640.wid;
                                        var645 = var545 + var59 * var640.wid;
                                        if (var645 >= var640.fastSpots.length) {
                                            var648 = false;
                                        } else {
                                            fastSpots3 = cast var640.fastSpots;
                                            var651 = var640.fastSpots[var645];
                                            if (var651 != null) {
                                                if (var642 > 31) {
                                                    var655 = var651.high;
                                                } else {
                                                    var655 = var651.low;
                                                }
                                                var648 = var655 & 1 << var642 != 0;
                                            } else {
                                                var648 = false;
                                            }
                                        }
                                    } else {
                                        var648 = true;
                                    }
                                    if (!var648) {
                                        var428 = false;
                                        break;
                                    }
                                    var661 = var427 - var423;
                                    var427 = var661;
                                    if (var661 < 0) {
                                        var59 += var60;
                                        var427 += var420;
                                    }
                                }
                            }
                            var166 = var428;
                        }
                    } else {
                        var665 = var172;
                        var666 = var178;
                        var667 = var184;
                        var668 = var190;
                        if (false) {
                            var71 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var71 = this.isPositionEmpty;
                        }
                        if (var71(var172, var178) && var71(var184, var190)) {
                            var672 = var190 - var178;
                            var673 = var184 - var172;
                            var675 = (var672 < 0 ? -var672 : var672);
                            var677 = (var673 < 0 ? -var673 : var673);
                            var678 = var675 > var677;
                            if (var675 > var677) {
                                var665 = var178;
                                var666 = var172;
                                var667 = var190;
                                var668 = var184;
                            }
                            if (var667 < var665) {
                                var679 = var665;
                                var665 = var667;
                                var667 = var679;
                                var680 = var666;
                                var666 = var668;
                                var668 = var680;
                            }
                            var681 = var667 - var665;
                            var682 = var668 - var666;
                            var686 = Math.floor((var668 - var666 < 0 ? -var682 : var682));
                            var690 = Math.floor(var681 / 2.0);
                            var691 = var666;
                            var692 = (var666 < var668 ? 1 : -1);
                            var693 = true;
                            if (var678) {
                                var696 = var667 + 1;
                                for (var697 in var665...var696) {
                                    if (!var71(var691, var697)) {
                                        var693 = false;
                                        break;
                                    }
                                    var700 = var690 - var686;
                                    var690 = var700;
                                    if (var700 < 0) {
                                        var691 += var692;
                                        var690 += var681;
                                    }
                                }
                            } else {
                                var706 = var667 + 1;
                                for (var707 in var665...var706) {
                                    if (!var71(var707, var691)) {
                                        var693 = false;
                                        break;
                                    }
                                    var710 = var690 - var686;
                                    var690 = var710;
                                    if (var710 < 0) {
                                        var691 += var692;
                                        var690 += var681;
                                    }
                                }
                            }
                            var166 = var693;
                        } else {
                            var166 = false;
                        }
                    }
                }
            } else {
                var166 = false;
            }
            if (var166) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var716 = this.dir;
                } else {
                    var716 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var725 = 0.0;
                } else {
                    var22 = this.cx + this.xr;
                    if (var716 == -1) {
                        var730 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var730 = pf.left + pf.wid - 1 + 1;
                    }
                    var40 = var730;
                    var738 = var22 - var40;
                    var40 = (var22 - var40 < 0.0 ? -var738 : var738);
                    var725 = var40;
                }
                var741 = var725 > 1.0;
            } else {
                var741 = false;
            }
            if (var741 && super.lookAtDelayed(this.aTarget)) {
                var751 = this.cx + this.xr - (this.aTarget.cx + this.aTarget.xr);
                var754 = (var751 < 0.0 ? -var751 : var751) >= cast(this.jumpInf.props.triggerDistance, Float);
            } else {
                var754 = false;
            }
            if (var754 && super.getOldSkill("jump").isReady()) {
                super.getOldSkill("jump").prepare(null);
            } else {
                if (this._level != null) {
                    if (this._level == null) {
                        var762 = null;
                    } else {
                        var762 = this._level.map;
                    }
                    if (var762 != null) {
                        if (this._level == null) {
                            var765 = null;
                        } else {
                            var765 = this._level.map;
                        }
                        cx4 = this.cx;
                        var770 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var765.wid || var770 < 0 || var770 >= var765.hei || var765.collisions[cx4 + var770 * var765.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var790 = null;
                            } else {
                                var790 = this._level.map;
                            }
                            var22 = var790.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var22 && this.dy == 0.0) {
                                var822 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var802 = null;
                                    } else {
                                        var802 = this._level.map;
                                    }
                                    var804 = this.cx;
                                    var805 = this.cy;
                                    var822 = var804 >= 0 && var804 < var802.wid && var805 >= 0 && var805 < var802.hei && var802.collisions[var804 + var805 * var802.wid] & 512 != 0;
                                } else {
                                    var822 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var802 = null;
                                } else {
                                    var802 = this._level.map;
                                }
                                var804 = this.cx;
                                var805 = this.cy;
                                var822 = var804 >= 0 && var804 < var802.wid && var805 >= 0 && var805 < var802.hei && var802.collisions[var804 + var805 * var802.wid] & 512 != 0;
                            } else {
                                var822 = false;
                            }
                        }
                    } else {
                        var822 = false;
                    }
                } else {
                    var822 = false;
                }
                if (var822) {
                    this.move.stop();
                    if (!super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                        aTarget4 = this.aTarget;
                        if (aTarget4._level != null) {
                            if (aTarget4._level == null) {
                                var832 = null;
                            } else {
                                var832 = aTarget4._level.map;
                            }
                            if (var832 != null) {
                                if (aTarget4._level == null) {
                                    var835 = null;
                                } else {
                                    var835 = aTarget4._level.map;
                                }
                                cx5 = aTarget4.cx;
                                var840 = aTarget4.cy + 1;
                                if (cx5 < 0 || cx5 >= var835.wid || var840 < 0 || var840 >= var835.hei || var835.collisions[cx5 + var840 * var835.wid] & 1 != 0) {
                                    yr4 = aTarget4.yr;
                                    if (aTarget4._level == null) {
                                        var860 = null;
                                    } else {
                                        var860 = aTarget4._level.map;
                                    }
                                    var40 = var860.getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr);
                                    if (yr4 >= var40 && aTarget4.dy == 0.0) {
                                        var894 = true;
                                    } else {
                                        if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                            if (aTarget4._level == null) {
                                                var874 = null;
                                            } else {
                                                var874 = aTarget4._level.map;
                                            }
                                            var876 = aTarget4.cx;
                                            var877 = aTarget4.cy;
                                            var894 = var876 >= 0 && var876 < var874.wid && var877 >= 0 && var877 < var874.hei && var874.collisions[var876 + var877 * var874.wid] & 512 != 0;
                                        } else {
                                            var894 = false;
                                        }
                                    }
                                } else {
                                    if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                        if (aTarget4._level == null) {
                                            var874 = null;
                                        } else {
                                            var874 = aTarget4._level.map;
                                        }
                                        var876 = aTarget4.cx;
                                        var877 = aTarget4.cy;
                                        var894 = var876 >= 0 && var876 < var874.wid && var877 >= 0 && var877 < var874.hei && var874.collisions[var876 + var877 * var874.wid] & 512 != 0;
                                    } else {
                                        var894 = false;
                                    }
                                }
                            } else {
                                var894 = false;
                            }
                        } else {
                            var894 = false;
                        }
                    } else {
                        var894 = false;
                    }
                    if (var894 && this.aTarget.get_pf() != super.get_pf()) {
                        this.teleJump.prepare(null);
                    }
                }
            }
        } else {
            this.behaviour_platformPatrol();
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (!this.cd.fastCheck.exists(-2067791872)) {
            super.behaviour_platformPatrol();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        var var14: LevelMap;
        var var64: LevelMap;
        var cx2: Int;
        var var67: Int;
        var yr2: Float;
        var var18: LevelMap;
        var groundYr: Float;
        var var27: Bool;
        var var92: LevelMap;
        var var94: Int;
        var var95: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var151: Float;
        var cdInst2: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var215: tool.Team;
        var e1: Entity;
        var var236: Float;
        var var48: Bool;
        var a: tool.atk.AttackData;
        var e1Cd: tool.Cooldown;
        var var264: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var stomp2: tool.CPoint;
        var cx3: Int;
        var var288: Int;
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        super.fixedUpdate();
        if (this.aTarget == null) {
            if (this._level != null) {
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                if (var14 != null) {
                    if (this._level == null) {
                        var64 = null;
                    } else {
                        var64 = this._level.map;
                    }
                    cx2 = this.cx;
                    var67 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var64.wid || var67 < 0 || var67 >= var64.hei || var64.collisions[cx2 + var67 * var64.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var18 = null;
                        } else {
                            var18 = this._level.map;
                        }
                        groundYr = var18.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var27 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var92 = null;
                                } else {
                                    var92 = this._level.map;
                                }
                                var94 = this.cx;
                                var95 = this.cy;
                                var27 = var94 >= 0 && var94 < var92.wid && var95 >= 0 && var95 < var92.hei && var92.collisions[var94 + var95 * var92.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var92 = null;
                            } else {
                                var92 = this._level.map;
                            }
                            var94 = this.cx;
                            var95 = this.cy;
                            var27 = var94 >= 0 && var94 < var92.wid && var95 >= 0 && var95 < var92.hei && var92.collisions[var94 + var95 * var92.wid] & 512 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
        } else {
            var27 = false;
        }
        if (var27 && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(-2059403264)) {
            var cd3: tool.Cooldown = this.cd;
            var var126: Float = Math.ffloor((2.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-2067791872);
            if (get3 == null || var126 >= get3.frames || !false) {
                if (var126 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var126;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2067791872, var126);
                        cd3.fastCheck.set(-2067791872, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(-2067791872);
            if (get4 == null) {
                var151 = 0.0;
            } else {
                var151 = get4.frames;
            }
            var var166: Float = Math.ffloor((var151 / this.cd.baseFps + (4.0 + Math.random() * 4.0)) * cd5.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(-2059403264);
            if (get5 == null || var166 >= get5.frames || !false) {
                if (var166 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var166;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-2059403264, var166);
                        cd4.fastCheck.set(-2059403264, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            this.move.stop();
            this.useIdleA = Std.random(2) == 0;
        }
        if (this.stompTcx != -1) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
            var oldSkill: OldSkill = super.getOldSkill("cc");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            var i: Int = 0;
            var propsMove: Int = Std.int(cast(inf.props.move, Float));
            while (i < propsMove) {
                i++;
                this._level.fx.heavyIceStomp((this.stomp.cx + 0.5) * 24.0, (this.stomp.cy + 1) * 24, 8445153, 11133661);
                if (this._team == null) {
                    e = null;
                } else {
                    var215 = this._team;
                    e = var215.opponentsIterator.reset(var215);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        var236 = (this.stomp.cx + 0.5) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        var48 = (var236 < 0.0 ? -var236 : var236) <= 36.0;
                    } else {
                        var48 = false;
                    }
                    if (var48 && e1.cy == this.stomp.cy && !e1.cd.fastCheck.exists(-2057306112)) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e1);
                        e1Cd = e1.cd;
                        var264 = Math.ffloor(cast(inf.props.effectCD, Float) * (1.0 / atk.getCastSpeed()) * e1.cd.baseFps * 1000.0) / 1000.0;
                        get6 = e1Cd.fastCheck.get(-2057306112);
                        if (get6 != null && var264 < get6.frames && false) {
                            continue;
                        }
                        if (var264 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                e1Cd.cdList.remove(get6);
                                get6.frames = 0.0;
                                e1Cd.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var264;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-2057306112, var264);
                                e1Cd.fastCheck.set(-2057306112, cdInst3);
                                e1Cd.cdList.push(cdInst3);
                            }
                        }
                    }
                }
                stomp2 = this.stomp;
                cx3 = stomp2.cx;
                var288 = (this.stompTcx < this.stomp.cx ? -1 : 1);
                stomp2.cx = cx3 + var288;
                if (this.stomp.cx == this.stompTcx) {
                    this.stompTcx = -1;
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Stomper.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Stomper.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.stomp);
        var stompTcx2: Int = this.stompTcx;
        if (stompTcx2 >= 0 && stompTcx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = stompTcx2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), stompTcx2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.jumpData);
        var var39: Int = (this.useIdleA ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var39;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("stomp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("stompTcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("useIdleA");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Stomper.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.useIdleA = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.stomp = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var17: Int = input2.get(inPos2);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompTcx = var17;
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.useIdleA = input3.get(inPos3) != 0;
    }

    public static function __anon_28809(count: __ClosureCtx_14200): Void {
        var var29: LevelMap;
        var var95: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var propsMove2: Float;
        var var98: en.mob.Stomper;
        var var99: pr.Level;
        var fx2: Fx;
        var var103: Int;
        var var104: en.mob.Stomper;
        var dir2: Int;
        if ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).data == null) {
            var var4: Array<Int> = (switch (count) { case __ClosureCtx_14200.Ctx(__param, _, _, _): __param; });
            var4[0] = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.count, Int);
        } else {
            var var11: en.mob.Stomper = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            var var52: Int = (var11.dir * -1 >= 0 ? 1 : -1);
            if (var11.onDirChange != null && var11.dir != var52) {
                var11.onDirChange(var52);
            }
            var11.dir = var52;
        }
        var loop2: AnimManager = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var tcx: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getStompTcx(cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.distance, Float));
        if ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level == null) {
            var29 = null;
        } else {
            var29 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.map;
        }
        var y: Int = var29.getGroundY((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx, (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cy);
        var d: Float = (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).charge;
        var propsMove: Float = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.move, Float);
        var var92: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove) - tcx;
        var dist: Int = (var92 < 0 ? -var92 : var92);
        for (dx in 0...dist) {
            var95 = (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; });
            props2 = var95.props;
            propsMove2 = cast(var95.props.move, Float);
            var98 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            var99 = var98._level;
            fx2 = var98._level.fx;
            var103 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove2);
            var104 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            dir2 = var104.dir;
            fx2.groundAreaAnnounce((var103 + dx * var104.dir + 0.5) * 24.0, (y + 1) * 24, 8445153, dx / (dist - 1), (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).charge);
        }
    }

    public static function __anon_28811(count: __ClosureCtx_14200, inf: Float): Void {
        var var16: LevelMap;
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.viewport.shakeS(0.2, 0.5, 1.0);
        var stomp2: tool.CPoint = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).stomp;
        var propsMove: Float = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.move, Float);
        var var32: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove);
        if ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level == null) {
            var16 = null;
        } else {
            var16 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.map;
        }
        var groundY: Int = var16.getGroundY((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx, (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cy);
        stomp2.cx = var32;
        stomp2.cy = groundY;
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).stompTcx = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getStompTcx(cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.distance, Float));
        var var18: Array<Int> = (switch (count) { case __ClosureCtx_14200.Ctx(__param, _, _, _): __param; });
        var var53: Int = var18[0] - 1;
        var18[0] = var53;
        if (var53 > 0) {
            (switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).resetCoolDown();
            var oldSkill: OldSkill = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getOldSkill("cc");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var var60: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).queueAttack(var60, false, 1);
        }
    }

    public static function __anon_28813(): Void {
    }
}
