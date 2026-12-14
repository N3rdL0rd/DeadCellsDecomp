// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

enum __ClosureCtx_13717 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Runner);
}

class Runner extends en.Mob {
    public static var __eclids: Array<Int> = [42414, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Runner);

    public var tcx: Int;
    public var tcy: Int;
    public var pfHistory: Array<Platform>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Runner", dmgTier, lifeTier);
        this.tcx = this.tcy = -1;
        this.radius = 15.600000000000001;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Runner {
        var e: en.mob.Runner = new en.mob.Runner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        var var2: Array<Platform> = ([] : Array<Platform>);
        var2[2] = cast null;
        this.pfHistory = var2;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/heroTracker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/heroTracker_n.png", hxd.res.Image) : hxd.res.Image)));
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
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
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
        return var21 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked() && this.aTarget != null;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, 0.6, function(): Bool {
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
        var var21: Bool;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var29: Array<String> = ["idle", "walk"];
        var var93: Null<Float> = 0.5;
        if (var93 == null) {
            var93 = 1.0;
        }
        var var98_src = ["land"];
        for (var98 in var98_src) {
            for (var102 in var29) {
                anim.registerTransition(var98, var102, "rise", var93, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var123: Array<String> = ["idle", "run"];
        var var127_src = ["stun"];
        for (var127 in var127_src) {
            for (var133 in var123) {
                anim2.registerTransition(var127, var133, "stunIdle", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(3.5, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = (__anon_28466).bind(__ClosureCtx_13717.Ctx(atk, this));
        atk.dynOnChargeComplete = (__anon_28467).bind(__ClosureCtx_13717.Ctx(atk, this));
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.canUse = () -> !this.moveBlocked();
        atk1.dynOnChargeStart = () -> atk1.playChargeSfx(null, null, false, 0.0, null);
        atk1.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16745984);
        atk1.dynOnChargeComplete = () -> {
        var var55: Int;
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
        var tcx2: Int = this.tcx;
        if (this.cx < tcx2) {
            var55 = 1;
        } else {
            var tcx3: Int = this.tcx;
            if (tcx3 < this.cx) {
                var55 = -1;
            } else {
                var55 = this.dir;
            }
        }
        var var62: Int = (var55 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var62) {
            this.onDirChange(var62);
        }
        this.dir = var62;
        this.setPosCase(this.tcx, this.tcy, null, null);
        this.interruptRunningEliteSkills();
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (!s.isReady() || super.aiLocked() || super.isUnconscious()) {
            return false;
        }
        this.tcx = x;
        this.tcy = y;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        if (source == this.aTarget) {
            loss *= 0.15;
        }
        super.reduceThreat(source, loss);
    }

    public function getPlatformAge(x: Int, y: Int): Int {
        var var16: Platform;
        var var11: Bool;
        var pfHistoryLength: Int = this.pfHistory.length;
        for (i in 0...pfHistoryLength) {
            if (this.pfHistory[i] != null) {
                var16 = this.pfHistory[i];
                var11 = x >= var16.left && var16.left + var16.wid - 1 >= x && y >= var16.walkY && var16.collY >= y;
            } else {
                var11 = false;
            }
            if (var11) {
                return i;
            }
        }
        return this.pfHistory.length;
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget == null ? 0.5 : 1.0);
    }

    public override function behaviourAi(): Void {
        var i: Int;
        var pfHistory2: Array<Platform>;
        var pf: Platform;
        var oldSkill: OldSkill;
        var var84: Bool;
        var oldSkill2: OldSkill;
        var var94: Bool;
        var infRadius: Float;
        var pts: Array<h2d.col.IPoint>;
        var var29: LevelMap;
        var x2: Int;
        var y2: Int;
        var var32: LevelMap;
        var x3: Int;
        var var127: Int;
        var var36: Bool;
        var var143: LevelMap;
        var var150: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var157: Int;
        var var162: Bool;
        var var165: LevelMap;
        var var180: Bool;
        var var182: LevelMap;
        var roomAt: Room;
        var var187: LevelMap;
        var rType2: String;
        var h: tool.DecisionHelper;
        var hElementsCount: Int;
        var var205: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: h2d.col.IPoint;
        var aTarget2: Entity;
        var var216: Float;
        var var222: Float;
        var var226: Float;
        var var229: Float;
        var var238: Float;
        var hElementsCount2: Int;
        var var255: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var item3: h2d.col.IPoint;
        var var269: Float;
        var var277: Float;
        var var281: Float;
        var var285: Float;
        var var297: Float;
        var hElementsCount3: Int;
        var item4: h2d.col.IPoint;
        var var321: Float;
        var var324: tool.DecisionHelper.DecisionElement;
        var hElementsCount4: Int;
        var item5: h2d.col.IPoint;
        var var354: tool.DecisionHelper.DecisionElement;
        var hElementsCount5: Int;
        var var382: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item6: h2d.col.IPoint;
        var pf2: Platform;
        var x4: Int;
        var hElementsCount6: Int;
        var var417: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var item7: h2d.col.IPoint;
        var pf3: Platform;
        var x5: Int;
        var y3: Int;
        var var442: Bool;
        var hElementsCount7: Int;
        var item8: h2d.col.IPoint;
        var var463: tool.DecisionHelper.DecisionElement;
        var hElementsCount8: Int;
        var item9: h2d.col.IPoint;
        var var492: tool.DecisionHelper.DecisionElement;
        var best: h2d.col.IPoint;
        var pf4: Platform;
        var bestX: Int;
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            if (this.pfHistory[0] != this.aTarget.get_pf()) {
                i = this.pfHistory.length - 1;
                while (i > 0) {
                    this.pfHistory[i] = this.pfHistory[i - 1];
                    i--;
                }
                pfHistory2 = cast this.pfHistory;
                pf = this.aTarget.get_pf();
                pfHistory2[0] = pf;
            }
        }
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
            if (super.canTeleportNow()) {
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var84 = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                var84 = false;
            }
            if (var84) {
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var94 = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                var94 = false;
            }
            if (var94) {
                infRadius = inf.radius;
                pts = ([] : Array<h2d.col.IPoint>);
                for (var28 in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    x2 = var28.x;
                    y2 = var28.y;
                    if (!(x2 < 0 || x2 >= var29.wid || y2 < 0 || y2 >= var29.hei || var29.collisions[x2 + y2 * var29.wid] & 1 != 0)) {
                        if (this._level == null) {
                            var32 = null;
                        } else {
                            var32 = this._level.map;
                        }
                        x3 = var28.x;
                        var127 = var28.y + 1;
                        var36 = x3 < 0 || x3 >= var32.wid || var127 < 0 || var127 >= var32.hei || var32.collisions[x3 + var127 * var32.wid] & 1 != 0;
                    } else {
                        var36 = false;
                    }
                    if (var36) {
                        if (this._level == null) {
                            var143 = null;
                        } else {
                            var143 = this._level.map;
                        }
                        var150 = var28.x + var28.y * var143.wid;
                        if (var150 >= var143.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var143.fastSpots[var150];
                            if (var40 != null) {
                                if (31 < 17) {
                                    var157 = var40.high;
                                } else {
                                    var157 = var40.low;
                                }
                                var39 = var157 & 1 << 17 != 0;
                            } else {
                                var39 = false;
                            }
                        }
                        var162 = !var39;
                    } else {
                        var162 = false;
                    }
                    if (var162) {
                        if (this._level == null) {
                            var165 = null;
                        } else {
                            var165 = this._level.map;
                        }
                        var180 = var165.platformGrid[var28.x + (var28.y + 1) * var165.wid] != null;
                    } else {
                        var180 = false;
                    }
                    if (var180) {
                        if (this._level == null) {
                            var182 = null;
                        } else {
                            var182 = this._level.map;
                        }
                        roomAt = var182.getRoomAt(var28.x, var28.y);
                        if (roomAt != null) {
                            if (this._level == null) {
                                var187 = null;
                            } else {
                                var187 = this._level.map;
                            }
                            rType2 = var187.getRoomAt(var28.x, var28.y).rType;
                            if (rType2 != "SpecialPauseGameTime") {
                                pts.push(var28);
                            }
                        }
                    }
                }
                h = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                hElementsCount = h.elementsCount;
                for (var197 in 0...hElementsCount) {
                    if (!h.all[var197].out) {
                        var205 = h.all[var197];
                        score2 = var205.score;
                        item2 = h.all[var197].item;
                        aTarget2 = this.aTarget;
                        var216 = aTarget2.cx + aTarget2.xr;
                        var222 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                        var226 = item2.x + 0.5;
                        var229 = item2.y + 0.5;
                        var238 = 1.0 - Math.sqrt((var216 - var226) * (var216 - var226) + (var222 - var229) * (var222 - var229)) / 10.0;
                        var205.score = score2 + 4.0 * (var238 < 0.0 ? 0.0 : var238);
                    }
                }
                hElementsCount2 = h.elementsCount;
                for (var246 in 0...hElementsCount2) {
                    if (!h.all[var246].out) {
                        var255 = h.all[var246];
                        score3 = var255.score;
                        item3 = h.all[var246].item;
                        var269 = this.cx + this.xr;
                        var277 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var281 = item3.x + 0.5;
                        var285 = item3.y + 0.5;
                        var297 = 1.0 - Math.sqrt((var269 - var281) * (var269 - var281) + (var277 - var285) * (var277 - var285)) / 10.0;
                        var255.score = score3 + (var297 < 0.0 ? 0.0 : var297);
                    }
                }
                hElementsCount3 = h.elementsCount;
                for (var303 in 0...hElementsCount3) {
                    if (!h.all[var303].out) {
                        item4 = h.all[var303].item;
                        var321 = item4.x - this.aTarget.cx;
                        var324 = h.all[var303];
                        var324.score += ((var321 < 0.0 ? -var321 : var321) == 1.0 && item4.y == this.aTarget.cy ? 5.0 : 0.0);
                    }
                }
                hElementsCount4 = h.elementsCount;
                for (var338 in 0...hElementsCount4) {
                    if (!h.all[var338].out) {
                        item5 = h.all[var338].item;
                        var354 = h.all[var338];
                        var354.score += 1.0 - this.getPlatformAge(item5.x, item5.y) / (this.pfHistory.length - 1);
                    }
                }
                hElementsCount5 = h.elementsCount;
                for (var373 in 0...hElementsCount5) {
                    if (!h.all[var373].out) {
                        var382 = h.all[var373];
                        score4 = var382.score;
                        item6 = h.all[var373].item;
                        pf2 = super.get_pf();
                        x4 = item6.x;
                        var382.score = score4 + (x4 >= pf2.left && pf2.left + pf2.wid - 1 >= x4 && item6.y >= pf2.walkY && pf2.collY >= item6.y ? 0.0 : 0.25);
                    }
                }
                hElementsCount6 = h.elementsCount;
                for (var408 in 0...hElementsCount6) {
                    if (!h.all[var408].out) {
                        var417 = h.all[var408];
                        score5 = var417.score;
                        item7 = h.all[var408].item;
                        if (this.aTarget.get_pf() != null) {
                            pf3 = this.aTarget.get_pf();
                            x5 = item7.x;
                            y3 = item7.y;
                            var442 = x5 >= pf3.left && pf3.left + pf3.wid - 1 >= x5 && y3 >= pf3.walkY && pf3.collY >= y3;
                        } else {
                            var442 = false;
                        }
                        var417.score = score5 + (var442 ? 1.0 : 0.0);
                    }
                }
                hElementsCount7 = h.elementsCount;
                for (var447 in 0...hElementsCount7) {
                    if (!h.all[var447].out) {
                        item8 = h.all[var447].item;
                        var463 = h.all[var447];
                        var463.score += (item8.y >= this.aTarget.cy && item8.y < this.cy ? 1.0 : 0.0);
                    }
                }
                hElementsCount8 = h.elementsCount;
                for (var476 in 0...hElementsCount8) {
                    if (!h.all[var476].out) {
                        item9 = h.all[var476].item;
                        var492 = h.all[var476];
                        var492.score += (this.aTarget.cy >= item9.y && this.cy < item9.y ? 1.0 : 0.0);
                    }
                }
                best = h.getBest();
                if (best != null) {
                    pf4 = super.get_pf();
                    bestX = best.x;
                    if (bestX >= pf4.left && pf4.left + pf4.wid - 1 >= bestX && best.y >= pf4.walkY && pf4.collY >= best.y && super.sightCheckCase(best.x, best.y, false, null)) {
                        this.walkToTarget();
                    } else {
                        this.teleportTo(best.x, best.y);
                    }
                }
            } else {
                this.walkToTarget();
            }
        }
    }

    public function walkToTarget(): Void {
        var var6: Int;
        var aTarget4: Entity;
        var var33: Float;
        var var35: Float;
        var var42: Float;
        var var55: Float;
        var aTarget2: Entity;
        var move2: tool.AutoMove;
        var aTargetCx: Int;
        var var62: Int;
        var pf: Platform;
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget3 == null) {
                var6 = this.dir;
            } else {
                var6 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 != var6) {
                super.lookAtDelayed(this.aTarget);
            } else {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var33 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var35 = 99999.0;
                    } else {
                        var42 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var55 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var35 = var42 * var42 + var55 * var55;
                    }
                    var33 = Math.sqrt(var35);
                }
                if (var33 > 2.0) {
                    aTarget2 = this.aTarget;
                    move2 = this.move;
                    aTargetCx = this.aTarget.cx;
                    if (aTarget2 == null) {
                        var62 = this.dir;
                    } else {
                        var62 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    pf = super.get_pf();
                    move2.goto(aTargetCx - var62 * 2, pf.walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && this.spr.groupName == "atkLoad") {
            this.spr.get_anim().stopWithStateAnims();
        }
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(316669952);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(316669952, var24);
                    cd2.fastCheck.set(316669952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Runner.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Runner.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var tcx2: Int = this.tcx;
        if (tcx2 >= 0 && tcx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = tcx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), tcx2);
            @:privateAccess out4.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = tcy2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), tcy2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Runner.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var20;
    }

    public static function __anon_28466(atk: __ClosureCtx_13717): Void {
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_28467(atk: __ClosureCtx_13717): Void {
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; })._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).yr) * 24.0, (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).dir, cast 1, (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).getCastSpeed(), null);
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; })._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).yr) * 24.0, (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).dir, cast 1, 0.66 * (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).getCastSpeed(), null), 0.03);
    }
}
