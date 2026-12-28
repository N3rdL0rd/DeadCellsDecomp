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
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var71: Bool;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
    });
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var21: Bool;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 0.6, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var21: Bool;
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
                if (var26.hasColl(this.cx, this.cy + 1)) {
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var98_src = ["land"];
        var var29: Array<String> = ["idle", "walk"];
        var var93: Null<Float> = 0.5;
        if (var93 == null) {
            var93 = 1.0;
        }
        for (var98 in var98_src) {
            for (var102 in var29) {
                anim.registerTransition(var98, var102, "rise", var93, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var127_src = ["stun"];
        var var123: Array<String> = ["idle", "run"];
        for (var127 in var127_src) {
            for (var133 in var123) {
                anim2.registerTransition(var127, var133, "stunIdle", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(3.5, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atk", null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        this.delayer.addS(null, () -> {
        this._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, 0.66 * atk.getCastSpeed(), null);
        return;
    }, 0.03);
        return;
    };
        atk.dynOnTouchEntity = (e) -> {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            return;
        };
        var inf1 = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.canUse = () -> !this.moveBlocked();
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
        var var62:Int = (this.cx < this.tcx ? 1 : (this.tcx < this.cx ? -1 : this.dir)) >= 0 ? 1 : -1;
        if (this.onDirChange != null && this.dir != var62) {
            this.onDirChange(var62);
        }
        this.dir = var62;
        this.setPosCase(this.tcx, this.tcy, null, null);
        this.interruptRunningEliteSkills();
        atk1.playReleaseSfx(null, null);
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
        var pfHistoryLength: Int = this.pfHistory.length;
        for (i in 0...pfHistoryLength) {
            var var11: Bool;
            if (this.pfHistory[i] != null) {
                var var16: Platform;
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
        var var84: Bool;
        var var94: Bool;
        var var29: LevelMap;
        var var32: LevelMap;
        var var36: Bool;
        var var143: LevelMap;
        var var39: Bool;
        var var157: Int;
        var var162: Bool;
        var var165: LevelMap;
        var var180: Bool;
        var var182: LevelMap;
        var var187: LevelMap;
        var var442: Bool;
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            if (this.pfHistory[0] != this.aTarget.get_pf()) {
                var i: Int = this.pfHistory.length - 1;
                while (i > 0) {
                    this.pfHistory[i] = this.pfHistory[i - 1];
                    i--;
                }
                this.pfHistory[0] = this.aTarget.get_pf();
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
                var oldSkill: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var84 = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                var84 = false;
            }
            if (var84) {
                var oldSkill2: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var94 = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                var94 = false;
            }
            if (var94) {
                var self = this;
                var infRadius: Float = inf.radius;
                var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (var28 in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    if (self._level == null) {
                        var29 = null;
                    } else {
                        var29 = self._level.map;
                    }
                    var x2: Int = var28.x;
                    var y2: Int = var28.y;
                    if (!(var29.hasColl(x2, y2))) {
                        if (self._level == null) {
                            var32 = null;
                        } else {
                            var32 = self._level.map;
                        }
                        var x3: Int = var28.x;
                        var var127: Int = var28.y + 1;
                        var36 = var32.hasColl(x3, var127);
                    } else {
                        var36 = false;
                    }
                    if (var36) {
                        if (self._level == null) {
                            var143 = null;
                        } else {
                            var143 = self._level.map;
                        }
                        var var150: Int = var28.x + var28.y * var143.wid;
                        if (var150 >= var143.fastSpots.length) {
                            var39 = false;
                        } else {
                            var var40: SpotFlags = var143.fastSpots[var150];
                            var spotK: Int = 17;
                            if (var40 != null && (spotK > 31 ? var40.high : var40.low) & 1 << spotK != 0) { var39 = true; } else { var39 = false; }
                        }
                        var162 = !var39;
                    } else {
                        var162 = false;
                    }
                    if (var162) {
                        if (self._level == null) {
                            var165 = null;
                        } else {
                            var165 = self._level.map;
                        }
                        var180 = var165.platformGrid[var28.x + (var28.y + 1) * var165.wid] != null;
                    } else {
                        var180 = false;
                    }
                    if (var180) {
                        if (self._level == null) {
                            var182 = null;
                        } else {
                            var182 = self._level.map;
                        }
                        var roomAt: Room = var182.getRoomAt(var28.x, var28.y);
                        if (roomAt != null) {
                            if (self._level == null) {
                                var187 = null;
                            } else {
                                var187 = self._level.map;
                            }
                            var rType2: String = var187.getRoomAt(var28.x, var28.y).rType;
                            if (rType2 != "SpecialPauseGameTime") {
                                pts.push(var28);
                            }
                        }
                    }
                }
                var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
                h.score(function(element1) {
                    var aTarget2: Entity = this.aTarget;
                    var var216: Float = aTarget2.cx + aTarget2.xr;
                    var var222: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                    var var226: Float = element1.x + 0.5;
                    var var229: Float = element1.y + 0.5;
                    var var238: Float = 1.0 - Math.sqrt((var216 - var226) * (var216 - var226) + (var222 - var229) * (var222 - var229)) / 10.0;
                    return 4.0 * (var238 < 0.0 ? 0.0 : var238);
                });
                h.score(function(element2) {
                    var var269: Float = this.cx + this.xr;
                    var var277: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var var281: Float = element2.x + 0.5;
                    var var285: Float = element2.y + 0.5;
                    var var297: Float = 1.0 - Math.sqrt((var269 - var281) * (var269 - var281) + (var277 - var285) * (var277 - var285)) / 10.0;
                    return var297 < 0.0 ? 0.0 : var297;
                });
                h.score(function(element3) {
                    var var321: Float = element3.x - this.aTarget.cx;
                    return (var321 < 0.0 ? -var321 : var321) == 1.0 && element3.y == this.aTarget.cy ? 5.0 : 0.0;
                });
                h.score(function(element4) return 1.0 - this.getPlatformAge(element4.x, element4.y) / (this.pfHistory.length - 1));
                h.score(function(element5) {
                    var pf2: Platform = this.get_pf();
                    var x4: Int = element5.x;
                    return x4 >= pf2.left && pf2.left + pf2.wid - 1 >= x4 && element5.y >= pf2.walkY && pf2.collY >= element5.y ? 0.0 : 0.25;
                });
                h.score(function(element6) {
                    if (this.aTarget.get_pf() != null) {
                        var pf3: Platform = this.aTarget.get_pf();
                        var x5: Int = element6.x;
                        var y3: Int = element6.y;
                        var442 = x5 >= pf3.left && pf3.left + pf3.wid - 1 >= x5 && y3 >= pf3.walkY && pf3.collY >= y3;
                    } else {
                        var442 = false;
                    }
                    return var442 ? 1.0 : 0.0;
                });
                h.score(function(element7) return element7.y >= this.aTarget.cy && element7.y < this.cy ? 1.0 : 0.0);
                h.score(function(element8) return this.aTarget.cy >= element8.y && this.cy < element8.y ? 1.0 : 0.0);
                var best: h2d.col.IPoint = h.getBest();
                if (best != null) {
                    var pf4: Platform = super.get_pf();
                    var bestX: Int = best.x;
                    if (bestX >= pf4.left && pf4.left + pf4.wid - 1 >= bestX && best.y >= pf4.walkY && pf4.collY >= best.y && super.sightCheckCase(best.x, best.y, (null : Null<Int>))) {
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
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            var var6: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
            if (dir2 != var6) {
                super.lookAtDelayed(this.aTarget);
            } else {
                var dist: Float;
                var aTarget2: Entity = this.aTarget;
                if (aTarget2 == null) {
                    dist = 99999.0;
                } else {
                    var var35: Float;
                    if (aTarget2 == null) {
                        var35 = 99999.0;
                    } else {
                        var k: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var dy: Float = this.cy + this.yr - k * this.hei - (aTarget2.cy + aTarget2.yr - k * aTarget2.hei);
                        var35 = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(var35);
                }
                if (dist > 2.0) {
                    var aTarget4: Entity = this.aTarget;
                    this.move.goto(this.aTarget.cx - (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)) * 2, super.get_pf().walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && this.spr.groupName == "atkLoad") {
            this.spr.get_anim().stopWithStateAnims();
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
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
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var9;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var20;
    }

    public static function __anon_28466(atk: __ClosureCtx_13717): Void {
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
    }

    public static function __anon_28467(atk: __ClosureCtx_13717): Void {
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; })._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).yr) * 24.0, (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).dir, cast 1, (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).getCastSpeed(), null);
        (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; })._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).yr) * 24.0, (switch (atk) { case __ClosureCtx_13717.Ctx(_, __param): __param; }).dir, cast 1, 0.66 * (switch (atk) { case __ClosureCtx_13717.Ctx(__param, _): __param; }).getCastSpeed(), null), 0.03);
    }
}
