// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12511;
class BoneThrower extends en.Mob {
    public static var __eclids: Array<Int> = [20121, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BoneThrower);

    public var fleeDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.fleeDir = 1;
        super(lvl, x, y, "BoneThrower", dmgTier, lifeTier);
        this.disableDeathSplatter = true;
        this.hei = 67.19999999999999;
        this.radius = 24.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BoneThrower {
        var e: en.mob.BoneThrower = new en.mob.BoneThrower(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function seeThroughOneWays(e: Entity): Bool {
        return true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BoneThrower.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BoneThrower0_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var33: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var33;
        spr2.posChanged = true;
        spr2.scaleY = var33;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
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
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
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
        return !var18;
    }, true, null);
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
        this.spr.get_anim().registerStateAnim("walkBack", 1, cast 3, function(): Bool {
        var get2: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[arg0Cx + var30 * var28.wid] & 1 != 0) {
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
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return this.cd.fastCheck.exists(1723858944);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
        var get2: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[arg0Cx + var30 * var28.wid] & 1 != 0) {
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
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return !this.cd.fastCheck.exists(1723858944);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var maxRange: Int = Std.int(cast 11);
        var var4: Array<Int> = ([] : Array<Int>);
        var var7: Array<Int> = ([] : Array<Int>);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var7[0] = -1;
        var4[0] = -1;
        var tLocked: Array<Dynamic> = [false];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ThrowBone");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 8.0, cast 2, true);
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
        return var18 && this.aTarget != null;
    };
        atk.dynOnChargeStart = () -> {
        this._level.fx.attackAnnounce(this);
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        var var44: Array<Dynamic> = tLocked;
        var44[0] = false;
        var var53: Int = Std.int(this.aTarget.get_headX() / 24.0);
        var var59: Int = Std.int(this.aTarget.get_headY() / 24.0) + 1;
        var var25: Array<Int> = var7;
        var25[0] = var53;
        var var63: Array<Int> = var4;
        var63[0] = var59;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (__anon_27569).bind(__ClosureCtx_12511.Ctx(tLocked, atk, this, var7, var4), _);
        atk.dynOnAnnounce = () -> tLocked[0] = true;
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var dir3: Int;
        var dir4: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var ang: Float = 0.0;
        var spd: Float = 1.3;
        var distXToHero: Float = Math.abs(this.aTarget.cx - this.cx);
        if (distXToHero <= 6.5) {
            var dir2: Int = this.dir;
            if (dir2 == 1) {
                ang = 1.555 * Math.PI;
            } else {
                ang = 1.444 * Math.PI;
            }
        } else {
            if (distXToHero <= 9.3) {
                dir3 = this.dir;
                if (dir3 == 1) {
                    ang = 1.583 * Math.PI;
                } else {
                    ang = 1.416 * Math.PI;
                }
            } else {
                spd = 1.3;
                dir4 = this.dir;
                if (dir4 == 1) {
                    ang = 1.611 * Math.PI;
                } else {
                    ang = 1.389 * Math.PI;
                }
            }
        }
        var b: en.bu.BoneThrowerBullet = new en.bu.BoneThrowerBullet(this, a, ang, spd);
        b.init();
        b.maxDist = cast(inf.props.distance, Float) * 24.0;
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnExecute = (inf) -> {
        var var14: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var96: Int;
        s.playReleaseSfx(null, null, false, 0.0, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var14 = this.dir;
        } else {
            var var37: Float = this.cx + this.xr;
            var14 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var37 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast(inf1.props.distance, Float);
        mvWalk.hJump(-var14 * propsDistance, 0.5, 0.75, false);
        var cd2: tool.Cooldown = this.cd;
        var var62: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(562036736);
        if (get2 == null || var62 >= get2.frames || !false) {
            if (var62 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var62;
                } else {
                    cdInst = new tool.Cooldown.CdInst(562036736, var62);
                    cd2.fastCheck.set(562036736, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        var aTarget3: Entity = this.aTarget;
        if (aTarget3 == null) {
            var96 = this.dir;
        } else {
            var var102: Float = this.cx + this.xr;
            var96 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var102 * 24.0 ? -1 : 1);
        }
        var var111: Int = (var96 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var111) {
            this.onDirChange(var111);
        }
        this.dir = var111;
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1723858944);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 22.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function inDetectArea(e: Entity): Bool {
        var oldSkill: OldSkill;
        var var9: Room;
        var var11: LevelMap;
        var var23: Room;
        var var25: LevelMap;
        var var14: Room;
        var var31: LevelMap;
        var var36: Room;
        var var38: LevelMap;
        var var43: Room;
        var var45: LevelMap;
        if (!super.inDetectArea(e)) {
            oldSkill = super.getOldSkill("ThrowBone");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ThrowBone";
            }
        } else {
            return true;
        }
        if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) != null) {
            if (e._level == null) {
                var9 = null;
            } else {
                if (e._level == null) {
                    var11 = null;
                } else {
                    var11 = e._level.map;
                }
                var9 = var11.getRoomAt(e.cx, e.cy);
            }
        } else {
            return false;
        }
        if (var9 != null) {
            if (e._level == null) {
                var23 = null;
            } else {
                if (e._level == null) {
                    var25 = null;
                } else {
                    var25 = e._level.map;
                }
                var23 = var25.getRoomAt(e.cx, e.cy);
            }
        } else {
            return false;
        }
        if (this._level == null) {
            var14 = null;
        } else {
            if (this._level == null) {
                var31 = null;
            } else {
                var31 = this._level.map;
            }
            var14 = var31.getRoomAt(this.cx, this.cy);
        }
        if (var23 != var14) {
            if (e._level == null) {
                var36 = null;
            } else {
                if (e._level == null) {
                    var38 = null;
                } else {
                    var38 = e._level.map;
                }
                var36 = var38.getRoomAt(e.cx, e.cy);
            }
        } else {
            return true;
        }
        if (this._level == null) {
            var43 = null;
        } else {
            if (this._level == null) {
                var45 = null;
            } else {
                var45 = this._level.map;
            }
            var43 = var45.getRoomAt(this.cx, this.cy);
        }
        return var36.isConnected(var43);
    }

    public override function behaviourAi(): Void {
        var var48: Float;
        var var49: Float;
        var var56: Float;
        var var69: Float;
        var oldSkill: OldSkill;
        var var77: Bool;
        var var86: Float;
        var aTarget6: Entity;
        var var91: Float;
        var var93: Float;
        var var103: Float;
        var var116: Float;
        var aTarget2: Entity;
        var var122: Float;
        var var124: Float;
        var var134: Float;
        var var148: Float;
        var var36: Bool;
        var aTarget7: Entity;
        var var155: Float;
        var var157: Float;
        var var167: Float;
        var var182: Float;
        var aTarget3: Entity;
        var var187: Int;
        var var202: Float;
        var var206: Float;
        var var209: Int;
        var pf2: Platform;
        var var217: Float;
        var aTarget8: Entity;
        var var229: Float;
        var var231: Float;
        var var241: Float;
        var var255: Float;
        var aTarget4: Entity;
        var var262: Int;
        var var277: Float;
        var var281: Float;
        var var284: Int;
        var pf3: Platform;
        var var293: Float;
        var move2: tool.AutoMove;
        var pf4: Platform;
        var aTarget9: Entity;
        var var308: Int;
        var var322: Int;
        var pf: Platform;
        var aTargetCx: Int;
        var pf5: Platform;
        var var344: Bool;
        var aTargetCx2: Int;
        var var370: Entity;
        var var371: Int;
        var var386: Float;
        var var390: Float;
        var var393: Int;
        var var394: Platform;
        var var402: Float;
        var var406: tool.AutoMove;
        var var407: Platform;
        var var408: Entity;
        var var409: Int;
        var var423: Int;
        if (super.get_pf() == null) {
            return;
        }
        var exists2: Bool = this.cd.fastCheck.exists(1723858944);
        (cast this.move : tool.mv.MobWalk).reverseWalk = exists2;
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var safeDist: Float = (cast 11) * 0.65;
            var jumpDist: Float = (cast 11) * 0.27;
            var aTarget5: Entity = this.aTarget;
            if (aTarget5 == null) {
                var48 = 99999.0;
            } else {
                if (aTarget5 == null) {
                    var49 = 99999.0;
                } else {
                    var56 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                    var69 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                    var49 = var56 * var56 + var69 * var69;
                }
                var48 = Math.sqrt(var49);
            }
            if (var48 >= safeDist) {
                oldSkill = super.getOldSkill("ThrowBone");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "ThrowBone";
                }
                var77 = Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null;
            } else {
                var77 = false;
            }
            if (var77 && !this.cd.fastCheck.exists(1723858944)) {
                this.move.stop();
            } else {
                var86 = this.cy - this.aTarget.cy;
                if (safeDist >= (var86 < 0.0 ? -var86 : var86)) {
                    aTarget6 = this.aTarget;
                    if (aTarget6 == null) {
                        var91 = 99999.0;
                    } else {
                        if (aTarget6 == null) {
                            var93 = 99999.0;
                        } else {
                            var103 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                            var93 = var103 * var103 + var116 * var116;
                        }
                        var91 = Math.sqrt(var93);
                    }
                    if (var91 < safeDist) {
                        aTarget2 = this.aTarget;
                        if (aTarget2 == null) {
                            var122 = 99999.0;
                        } else {
                            if (aTarget2 == null) {
                                var124 = 99999.0;
                            } else {
                                var134 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                var148 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                                var124 = var134 * var134 + var148 * var148;
                            }
                            var122 = Math.sqrt(var124);
                        }
                        var36 = var122 > jumpDist;
                    } else {
                        var36 = false;
                    }
                    if (var36) {
                        this.runAwayFromTarget();
                    } else {
                        aTarget7 = this.aTarget;
                        if (aTarget7 == null) {
                            var155 = 99999.0;
                        } else {
                            if (aTarget7 == null) {
                                var157 = 99999.0;
                            } else {
                                var167 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                                var182 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei);
                                var157 = var167 * var167 + var182 * var182;
                            }
                            var155 = Math.sqrt(var157);
                        }
                        if (var155 < jumpDist) {
                            aTarget3 = this.aTarget;
                            if (aTarget3 == null) {
                                var187 = this.dir;
                            } else {
                                var187 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var202 = 0.0;
                            } else {
                                var206 = this.cx + this.xr;
                                if (-var187 == -1) {
                                    var209 = super.get_pf().left;
                                } else {
                                    pf2 = super.get_pf();
                                    var209 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var217 = var206 - var209;
                                var202 = (var217 < 0.0 ? -var217 : var217);
                            }
                            if (var202 >= 2.0 && super.getOldSkill("jump").isReady()) {
                                super.getOldSkill("jump").prepare(null);
                            }
                        } else {
                            aTarget8 = this.aTarget;
                            if (aTarget8 == null) {
                                var229 = 99999.0;
                            } else {
                                if (aTarget8 == null) {
                                    var231 = 99999.0;
                                } else {
                                    var241 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                                    var255 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                                    var231 = var241 * var241 + var255 * var255;
                                }
                                var229 = Math.sqrt(var231);
                            }
                            if ((cast 11) < var229) {
                                aTarget4 = this.aTarget;
                                if (aTarget4 == null) {
                                    var262 = this.dir;
                                } else {
                                    var262 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (super.get_pf() == null) {
                                    var277 = 0.0;
                                } else {
                                    var281 = this.cx + this.xr;
                                    if (var262 == -1) {
                                        var284 = super.get_pf().left;
                                    } else {
                                        pf3 = super.get_pf();
                                        var284 = pf3.left + pf3.wid - 1 + 1;
                                    }
                                    var293 = var281 - var284;
                                    var277 = (var293 < 0.0 ? -var293 : var293);
                                }
                                if (var277 <= 1.0) {
                                    super.lookAtDelayed(this.aTarget);
                                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                                } else {
                                    move2 = this.move;
                                    pf4 = super.get_pf();
                                    aTarget9 = this.aTarget;
                                    if (aTarget9 == null) {
                                        var308 = this.dir;
                                    } else {
                                        var308 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                    }
                                    if (var308 == -1) {
                                        var322 = pf4.left;
                                    } else {
                                        var322 = pf4.left + pf4.wid - 1;
                                    }
                                    pf = super.get_pf();
                                    move2.goto(var322, pf.walkY);
                                }
                            }
                        }
                    }
                } else {
                    if (this.cx + 3 < this.aTarget.cx) {
                        aTargetCx = this.aTarget.cx;
                        pf5 = super.get_pf();
                        var344 = aTargetCx < pf5.left + pf5.wid - 1 + 3;
                    } else {
                        var344 = false;
                    }
                    if (var344) {
                        this.move.goto(this.aTarget.cx - 1, this.cy);
                    } else {
                        if (this.aTarget.cx < this.cx - 3) {
                            aTargetCx2 = this.aTarget.cx;
                            if (super.get_pf().left - 3 < aTargetCx2) {
                                this.move.goto(this.aTarget.cx + 1, this.cy);
                            } else {
                                var370 = this.aTarget;
                                if (var370 == null) {
                                    var371 = this.dir;
                                } else {
                                    var371 = ((var370.cx + var370.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (super.get_pf() == null) {
                                    var386 = 0.0;
                                } else {
                                    var390 = this.cx + this.xr;
                                    if (var371 == -1) {
                                        var393 = super.get_pf().left;
                                    } else {
                                        var394 = super.get_pf();
                                        var393 = var394.left + var394.wid - 1 + 1;
                                    }
                                    var402 = var390 - var393;
                                    var386 = (var402 < 0.0 ? -var402 : var402);
                                }
                                if (var386 > 1.0) {
                                    var406 = this.move;
                                    var407 = super.get_pf();
                                    var408 = this.aTarget;
                                    if (var408 == null) {
                                        var409 = this.dir;
                                    } else {
                                        var409 = ((var408.cx + var408.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                    }
                                    if (var409 == -1) {
                                        var423 = var407.left;
                                    } else {
                                        var423 = var407.left + var407.wid - 1;
                                    }
                                    var406.goto(var423, this.cy);
                                } else {
                                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                                }
                            }
                        } else {
                            var370 = this.aTarget;
                            if (var370 == null) {
                                var371 = this.dir;
                            } else {
                                var371 = ((var370.cx + var370.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var386 = 0.0;
                            } else {
                                var390 = this.cx + this.xr;
                                if (var371 == -1) {
                                    var393 = super.get_pf().left;
                                } else {
                                    var394 = super.get_pf();
                                    var393 = var394.left + var394.wid - 1 + 1;
                                }
                                var402 = var390 - var393;
                                var386 = (var402 < 0.0 ? -var402 : var402);
                            }
                            if (var386 > 1.0) {
                                var406 = this.move;
                                var407 = super.get_pf();
                                var408 = this.aTarget;
                                if (var408 == null) {
                                    var409 = this.dir;
                                } else {
                                    var409 = ((var408.cx + var408.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var409 == -1) {
                                    var423 = var407.left;
                                } else {
                                    var423 = var407.left + var407.wid - 1;
                                }
                                var406.goto(var423, this.cy);
                            } else {
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var14: hl.Bytes = new hl.Bytes(8);
        var14.setI32(0 << 2, cast(flesh12, Int));
        var14.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var14, 2), (this.sprScaleX + this.sprScaleY) * 0.5 / 1.7, 1.7, false, 25, false, "bodyPartBone", null);
        return bodyPartArray;
    }

    public override function setDirDelayed(d: Int): Bool {
        var var11: Int;
        if (this.cd.fastCheck.exists(1723858944) && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var11 = this.dir;
            } else {
                var11 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            d = var11;
        }
        return super.setDirDelayed(d);
    }

    public function runAwayFromTarget(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var43: Int;
        var move2: tool.AutoMove;
        var pf: Platform;
        if (super.get_pf() == null || this.aTarget == null || this.cd.fastCheck.exists(1723858944)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1723858944);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1723858944, var25);
                    cd2.fastCheck.set(1723858944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.delayedVolte = null;
        if (this.delayedVolte == null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var43 = this.dir;
            } else {
                var43 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.setDirDelayed(var43);
            if (this.dir == 1) {
                this.move.goto(super.get_pf().left + this.pfEndMinDist, super.get_pf().walkY);
            } else {
                move2 = this.move;
                pf = super.get_pf();
                move2.goto(pf.left + pf.wid - 1 - this.pfEndMinDist, super.get_pf().walkY);
            }
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BoneThrower.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BoneThrower.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.fleeDir = 1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_27569(tLocked: __ClosureCtx_12511, atk: Float): Void {
        var var6: Bool = (switch (tLocked) { case __ClosureCtx_12511.Ctx(__param, _, _, _, _): __param; })[0];
        if (!var6 && (switch (tLocked) { case __ClosureCtx_12511.Ctx(_, __param, _, _, _): __param; }).getTouchingAreaFor((switch (tLocked) { case __ClosureCtx_12511.Ctx(_, _, __param, _, _): __param; }).aTarget) != null) {
            var var23: Int = Std.int((switch (tLocked) { case __ClosureCtx_12511.Ctx(_, _, __param, _, _): __param; }).aTarget.get_headX() / 24.0);
            var var29: Int = Std.int((switch (tLocked) { case __ClosureCtx_12511.Ctx(_, _, __param, _, _): __param; }).aTarget.get_headY() / 24.0) + 1;
            var var17: Array<Int> = (switch (tLocked) { case __ClosureCtx_12511.Ctx(_, _, _, __param, _): __param; });
            var17[0] = var23;
            var var33: Array<Int> = (switch (tLocked) { case __ClosureCtx_12511.Ctx(_, _, _, _, __param): __param; });
            var33[0] = var29;
        }
    }
}
