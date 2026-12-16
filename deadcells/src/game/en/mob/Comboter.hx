// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

enum __ClosureCtx_12071_Comboter {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

enum __ClosureCtx_12729 {
    Ctx(arg0: en.mob.Comboter, arg1: Null<Float>);
}

class Comboter extends en.Mob {
    public static var __eclids: Array<Int> = [42697, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Comboter);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Comboter", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 28.799999999999997;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Comboter {
        var e: en.mob.Comboter = new en.mob.Comboter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/comboter_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var33: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var33;
        spr2.posChanged = true;
        spr2.scaleY = var33;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
    });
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atk") {
                if (f == 5) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxA", 16711680, null, null);
                }
                if (f == 10) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxB", 16711680, null, null);
                }
            }
        }
    };
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash0");
        var slash0: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        slash0.addFrontCircle(inf.radius, null, null);
        slash0.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        slash0.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        slash0.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        slash0.dynOnChargeComplete = () -> {
        var var45: Float;
        var var51: Float;
        var var54: Int;
        var pf: Platform;
        var var62: Float;
        var var28: Float = this.dir * 0.15;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var32: Int = (var28 > 0.0 ? 1 : -1);
            var var42: Float = 0.5 + (this.dx + this.bdx + (var28 < 0.0 ? -var28 : var28)) * 5.0;
            if (this.get_pf() == null) {
                var45 = 0.0;
            } else {
                var51 = this.cx + this.xr;
                if (var32 == -1) {
                    var54 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
                var62 = var51 - var54;
                var45 = (var62 < 0.0 ? -var62 : var62);
            }
            if (var42 < var45) {
                this.bump(var28, 0.0, true);
            }
        }
        slash0.playReleaseSfx(null, null, false, 0.0, null);
        var oldSkill: OldSkill = this.getOldSkill("slash1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "slash1";
        }
        var var73: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var73, false, null);
        return;
    };
        slash0.dynOnTouchEntity = (this_) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var98: Bool;
        var var142: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var144: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var230: LevelMap;
        var var232: Int;
        var var235: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var240: Int;
        var var246: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var337: LevelMap;
        var var339: Int;
        var var342: Int;
        var var46: Bool;
        var var347: SpotFlags;
        var var351: Int;
        var var356: Bool;
        var var359: Int;
        var var360: Int;
        var var362: Int;
        var var364: Int;
        var var365: Bool;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var369: Int;
        var var371: Int;
        var var375: Int;
        var var50: Int;
        var var51: Int;
        var var376: Bool;
        var var53: Int;
        var var379: LevelMap;
        var wid2: Int;
        var var398: Bool;
        var wid3: Int;
        var var412: LevelMap;
        var var59: Bool;
        var var466: LevelMap;
        var var468: Int;
        var wid4: Int;
        var var471: Int;
        var var61: Bool;
        var var476: SpotFlags;
        var var480: Int;
        var var486: Int;
        var var492: Int;
        var var495: LevelMap;
        var wid5: Int;
        var var517: Bool;
        var wid6: Int;
        var var531: LevelMap;
        var var586: Bool;
        var var588: LevelMap;
        var var590: Int;
        var wid7: Int;
        var var593: Int;
        var var596: Bool;
        var var599: SpotFlags;
        var var603: Int;
        var var609: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var616: Int;
        var var62: ((Int, Int) -> Bool);
        var var622: Int;
        var var623: Int;
        var var625: Int;
        var var627: Int;
        var var628: Bool;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var632: Int;
        var var636: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var var643: Bool;
        var var646: Int;
        var var650: Int;
        var var656: Int;
        var var660: Int;
        var var672: Int;
        var var678: Float;
        var var6: Entity = this;
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var14 = this_Cx < 0 || this_Cx >= var10.wid || this_Cy < 0 || this_Cy >= var10.hei || var10.collisions[this_Cx + this_Cy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var98 = this.sightCheckCase(this_.cx - 1, this_.cy, false, null) || this.sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var107: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var121: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var130: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var141: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var142 = var107;
                var30 = var121;
                var31 = var130;
                var32 = var141;
                if (var6._level == null) {
                    var144 = null;
                } else {
                    var144 = var6._level.map;
                }
                if (var107 >= 0 && var107 < var144.wid && var121 >= 0 && var121 < var144.hei) {
                    if (var107 < 0 || var107 >= var144.wid || var121 < 0 || var121 >= var144.hei || var144.collisions[var107 + var121 * var144.wid] & 1 != 0 && var144.collisions[var107 + var121 * var144.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var107 >= 0 && var107 < var17.wid && var121 >= 0 && var121 < var17.hei) {
                                if (var17.collisions[var107 + var121 * var17.wid] & 8 != 0) {
                                    if (var107 < 0 || var107 >= var17.wid || var121 + 1 < 0 || var121 + 1 >= var17.hei || var17.collisions[var107 + (var121 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var107 >= 0 && var107 < var17.wid && var121 - 1 >= 0 && var121 - 1 < var17.hei && var17.collisions[var107 + (var121 - 1) * var17.wid] & 512 != 0;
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
                        if (var107 >= 0 && var107 < var17.wid && var121 >= 0 && var121 < var17.hei) {
                            if (var17.collisions[var107 + var121 * var17.wid] & 8 != 0) {
                                if (var107 < 0 || var107 >= var17.wid || var121 + 1 < 0 || var121 + 1 >= var17.hei || var17.collisions[var107 + (var121 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var107 >= 0 && var107 < var17.wid && var121 - 1 >= 0 && var121 - 1 < var17.hei && var17.collisions[var107 + (var121 - 1) * var17.wid] & 512 != 0;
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
                        var230 = null;
                    } else {
                        var230 = var6._level.map;
                    }
                    var232 = cast(null, Int);
                    var235 = var107 + var121 * var230.wid;
                    if (var235 >= var230.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var230.fastSpots[var235];
                        if (var42 != null) {
                            if (var232 > 31) {
                                var240 = var42.high;
                            } else {
                                var240 = var42.low;
                            }
                            var41 = var240 & 1 << var232 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var246 = null;
                    } else {
                        var246 = var6._level.map;
                    }
                    if (var130 >= 0 && var130 < var246.wid && var141 >= 0 && var141 < var246.hei) {
                        if (var130 < 0 || var130 >= var246.wid || var141 < 0 || var141 >= var246.hei || var246.collisions[var130 + var141 * var246.wid] & 1 != 0 && var246.collisions[var130 + var141 * var246.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var130 >= 0 && var130 < var36.wid && var141 >= 0 && var141 < var36.hei) {
                                    if (var36.collisions[var130 + var141 * var36.wid] & 8 != 0) {
                                        if (var130 < 0 || var130 >= var36.wid || var141 + 1 < 0 || var141 + 1 >= var36.hei || var36.collisions[var130 + (var141 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var130 >= 0 && var130 < var36.wid && var141 - 1 >= 0 && var141 - 1 < var36.hei && var36.collisions[var130 + (var141 - 1) * var36.wid] & 512 != 0;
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
                            if (var130 >= 0 && var130 < var36.wid && var141 >= 0 && var141 < var36.hei) {
                                if (var36.collisions[var130 + var141 * var36.wid] & 8 != 0) {
                                    if (var130 < 0 || var130 >= var36.wid || var141 + 1 < 0 || var141 + 1 >= var36.hei || var36.collisions[var130 + (var141 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var130 >= 0 && var130 < var36.wid && var141 - 1 >= 0 && var141 - 1 < var36.hei && var36.collisions[var130 + (var141 - 1) * var36.wid] & 512 != 0;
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
                            var337 = null;
                        } else {
                            var337 = var6._level.map;
                        }
                        var339 = cast(null, Int);
                        var342 = var130 + var141 * var337.wid;
                        if (var342 >= var337.fastSpots.length) {
                            var46 = false;
                        } else {
                            var347 = var337.fastSpots[var342];
                            if (var347 != null) {
                                if (var339 > 31) {
                                    var351 = var347.high;
                                } else {
                                    var351 = var347.low;
                                }
                                var46 = var351 & 1 << var339 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var356 = !var46;
                } else {
                    var356 = true;
                }
                if (var356) {
                    var98 = false;
                } else {
                    var359 = var141 - var121;
                    var360 = var130 - var107;
                    var362 = (var359 < 0 ? -var359 : var359);
                    var364 = (var360 < 0 ? -var360 : var360);
                    var365 = var362 > var364;
                    if (var362 > var364) {
                        var142 = var121;
                        var30 = var107;
                        var31 = var141;
                        var32 = var130;
                    }
                    if (var31 < var142) {
                        var366 = var142;
                        var142 = var31;
                        var31 = var366;
                        var367 = var30;
                        var30 = var32;
                        var32 = var367;
                    }
                    var368 = var31 - var142;
                    var369 = var32 - var30;
                    var371 = Math.floor((var32 - var30 < 0 ? -var369 : var369));
                    var375 = Math.floor(var368 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var376 = true;
                    if (var365) {
                        var53 = var31 + 1;
                        for (var377 in var142...var53) {
                            if (var6._level == null) {
                                var379 = null;
                            } else {
                                var379 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var379.wid && var377 >= 0 && var377 < var379.hei) {
                                if (var50 >= 0 && var50 < var379.wid && var377 >= 0 && var377 < var379.hei) {
                                    wid2 = var379.wid;
                                    var398 = var379.collisions[var50 + var377 * var379.wid] & 1 != 0;
                                } else {
                                    var398 = true;
                                }
                                if (var398) {
                                    wid3 = var379.wid;
                                    if (var379.collisions[var50 + var377 * var379.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var412 = null;
                                            } else {
                                                var412 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var412.wid && var377 >= 0 && var377 < var412.hei) {
                                                if (var412.collisions[var50 + var377 * var412.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var412.wid || var377 + 1 < 0 || var377 + 1 >= var412.hei || var412.collisions[var50 + (var377 + 1) * var412.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var412.wid && var377 - 1 >= 0 && var377 - 1 < var412.hei && var412.collisions[var50 + (var377 - 1) * var412.wid] & 512 != 0;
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
                                        var412 = null;
                                    } else {
                                        var412 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var412.wid && var377 >= 0 && var377 < var412.hei) {
                                        if (var412.collisions[var50 + var377 * var412.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var412.wid || var377 + 1 < 0 || var377 + 1 >= var412.hei || var412.collisions[var50 + (var377 + 1) * var412.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var412.wid && var377 - 1 >= 0 && var377 - 1 < var412.hei && var412.collisions[var50 + (var377 - 1) * var412.wid] & 512 != 0;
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
                                    var466 = null;
                                } else {
                                    var466 = var6._level.map;
                                }
                                var468 = cast(null, Int);
                                wid4 = var466.wid;
                                var471 = var50 + var377 * var466.wid;
                                if (var471 >= var466.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var476 = var466.fastSpots[var471];
                                    if (var476 != null) {
                                        if (var468 > 31) {
                                            var480 = var476.high;
                                        } else {
                                            var480 = var476.low;
                                        }
                                        var61 = var480 & 1 << var468 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var376 = false;
                                break;
                            }
                            var486 = var375 - var371;
                            var375 = var486;
                            if (var486 < 0) {
                                var50 += var51;
                                var375 += var368;
                            }
                        }
                    } else {
                        var492 = var31 + 1;
                        for (var493 in var142...var492) {
                            if (var6._level == null) {
                                var495 = null;
                            } else {
                                var495 = var6._level.map;
                            }
                            if (var493 >= 0 && var493 < var495.wid && var50 >= 0 && var50 < var495.hei) {
                                if (var493 >= 0 && var493 < var495.wid && var50 >= 0 && var50 < var495.hei) {
                                    wid5 = var495.wid;
                                    var517 = var495.collisions[var493 + var50 * var495.wid] & 1 != 0;
                                } else {
                                    var517 = true;
                                }
                                if (var517) {
                                    wid6 = var495.wid;
                                    if (var495.collisions[var493 + var50 * var495.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var531 = null;
                                            } else {
                                                var531 = var6._level.map;
                                            }
                                            if (var493 >= 0 && var493 < var531.wid && var50 >= 0 && var50 < var531.hei) {
                                                if (var531.collisions[var493 + var50 * var531.wid] & 8 != 0) {
                                                    if (var493 < 0 || var493 >= var531.wid || var50 + 1 < 0 || var50 + 1 >= var531.hei || var531.collisions[var493 + (var50 + 1) * var531.wid] & 1 != 0) {
                                                        var586 = var493 >= 0 && var493 < var531.wid && var50 - 1 >= 0 && var50 - 1 < var531.hei && var531.collisions[var493 + (var50 - 1) * var531.wid] & 512 != 0;
                                                    } else {
                                                        var586 = true;
                                                    }
                                                } else {
                                                    var586 = false;
                                                }
                                            } else {
                                                var586 = false;
                                            }
                                        } else {
                                            var586 = false;
                                        }
                                    } else {
                                        var586 = true;
                                    }
                                } else {
                                    var586 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var531 = null;
                                    } else {
                                        var531 = var6._level.map;
                                    }
                                    if (var493 >= 0 && var493 < var531.wid && var50 >= 0 && var50 < var531.hei) {
                                        if (var531.collisions[var493 + var50 * var531.wid] & 8 != 0) {
                                            if (var493 < 0 || var493 >= var531.wid || var50 + 1 < 0 || var50 + 1 >= var531.hei || var531.collisions[var493 + (var50 + 1) * var531.wid] & 1 != 0) {
                                                var586 = var493 >= 0 && var493 < var531.wid && var50 - 1 >= 0 && var50 - 1 < var531.hei && var531.collisions[var493 + (var50 - 1) * var531.wid] & 512 != 0;
                                            } else {
                                                var586 = true;
                                            }
                                        } else {
                                            var586 = false;
                                        }
                                    } else {
                                        var586 = false;
                                    }
                                } else {
                                    var586 = false;
                                }
                            }
                            if (!var586) {
                                if (var6._level == null) {
                                    var588 = null;
                                } else {
                                    var588 = var6._level.map;
                                }
                                var590 = cast(null, Int);
                                wid7 = var588.wid;
                                var593 = var493 + var50 * var588.wid;
                                if (var593 >= var588.fastSpots.length) {
                                    var596 = false;
                                } else {
                                    var599 = var588.fastSpots[var593];
                                    if (var599 != null) {
                                        if (var590 > 31) {
                                            var603 = var599.high;
                                        } else {
                                            var603 = var599.low;
                                        }
                                        var596 = var603 & 1 << var590 != 0;
                                    } else {
                                        var596 = false;
                                    }
                                }
                            } else {
                                var596 = true;
                            }
                            if (!var596) {
                                var376 = false;
                                break;
                            }
                            var609 = var375 - var371;
                            var375 = var609;
                            if (var609 < 0) {
                                var50 += var51;
                                var375 += var368;
                            }
                        }
                    }
                    var98 = var376;
                }
            } else {
                var613 = var107;
                var614 = var121;
                var615 = var130;
                var616 = var141;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var107, var121) && var62(var130, var141)) {
                    var622 = var141 - var121;
                    var623 = var130 - var107;
                    var625 = (var622 < 0 ? -var622 : var622);
                    var627 = (var623 < 0 ? -var623 : var623);
                    var628 = var625 > var627;
                    if (var625 > var627) {
                        var613 = var121;
                        var614 = var107;
                        var615 = var141;
                        var616 = var130;
                    }
                    if (var615 < var613) {
                        var629 = var613;
                        var613 = var615;
                        var615 = var629;
                        var630 = var614;
                        var614 = var616;
                        var616 = var630;
                    }
                    var631 = var615 - var613;
                    var632 = var616 - var614;
                    var636 = Math.floor((var616 - var614 < 0 ? -var632 : var632));
                    var640 = Math.floor(var631 / 2.0);
                    var641 = var614;
                    var642 = (var614 < var616 ? 1 : -1);
                    var643 = true;
                    if (var628) {
                        var646 = var615 + 1;
                        for (var647 in var613...var646) {
                            if (!var62(var641, var647)) {
                                var643 = false;
                                break;
                            }
                            var650 = var640 - var636;
                            var640 = var650;
                            if (var650 < 0) {
                                var641 += var642;
                                var640 += var631;
                            }
                        }
                    } else {
                        var656 = var615 + 1;
                        for (var657 in var613...var656) {
                            if (!var62(var657, var641)) {
                                var643 = false;
                                break;
                            }
                            var660 = var640 - var636;
                            var640 = var660;
                            if (var660 < 0) {
                                var641 += var642;
                                var640 += var631;
                            }
                        }
                    }
                    var98 = var643;
                } else {
                    var98 = false;
                }
            }
        }
        if (var98) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (a.isSuccess()) {
                this_.setAffectS(8, cast(inf.props.duration, Float));
                if (this_ == null) {
                    var672 = this.dir;
                } else {
                    var678 = this.cx + this.xr;
                    var672 = ((this_.cx + this_.xr) * 24.0 < var678 * 24.0 ? -1 : 1);
                }
                this_.bump(var672 * 0.1, 0.2, null);
            }
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash1");
        var slash1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        slash1.addFrontCircle(inf1.radius, false, null);
        slash1.dynOnBeforePrepare = function() {
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
    };
        slash1.dynOnChargeStart = function(): Void { slash1.playChargeSfx(null, null, false, 0.0, null); };
        slash1.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 0, 6, null).stopOnLastFrame(); };
        slash1.dynOnChargeComplete = () -> {
        var var45: Float;
        var var51: Float;
        var var54: Int;
        var pf: Platform;
        var var62: Float;
        var var28: Float = this.dir * 0.2;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var32: Int = (var28 > 0.0 ? 1 : -1);
            var var42: Float = 0.5 + (this.dx + this.bdx + (var28 < 0.0 ? -var28 : var28)) * 5.0;
            if (this.get_pf() == null) {
                var45 = 0.0;
            } else {
                var51 = this.cx + this.xr;
                if (var32 == -1) {
                    var54 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
                var62 = var51 - var54;
                var45 = (var62 < 0.0 ? -var62 : var62);
            }
            if (var42 < var45) {
                this.bump(var28, 0.0, true);
            }
        }
        slash1.playReleaseSfx(null, null, false, 0.0, null);
        var oldSkill: OldSkill = this.getOldSkill("slash2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "slash2";
        }
        var var73: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var73, false, null);
        return;
    };
        slash1.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var98: Bool;
        var var142: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var144: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var230: LevelMap;
        var var232: Int;
        var var235: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var240: Int;
        var var246: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var337: LevelMap;
        var var339: Int;
        var var342: Int;
        var var46: Bool;
        var var347: SpotFlags;
        var var351: Int;
        var var356: Bool;
        var var359: Int;
        var var360: Int;
        var var362: Int;
        var var364: Int;
        var var365: Bool;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var369: Int;
        var var371: Int;
        var var375: Int;
        var var50: Int;
        var var51: Int;
        var var376: Bool;
        var var53: Int;
        var var379: LevelMap;
        var wid2: Int;
        var var398: Bool;
        var wid3: Int;
        var var412: LevelMap;
        var var59: Bool;
        var var466: LevelMap;
        var var468: Int;
        var wid4: Int;
        var var471: Int;
        var var61: Bool;
        var var476: SpotFlags;
        var var480: Int;
        var var486: Int;
        var var492: Int;
        var var495: LevelMap;
        var wid5: Int;
        var var517: Bool;
        var wid6: Int;
        var var531: LevelMap;
        var var586: Bool;
        var var588: LevelMap;
        var var590: Int;
        var wid7: Int;
        var var593: Int;
        var var596: Bool;
        var var599: SpotFlags;
        var var603: Int;
        var var609: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var616: Int;
        var var62: ((Int, Int) -> Bool);
        var var622: Int;
        var var623: Int;
        var var625: Int;
        var var627: Int;
        var var628: Bool;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var632: Int;
        var var636: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var var643: Bool;
        var var646: Int;
        var var650: Int;
        var var656: Int;
        var var660: Int;
        var var672: Int;
        var var678: Float;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var98 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var107: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var121: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var130: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var141: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var142 = var107;
                var30 = var121;
                var31 = var130;
                var32 = var141;
                if (var6._level == null) {
                    var144 = null;
                } else {
                    var144 = var6._level.map;
                }
                if (var107 >= 0 && var107 < var144.wid && var121 >= 0 && var121 < var144.hei) {
                    if (var107 < 0 || var107 >= var144.wid || var121 < 0 || var121 >= var144.hei || var144.collisions[var107 + var121 * var144.wid] & 1 != 0 && var144.collisions[var107 + var121 * var144.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var107 >= 0 && var107 < var17.wid && var121 >= 0 && var121 < var17.hei) {
                                if (var17.collisions[var107 + var121 * var17.wid] & 8 != 0) {
                                    if (var107 < 0 || var107 >= var17.wid || var121 + 1 < 0 || var121 + 1 >= var17.hei || var17.collisions[var107 + (var121 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var107 >= 0 && var107 < var17.wid && var121 - 1 >= 0 && var121 - 1 < var17.hei && var17.collisions[var107 + (var121 - 1) * var17.wid] & 512 != 0;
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
                        if (var107 >= 0 && var107 < var17.wid && var121 >= 0 && var121 < var17.hei) {
                            if (var17.collisions[var107 + var121 * var17.wid] & 8 != 0) {
                                if (var107 < 0 || var107 >= var17.wid || var121 + 1 < 0 || var121 + 1 >= var17.hei || var17.collisions[var107 + (var121 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var107 >= 0 && var107 < var17.wid && var121 - 1 >= 0 && var121 - 1 < var17.hei && var17.collisions[var107 + (var121 - 1) * var17.wid] & 512 != 0;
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
                        var230 = null;
                    } else {
                        var230 = var6._level.map;
                    }
                    var232 = cast(null, Int);
                    var235 = var107 + var121 * var230.wid;
                    if (var235 >= var230.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var230.fastSpots[var235];
                        if (var42 != null) {
                            if (var232 > 31) {
                                var240 = var42.high;
                            } else {
                                var240 = var42.low;
                            }
                            var41 = var240 & 1 << var232 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var246 = null;
                    } else {
                        var246 = var6._level.map;
                    }
                    if (var130 >= 0 && var130 < var246.wid && var141 >= 0 && var141 < var246.hei) {
                        if (var130 < 0 || var130 >= var246.wid || var141 < 0 || var141 >= var246.hei || var246.collisions[var130 + var141 * var246.wid] & 1 != 0 && var246.collisions[var130 + var141 * var246.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var130 >= 0 && var130 < var36.wid && var141 >= 0 && var141 < var36.hei) {
                                    if (var36.collisions[var130 + var141 * var36.wid] & 8 != 0) {
                                        if (var130 < 0 || var130 >= var36.wid || var141 + 1 < 0 || var141 + 1 >= var36.hei || var36.collisions[var130 + (var141 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var130 >= 0 && var130 < var36.wid && var141 - 1 >= 0 && var141 - 1 < var36.hei && var36.collisions[var130 + (var141 - 1) * var36.wid] & 512 != 0;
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
                            if (var130 >= 0 && var130 < var36.wid && var141 >= 0 && var141 < var36.hei) {
                                if (var36.collisions[var130 + var141 * var36.wid] & 8 != 0) {
                                    if (var130 < 0 || var130 >= var36.wid || var141 + 1 < 0 || var141 + 1 >= var36.hei || var36.collisions[var130 + (var141 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var130 >= 0 && var130 < var36.wid && var141 - 1 >= 0 && var141 - 1 < var36.hei && var36.collisions[var130 + (var141 - 1) * var36.wid] & 512 != 0;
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
                            var337 = null;
                        } else {
                            var337 = var6._level.map;
                        }
                        var339 = cast(null, Int);
                        var342 = var130 + var141 * var337.wid;
                        if (var342 >= var337.fastSpots.length) {
                            var46 = false;
                        } else {
                            var347 = var337.fastSpots[var342];
                            if (var347 != null) {
                                if (var339 > 31) {
                                    var351 = var347.high;
                                } else {
                                    var351 = var347.low;
                                }
                                var46 = var351 & 1 << var339 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var356 = !var46;
                } else {
                    var356 = true;
                }
                if (var356) {
                    var98 = false;
                } else {
                    var359 = var141 - var121;
                    var360 = var130 - var107;
                    var362 = (var359 < 0 ? -var359 : var359);
                    var364 = (var360 < 0 ? -var360 : var360);
                    var365 = var362 > var364;
                    if (var362 > var364) {
                        var142 = var121;
                        var30 = var107;
                        var31 = var141;
                        var32 = var130;
                    }
                    if (var31 < var142) {
                        var366 = var142;
                        var142 = var31;
                        var31 = var366;
                        var367 = var30;
                        var30 = var32;
                        var32 = var367;
                    }
                    var368 = var31 - var142;
                    var369 = var32 - var30;
                    var371 = Math.floor((var32 - var30 < 0 ? -var369 : var369));
                    var375 = Math.floor(var368 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var376 = true;
                    if (var365) {
                        var53 = var31 + 1;
                        for (var377 in var142...var53) {
                            if (var6._level == null) {
                                var379 = null;
                            } else {
                                var379 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var379.wid && var377 >= 0 && var377 < var379.hei) {
                                if (var50 >= 0 && var50 < var379.wid && var377 >= 0 && var377 < var379.hei) {
                                    wid2 = var379.wid;
                                    var398 = var379.collisions[var50 + var377 * var379.wid] & 1 != 0;
                                } else {
                                    var398 = true;
                                }
                                if (var398) {
                                    wid3 = var379.wid;
                                    if (var379.collisions[var50 + var377 * var379.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var412 = null;
                                            } else {
                                                var412 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var412.wid && var377 >= 0 && var377 < var412.hei) {
                                                if (var412.collisions[var50 + var377 * var412.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var412.wid || var377 + 1 < 0 || var377 + 1 >= var412.hei || var412.collisions[var50 + (var377 + 1) * var412.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var412.wid && var377 - 1 >= 0 && var377 - 1 < var412.hei && var412.collisions[var50 + (var377 - 1) * var412.wid] & 512 != 0;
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
                                        var412 = null;
                                    } else {
                                        var412 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var412.wid && var377 >= 0 && var377 < var412.hei) {
                                        if (var412.collisions[var50 + var377 * var412.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var412.wid || var377 + 1 < 0 || var377 + 1 >= var412.hei || var412.collisions[var50 + (var377 + 1) * var412.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var412.wid && var377 - 1 >= 0 && var377 - 1 < var412.hei && var412.collisions[var50 + (var377 - 1) * var412.wid] & 512 != 0;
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
                                    var466 = null;
                                } else {
                                    var466 = var6._level.map;
                                }
                                var468 = cast(null, Int);
                                wid4 = var466.wid;
                                var471 = var50 + var377 * var466.wid;
                                if (var471 >= var466.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var476 = var466.fastSpots[var471];
                                    if (var476 != null) {
                                        if (var468 > 31) {
                                            var480 = var476.high;
                                        } else {
                                            var480 = var476.low;
                                        }
                                        var61 = var480 & 1 << var468 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var376 = false;
                                break;
                            }
                            var486 = var375 - var371;
                            var375 = var486;
                            if (var486 < 0) {
                                var50 += var51;
                                var375 += var368;
                            }
                        }
                    } else {
                        var492 = var31 + 1;
                        for (var493 in var142...var492) {
                            if (var6._level == null) {
                                var495 = null;
                            } else {
                                var495 = var6._level.map;
                            }
                            if (var493 >= 0 && var493 < var495.wid && var50 >= 0 && var50 < var495.hei) {
                                if (var493 >= 0 && var493 < var495.wid && var50 >= 0 && var50 < var495.hei) {
                                    wid5 = var495.wid;
                                    var517 = var495.collisions[var493 + var50 * var495.wid] & 1 != 0;
                                } else {
                                    var517 = true;
                                }
                                if (var517) {
                                    wid6 = var495.wid;
                                    if (var495.collisions[var493 + var50 * var495.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var531 = null;
                                            } else {
                                                var531 = var6._level.map;
                                            }
                                            if (var493 >= 0 && var493 < var531.wid && var50 >= 0 && var50 < var531.hei) {
                                                if (var531.collisions[var493 + var50 * var531.wid] & 8 != 0) {
                                                    if (var493 < 0 || var493 >= var531.wid || var50 + 1 < 0 || var50 + 1 >= var531.hei || var531.collisions[var493 + (var50 + 1) * var531.wid] & 1 != 0) {
                                                        var586 = var493 >= 0 && var493 < var531.wid && var50 - 1 >= 0 && var50 - 1 < var531.hei && var531.collisions[var493 + (var50 - 1) * var531.wid] & 512 != 0;
                                                    } else {
                                                        var586 = true;
                                                    }
                                                } else {
                                                    var586 = false;
                                                }
                                            } else {
                                                var586 = false;
                                            }
                                        } else {
                                            var586 = false;
                                        }
                                    } else {
                                        var586 = true;
                                    }
                                } else {
                                    var586 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var531 = null;
                                    } else {
                                        var531 = var6._level.map;
                                    }
                                    if (var493 >= 0 && var493 < var531.wid && var50 >= 0 && var50 < var531.hei) {
                                        if (var531.collisions[var493 + var50 * var531.wid] & 8 != 0) {
                                            if (var493 < 0 || var493 >= var531.wid || var50 + 1 < 0 || var50 + 1 >= var531.hei || var531.collisions[var493 + (var50 + 1) * var531.wid] & 1 != 0) {
                                                var586 = var493 >= 0 && var493 < var531.wid && var50 - 1 >= 0 && var50 - 1 < var531.hei && var531.collisions[var493 + (var50 - 1) * var531.wid] & 512 != 0;
                                            } else {
                                                var586 = true;
                                            }
                                        } else {
                                            var586 = false;
                                        }
                                    } else {
                                        var586 = false;
                                    }
                                } else {
                                    var586 = false;
                                }
                            }
                            if (!var586) {
                                if (var6._level == null) {
                                    var588 = null;
                                } else {
                                    var588 = var6._level.map;
                                }
                                var590 = cast(null, Int);
                                wid7 = var588.wid;
                                var593 = var493 + var50 * var588.wid;
                                if (var593 >= var588.fastSpots.length) {
                                    var596 = false;
                                } else {
                                    var599 = var588.fastSpots[var593];
                                    if (var599 != null) {
                                        if (var590 > 31) {
                                            var603 = var599.high;
                                        } else {
                                            var603 = var599.low;
                                        }
                                        var596 = var603 & 1 << var590 != 0;
                                    } else {
                                        var596 = false;
                                    }
                                }
                            } else {
                                var596 = true;
                            }
                            if (!var596) {
                                var376 = false;
                                break;
                            }
                            var609 = var375 - var371;
                            var375 = var609;
                            if (var609 < 0) {
                                var50 += var51;
                                var375 += var368;
                            }
                        }
                    }
                    var98 = var376;
                }
            } else {
                var613 = var107;
                var614 = var121;
                var615 = var130;
                var616 = var141;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var107, var121) && var62(var130, var141)) {
                    var622 = var141 - var121;
                    var623 = var130 - var107;
                    var625 = (var622 < 0 ? -var622 : var622);
                    var627 = (var623 < 0 ? -var623 : var623);
                    var628 = var625 > var627;
                    if (var625 > var627) {
                        var613 = var121;
                        var614 = var107;
                        var615 = var141;
                        var616 = var130;
                    }
                    if (var615 < var613) {
                        var629 = var613;
                        var613 = var615;
                        var615 = var629;
                        var630 = var614;
                        var614 = var616;
                        var616 = var630;
                    }
                    var631 = var615 - var613;
                    var632 = var616 - var614;
                    var636 = Math.floor((var616 - var614 < 0 ? -var632 : var632));
                    var640 = Math.floor(var631 / 2.0);
                    var641 = var614;
                    var642 = (var614 < var616 ? 1 : -1);
                    var643 = true;
                    if (var628) {
                        var646 = var615 + 1;
                        for (var647 in var613...var646) {
                            if (!var62(var641, var647)) {
                                var643 = false;
                                break;
                            }
                            var650 = var640 - var636;
                            var640 = var650;
                            if (var650 < 0) {
                                var641 += var642;
                                var640 += var631;
                            }
                        }
                    } else {
                        var656 = var615 + 1;
                        for (var657 in var613...var656) {
                            if (!var62(var657, var641)) {
                                var643 = false;
                                break;
                            }
                            var660 = var640 - var636;
                            var640 = var660;
                            if (var660 < 0) {
                                var641 += var642;
                                var640 += var631;
                            }
                        }
                    }
                    var98 = var643;
                } else {
                    var98 = false;
                }
            }
        }
        if (var98) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
            if (a.isSuccess()) {
                inf.setAffectS(8, cast(inf1.props.duration, Float));
                if (inf == null) {
                    var672 = this.dir;
                } else {
                    var678 = this.cx + this.xr;
                    var672 = ((inf.cx + inf.xr) * 24.0 < var678 * 24.0 ? -1 : 1);
                }
                inf.bump(var672 * 0.5, -0.2, null);
            }
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash2");
        var slash2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        slash2.addFrontCircle(inf2.radius, false, null);
        slash2.dynOnBeforePrepare = function() {
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
    };
        slash2.dynOnChargeStart = () -> {
        this.spr.get_anim().stopWithoutStateAnims("atk", 6);
        slash2.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 0.6, (this.cy + this.yr) * 24.0 - 72.0, inf2.charge, 10862801);
        return;
    };
        slash2.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        var shockWaveHit: ((Float, Float) -> Void) = (inf, x) -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var43: Float;
        var cdInst: tool.Cooldown.CdInst;
        var propsDuration: Float;
        var var113: Int;
        var var119: Float;
        this._level.fx.groundExplosion(inf, x, 13117457, cast 0);
        if (this._team == null) {
            e = null;
        } else {
            var var36: tool.Team = this._team;
            e = var36.opponentsIterator.reset(var36);
        }
        while (e.hasNext()) {
            e1 = e.next();
            var43 = (e1.cx + e1.xr) * 24.0 - inf;
            if ((var43 < 0.0 ? -var43 : var43) <= 14.399999999999999 && x >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0 && x - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0) <= 72.0 && !e1.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var83: Int = -2084569088 | (this.__uid & 2097151);
                var var91: Float = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = e1Cd.fastCheck.get(var83);
                if (get2 == null || !(var91 < get2.frames) || !false) {
                    if (var91 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            e1Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            e1Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var91;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var83, var91);
                            e1Cd.fastCheck.set(var83, cdInst);
                            e1Cd.cdList.push(cdInst);
                        }
                    }
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                if (a.isSuccess()) {
                    propsDuration = cast(inf2.props.duration, Float);
                    e1.setAffectS(8, propsDuration, true);
                    if (e1 == null) {
                        var113 = this.dir;
                    } else {
                        var119 = this.cx + this.xr;
                        var113 = ((e1.cx + e1.xr) * 24.0 < var119 * 24.0 ? -1 : 1);
                    }
                    e1.bump(var113 * 0.2, 0.3, null);
                }
            }
        }
        return;
    };
        slash2.dynOnChargeComplete = () -> {
        var var64: Float;
        var var70: Float;
        var var73: Int;
        var pf: Platform;
        var var81: Float;
        var var27: LevelMap;
        var cx2: Int;
        var var103: en.mob.Comboter;
        var dir2: Int;
        var var105: Int;
        var var106: en.mob.Comboter;
        var cy2: Int;
        var var108: Int;
        var var31: LevelMap;
        var var131: Int;
        var cy3: Int;
        var var148: Bool;
        var var39: (Void -> Void);
        this._level.viewport.shakeS(0.0, 0.5, 0.8);
        var var46: Float = this.dir * 0.35;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var51: Int = (var46 > 0.0 ? 1 : -1);
            var var61: Float = 0.5 + (this.dx + this.bdx + (var46 < 0.0 ? -var46 : var46)) * 5.0;
            if (this.get_pf() == null) {
                var64 = 0.0;
            } else {
                var70 = this.cx + this.xr;
                if (var51 == -1) {
                    var73 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var73 = pf.left + pf.wid - 1 + 1;
                }
                var81 = var70 - var73;
                var64 = (var81 < 0.0 ? -var81 : var81);
            }
            if (var61 < var64) {
                this.bump(var46, 0.0, true);
            }
        }
        slash2.playReleaseSfx(null, null, false, 0.0, null);
        var var90: Float = cast(inf2.props.distance, Float) + 2.0;
        var var96: Int = Std.int((var90 > 0.0 ? var90 + 0.5 : (var90 < 0.0 ? var90 - 0.5 : 0.0)));
        for (o in 1...var96) {
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.map;
            }
            cx2 = this.cx;
            var103 = this;
            dir2 = var103.dir;
            var105 = cx2 + var103.dir * o;
            var106 = this;
            cy2 = var106.cy;
            var108 = var106.cy + 1;
            if (var105 < 0 || var105 >= var27.wid || var108 < 0 || var108 >= var27.hei || var27.collisions[var105 + var108 * var27.wid] & 1 != 0) {
                if (this._level == null) {
                    var31 = null;
                } else {
                    var31 = this._level.map;
                }
                var131 = this.cx + this.dir * o;
                cy3 = this.cy;
                var148 = !(var131 < 0 || var131 >= var31.wid || cy3 < 0 || cy3 >= var31.hei || var31.collisions[var131 + cy3 * var31.wid] & 1 != 0);
            } else {
                var148 = false;
            }
            if (!var148) {
                break;
            }
            var39 = () -> __anon_27712(__ClosureCtx_12071_Comboter.Ctx(shockWaveHit, (this.cx + o * this.dir + 0.5) * 24.0, (this.cy + this.yr) * 24.0));
            slash2.delayer.addS(null, var39, 0.1 * o / (cast(inf2.props.distance, Float) + 1.0));
        }
        return;
    };
        slash2.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var103: Bool;
        var var147: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var149: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var235: LevelMap;
        var var237: Int;
        var var240: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var245: Int;
        var var251: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var342: LevelMap;
        var var344: Int;
        var var347: Int;
        var var46: Bool;
        var var352: SpotFlags;
        var var356: Int;
        var var361: Bool;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var369: Int;
        var var370: Bool;
        var var371: Int;
        var var372: Int;
        var var373: Int;
        var var374: Int;
        var var376: Int;
        var var380: Int;
        var var50: Int;
        var var51: Int;
        var var381: Bool;
        var var53: Int;
        var var384: LevelMap;
        var wid2: Int;
        var var403: Bool;
        var wid3: Int;
        var var417: LevelMap;
        var var59: Bool;
        var var471: LevelMap;
        var var473: Int;
        var wid4: Int;
        var var476: Int;
        var var61: Bool;
        var var481: SpotFlags;
        var var485: Int;
        var var491: Int;
        var var497: Int;
        var var500: LevelMap;
        var wid5: Int;
        var var522: Bool;
        var wid6: Int;
        var var536: LevelMap;
        var var591: Bool;
        var var593: LevelMap;
        var var595: Int;
        var wid7: Int;
        var var598: Int;
        var var601: Bool;
        var var604: SpotFlags;
        var var608: Int;
        var var614: Int;
        var var618: Int;
        var var619: Int;
        var var620: Int;
        var var621: Int;
        var var62: ((Int, Int) -> Bool);
        var var627: Int;
        var var628: Int;
        var var630: Int;
        var var632: Int;
        var var633: Bool;
        var var634: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var641: Int;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var648: Bool;
        var var651: Int;
        var var655: Int;
        var var661: Int;
        var var665: Int;
        var var685: Int;
        var var691: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var103 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var112: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var126: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var135: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var146: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var147 = var112;
                var30 = var126;
                var31 = var135;
                var32 = var146;
                if (var6._level == null) {
                    var149 = null;
                } else {
                    var149 = var6._level.map;
                }
                if (var112 >= 0 && var112 < var149.wid && var126 >= 0 && var126 < var149.hei) {
                    if (var112 < 0 || var112 >= var149.wid || var126 < 0 || var126 >= var149.hei || var149.collisions[var112 + var126 * var149.wid] & 1 != 0 && var149.collisions[var112 + var126 * var149.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var112 >= 0 && var112 < var17.wid && var126 >= 0 && var126 < var17.hei) {
                                if (var17.collisions[var112 + var126 * var17.wid] & 8 != 0) {
                                    if (var112 < 0 || var112 >= var17.wid || var126 + 1 < 0 || var126 + 1 >= var17.hei || var17.collisions[var112 + (var126 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var112 >= 0 && var112 < var17.wid && var126 - 1 >= 0 && var126 - 1 < var17.hei && var17.collisions[var112 + (var126 - 1) * var17.wid] & 512 != 0;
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
                        if (var112 >= 0 && var112 < var17.wid && var126 >= 0 && var126 < var17.hei) {
                            if (var17.collisions[var112 + var126 * var17.wid] & 8 != 0) {
                                if (var112 < 0 || var112 >= var17.wid || var126 + 1 < 0 || var126 + 1 >= var17.hei || var17.collisions[var112 + (var126 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var112 >= 0 && var112 < var17.wid && var126 - 1 >= 0 && var126 - 1 < var17.hei && var17.collisions[var112 + (var126 - 1) * var17.wid] & 512 != 0;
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
                        var235 = null;
                    } else {
                        var235 = var6._level.map;
                    }
                    var237 = cast(null, Int);
                    var240 = var112 + var126 * var235.wid;
                    if (var240 >= var235.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var235.fastSpots[var240];
                        if (var42 != null) {
                            if (var237 > 31) {
                                var245 = var42.high;
                            } else {
                                var245 = var42.low;
                            }
                            var41 = var245 & 1 << var237 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var251 = null;
                    } else {
                        var251 = var6._level.map;
                    }
                    if (var135 >= 0 && var135 < var251.wid && var146 >= 0 && var146 < var251.hei) {
                        if (var135 < 0 || var135 >= var251.wid || var146 < 0 || var146 >= var251.hei || var251.collisions[var135 + var146 * var251.wid] & 1 != 0 && var251.collisions[var135 + var146 * var251.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var135 >= 0 && var135 < var36.wid && var146 >= 0 && var146 < var36.hei) {
                                    if (var36.collisions[var135 + var146 * var36.wid] & 8 != 0) {
                                        if (var135 < 0 || var135 >= var36.wid || var146 + 1 < 0 || var146 + 1 >= var36.hei || var36.collisions[var135 + (var146 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var135 >= 0 && var135 < var36.wid && var146 - 1 >= 0 && var146 - 1 < var36.hei && var36.collisions[var135 + (var146 - 1) * var36.wid] & 512 != 0;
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
                            if (var135 >= 0 && var135 < var36.wid && var146 >= 0 && var146 < var36.hei) {
                                if (var36.collisions[var135 + var146 * var36.wid] & 8 != 0) {
                                    if (var135 < 0 || var135 >= var36.wid || var146 + 1 < 0 || var146 + 1 >= var36.hei || var36.collisions[var135 + (var146 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var135 >= 0 && var135 < var36.wid && var146 - 1 >= 0 && var146 - 1 < var36.hei && var36.collisions[var135 + (var146 - 1) * var36.wid] & 512 != 0;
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
                            var342 = null;
                        } else {
                            var342 = var6._level.map;
                        }
                        var344 = cast(null, Int);
                        var347 = var135 + var146 * var342.wid;
                        if (var347 >= var342.fastSpots.length) {
                            var46 = false;
                        } else {
                            var352 = var342.fastSpots[var347];
                            if (var352 != null) {
                                if (var344 > 31) {
                                    var356 = var352.high;
                                } else {
                                    var356 = var352.low;
                                }
                                var46 = var356 & 1 << var344 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var361 = !var46;
                } else {
                    var361 = true;
                }
                if (var361) {
                    var103 = false;
                } else {
                    var364 = var146 - var126;
                    var365 = var135 - var112;
                    var367 = (var364 < 0 ? -var364 : var364);
                    var369 = (var365 < 0 ? -var365 : var365);
                    var370 = var367 > var369;
                    if (var367 > var369) {
                        var147 = var126;
                        var30 = var112;
                        var31 = var146;
                        var32 = var135;
                    }
                    if (var31 < var147) {
                        var371 = var147;
                        var147 = var31;
                        var31 = var371;
                        var372 = var30;
                        var30 = var32;
                        var32 = var372;
                    }
                    var373 = var31 - var147;
                    var374 = var32 - var30;
                    var376 = Math.floor((var32 - var30 < 0 ? -var374 : var374));
                    var380 = Math.floor(var373 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var381 = true;
                    if (var370) {
                        var53 = var31 + 1;
                        for (var382 in var147...var53) {
                            if (var6._level == null) {
                                var384 = null;
                            } else {
                                var384 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var384.wid && var382 >= 0 && var382 < var384.hei) {
                                if (var50 >= 0 && var50 < var384.wid && var382 >= 0 && var382 < var384.hei) {
                                    wid2 = var384.wid;
                                    var403 = var384.collisions[var50 + var382 * var384.wid] & 1 != 0;
                                } else {
                                    var403 = true;
                                }
                                if (var403) {
                                    wid3 = var384.wid;
                                    if (var384.collisions[var50 + var382 * var384.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var417 = null;
                                            } else {
                                                var417 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var417.wid && var382 >= 0 && var382 < var417.hei) {
                                                if (var417.collisions[var50 + var382 * var417.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var417.wid || var382 + 1 < 0 || var382 + 1 >= var417.hei || var417.collisions[var50 + (var382 + 1) * var417.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var417.wid && var382 - 1 >= 0 && var382 - 1 < var417.hei && var417.collisions[var50 + (var382 - 1) * var417.wid] & 512 != 0;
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
                                        var417 = null;
                                    } else {
                                        var417 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var417.wid && var382 >= 0 && var382 < var417.hei) {
                                        if (var417.collisions[var50 + var382 * var417.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var417.wid || var382 + 1 < 0 || var382 + 1 >= var417.hei || var417.collisions[var50 + (var382 + 1) * var417.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var417.wid && var382 - 1 >= 0 && var382 - 1 < var417.hei && var417.collisions[var50 + (var382 - 1) * var417.wid] & 512 != 0;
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
                                    var471 = null;
                                } else {
                                    var471 = var6._level.map;
                                }
                                var473 = cast(null, Int);
                                wid4 = var471.wid;
                                var476 = var50 + var382 * var471.wid;
                                if (var476 >= var471.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var481 = var471.fastSpots[var476];
                                    if (var481 != null) {
                                        if (var473 > 31) {
                                            var485 = var481.high;
                                        } else {
                                            var485 = var481.low;
                                        }
                                        var61 = var485 & 1 << var473 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var381 = false;
                                break;
                            }
                            var491 = var380 - var376;
                            var380 = var491;
                            if (var491 < 0) {
                                var50 += var51;
                                var380 += var373;
                            }
                        }
                    } else {
                        var497 = var31 + 1;
                        for (var498 in var147...var497) {
                            if (var6._level == null) {
                                var500 = null;
                            } else {
                                var500 = var6._level.map;
                            }
                            if (var498 >= 0 && var498 < var500.wid && var50 >= 0 && var50 < var500.hei) {
                                if (var498 >= 0 && var498 < var500.wid && var50 >= 0 && var50 < var500.hei) {
                                    wid5 = var500.wid;
                                    var522 = var500.collisions[var498 + var50 * var500.wid] & 1 != 0;
                                } else {
                                    var522 = true;
                                }
                                if (var522) {
                                    wid6 = var500.wid;
                                    if (var500.collisions[var498 + var50 * var500.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var536 = null;
                                            } else {
                                                var536 = var6._level.map;
                                            }
                                            if (var498 >= 0 && var498 < var536.wid && var50 >= 0 && var50 < var536.hei) {
                                                if (var536.collisions[var498 + var50 * var536.wid] & 8 != 0) {
                                                    if (var498 < 0 || var498 >= var536.wid || var50 + 1 < 0 || var50 + 1 >= var536.hei || var536.collisions[var498 + (var50 + 1) * var536.wid] & 1 != 0) {
                                                        var591 = var498 >= 0 && var498 < var536.wid && var50 - 1 >= 0 && var50 - 1 < var536.hei && var536.collisions[var498 + (var50 - 1) * var536.wid] & 512 != 0;
                                                    } else {
                                                        var591 = true;
                                                    }
                                                } else {
                                                    var591 = false;
                                                }
                                            } else {
                                                var591 = false;
                                            }
                                        } else {
                                            var591 = false;
                                        }
                                    } else {
                                        var591 = true;
                                    }
                                } else {
                                    var591 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var536 = null;
                                    } else {
                                        var536 = var6._level.map;
                                    }
                                    if (var498 >= 0 && var498 < var536.wid && var50 >= 0 && var50 < var536.hei) {
                                        if (var536.collisions[var498 + var50 * var536.wid] & 8 != 0) {
                                            if (var498 < 0 || var498 >= var536.wid || var50 + 1 < 0 || var50 + 1 >= var536.hei || var536.collisions[var498 + (var50 + 1) * var536.wid] & 1 != 0) {
                                                var591 = var498 >= 0 && var498 < var536.wid && var50 - 1 >= 0 && var50 - 1 < var536.hei && var536.collisions[var498 + (var50 - 1) * var536.wid] & 512 != 0;
                                            } else {
                                                var591 = true;
                                            }
                                        } else {
                                            var591 = false;
                                        }
                                    } else {
                                        var591 = false;
                                    }
                                } else {
                                    var591 = false;
                                }
                            }
                            if (!var591) {
                                if (var6._level == null) {
                                    var593 = null;
                                } else {
                                    var593 = var6._level.map;
                                }
                                var595 = cast(null, Int);
                                wid7 = var593.wid;
                                var598 = var498 + var50 * var593.wid;
                                if (var598 >= var593.fastSpots.length) {
                                    var601 = false;
                                } else {
                                    var604 = var593.fastSpots[var598];
                                    if (var604 != null) {
                                        if (var595 > 31) {
                                            var608 = var604.high;
                                        } else {
                                            var608 = var604.low;
                                        }
                                        var601 = var608 & 1 << var595 != 0;
                                    } else {
                                        var601 = false;
                                    }
                                }
                            } else {
                                var601 = true;
                            }
                            if (!var601) {
                                var381 = false;
                                break;
                            }
                            var614 = var380 - var376;
                            var380 = var614;
                            if (var614 < 0) {
                                var50 += var51;
                                var380 += var373;
                            }
                        }
                    }
                    var103 = var381;
                }
            } else {
                var618 = var112;
                var619 = var126;
                var620 = var135;
                var621 = var146;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var112, var126) && var62(var135, var146)) {
                    var627 = var146 - var126;
                    var628 = var135 - var112;
                    var630 = (var627 < 0 ? -var627 : var627);
                    var632 = (var628 < 0 ? -var628 : var628);
                    var633 = var630 > var632;
                    if (var630 > var632) {
                        var618 = var126;
                        var619 = var112;
                        var620 = var146;
                        var621 = var135;
                    }
                    if (var620 < var618) {
                        var634 = var618;
                        var618 = var620;
                        var620 = var634;
                        var635 = var619;
                        var619 = var621;
                        var621 = var635;
                    }
                    var636 = var620 - var618;
                    var637 = var621 - var619;
                    var641 = Math.floor((var621 - var619 < 0 ? -var637 : var637));
                    var645 = Math.floor(var636 / 2.0);
                    var646 = var619;
                    var647 = (var619 < var621 ? 1 : -1);
                    var648 = true;
                    if (var633) {
                        var651 = var620 + 1;
                        for (var652 in var618...var651) {
                            if (!var62(var646, var652)) {
                                var648 = false;
                                break;
                            }
                            var655 = var645 - var641;
                            var645 = var655;
                            if (var655 < 0) {
                                var646 += var647;
                                var645 += var636;
                            }
                        }
                    } else {
                        var661 = var620 + 1;
                        for (var662 in var618...var661) {
                            if (!var62(var662, var646)) {
                                var648 = false;
                                break;
                            }
                            var665 = var645 - var641;
                            var645 = var665;
                            if (var665 < 0) {
                                var646 += var647;
                                var645 += var636;
                            }
                        }
                    }
                    var103 = var648;
                } else {
                    var103 = false;
                }
            }
        }
        if (!var103 || inf.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (a.isSuccess()) {
            var propsDuration: Float = cast(inf2.props.duration, Float);
            inf.setAffectS(8, propsDuration, true);
            if (inf == null) {
                var685 = this.dir;
            } else {
                var691 = this.cx + this.xr;
                var685 = ((inf.cx + inf.xr) * 24.0 < var691 * 24.0 ? -1 : 1);
            }
            inf.bump(var685 * 0.2, 0.3, null);
            var infCd: tool.Cooldown = inf.cd;
            var var711: Int = -2084569088 | (this.__uid & 2097151);
            var var719: Float = Math.ffloor(0.5 * inf.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = infCd.fastCheck.get(var711);
            if (get2 == null || !(var719 < get2.frames) || !false) {
                if (var719 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        infCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        infCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var719;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var711, var719);
                        infCd.fastCheck.set(var711, cdInst);
                        infCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("blink");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var maxDist: Null<Float> = inf3.props.distance;
        atk.addFrontRect(cast(maxDist, Float) - 8.0, 2.0, cast 8, null, null);
        var target: hl.NativeArray<tool.CPoint> = (cast ([null] : Array<tool.CPoint>) : hl.NativeArray<tool.CPoint>);
        atk.dynOnChargeStart = () -> {
        var var19: Float;
        var var20: Bool;
        var var70: Float;
        var var74: Bool;
        var var102: Float;
        var var106: Bool;
        var item2: tool.CPoint;
        var var133: Bool;
        var var161: Float;
        var var164: tool.DecisionHelper.DecisionElement;
        var item3: tool.CPoint;
        var aTarget3: Entity;
        var var190: Int;
        var var196: Float;
        var cx2: Int;
        var aTarget2: Entity;
        var var210: Entity;
        var var212: Int;
        var var218: Float;
        var var231: Bool;
        var var234: tool.DecisionHelper.DecisionElement;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.aTarget.get_pf().getPoints() : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var10 in 0...dhElementsCount) {
            if (!dh.all[var10].out) {
                var19 = this.cx - (dh.all[var10].item : tool.CPoint).cx;
                var20 = (var19 < 0.0 ? -var19 : var19) > cast(maxDist, Float);
            } else {
                var20 = false;
            }
            if (var20) {
                dh.all[var10].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var52 in 0...dhElementsCount2) {
            if (!dh.all[var52].out) {
                var70 = this.cx - (dh.all[var52].item : tool.CPoint).cx;
                var74 = (var70 < 0.0 ? -var70 : var70) <= 5.0;
            } else {
                var74 = false;
            }
            if (var74) {
                dh.all[var52].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var83 in 0...dhElementsCount3) {
            if (!dh.all[var83].out) {
                var102 = this.aTarget.cx - (dh.all[var83].item : tool.CPoint).cx;
                var106 = (var102 < 0.0 ? -var102 : var102) <= 1.0;
            } else {
                var106 = false;
            }
            if (var106) {
                dh.all[var83].out = true;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var115 in 0...dhElementsCount4) {
            if (!dh.all[var115].out) {
                item2 = dh.all[var115].item;
                var133 = !this.sightCheckCase(item2.cx, item2.cy, false, null);
            } else {
                var133 = false;
            }
            if (var133) {
                dh.all[var115].out = true;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var142 in 0...dhElementsCount5) {
            if (!dh.all[var142].out) {
                var161 = this.aTarget.cx - (dh.all[var142].item : tool.CPoint).cx;
                var164 = dh.all[var142];
                var164.score += -(var161 < 0.0 ? -var161 : var161);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var173 in 0...dhElementsCount6) {
            if (!dh.all[var173].out) {
                item3 = dh.all[var173].item;
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var190 = this.dir;
                } else {
                    var196 = this.cx + this.xr;
                    var190 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var196 * 24.0 ? -1 : 1);
                }
                if (var190 == -1) {
                    cx2 = item3.cx;
                    aTarget2 = this.aTarget;
                    if (aTarget2.cx >= cx2) {
                        var210 = this.aTarget;
                        if (var210 == null) {
                            var212 = this.dir;
                        } else {
                            var218 = this.cx + this.xr;
                            var212 = ((var210.cx + var210.xr) * 24.0 < var218 * 24.0 ? -1 : 1);
                        }
                        var231 = var212 == 1 && item3.cx < this.aTarget.cx;
                    } else {
                        var231 = true;
                    }
                } else {
                    var210 = this.aTarget;
                    if (var210 == null) {
                        var212 = this.dir;
                    } else {
                        var218 = this.cx + this.xr;
                        var212 = ((var210.cx + var210.xr) * 24.0 < var218 * 24.0 ? -1 : 1);
                    }
                    var231 = var212 == 1 && item3.cx < this.aTarget.cx;
                }
                var234 = dh.all[var173];
                var234.score += (var231 ? 3.0 : 0.0);
            }
        }
        var best: tool.CPoint = dh.getBest();
        var var242: hl.NativeArray<tool.CPoint> = target;
        var242[0] = best;
        var var24: tool.CPoint = target[0];
        if (var24 != null) {
            atk.playChargeSfx(null, null, false, 0.0, null);
        } else {
            atk.interrupt();
            atk.resetCoolDown();
        }
        return;
    };
        atk.canUseOn = (__lam0: Entity) -> __anon_27715(__ClosureCtx_12729.Ctx(this, maxDist), __lam0);
        atk.dynOnChargeComplete = () -> {
        var fx2: Fx;
        var var35: en.mob.Comboter;
        var var38: Float;
        var var51: Float;
        var var63: Float;
        var var74: Int;
        var var77: Float;
        var aTarget2: Entity;
        var var110: Float;
        var var112: Float;
        var var124: Float;
        var var140: Float;
        var var30: Bool;
        if (atk.canUse() && this.aTarget != null) {
            var var10: tool.CPoint = target[0];
            if (var10 != null) {
                atk.playReleaseSfx(null, null, false, 0.0, null);
                fx2 = this._level.fx;
                var35 = this;
                var38 = this.cx + this.xr;
                var51 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var63 = (target[0].cx + 0.5) * 24.0;
                var74 = (target[0].cy + 1) * 24;
                var77 = this.hei * 0.5;
                fx2.entityHorizontalTeleport(var35, var38 * 24.0, var51, var63, var74 - var77, 3250126);
                this.get_mvWalk().hJump(target[0].cx - this.cx, 0.0, 3.0, true);
                this.lockAiS(0.5);
                if (this.delayedVolte != null) {
                    this.onDelayedVolteCancel();
                    this.delayedVolte = null;
                }
                this.lookAt(this.aTarget);
                if (this.aTarget != null) {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var110 = 99999.0;
                    } else {
                        if (aTarget2 == null) {
                            var112 = 99999.0;
                        } else {
                            var124 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                            var140 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                            var112 = var124 * var124 + var140 * var140;
                        }
                        var110 = Math.sqrt(var112);
                    }
                    var30 = var110 <= 3.5;
                } else {
                    var30 = false;
                }
                if (var30) {
                    this._level.fx.customMask(13540416, 0.35, 0.04, 0.1, 0.15000000000000002, null);
                }
                return;
            }
        }
        return;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var2: Float = (this.aTarget != null ? 1.8 : 1.0);
        this.spr.get_anim().setStateAnimSpeed("walk", var2);
    }

    public override function behaviourAi(): Void {
        var var5: Int;
        var var3: Bool;
        var var31: Float;
        var var33: Float;
        var var40: Float;
        var var53: Float;
        var var16: Bool;
        super.behaviourAi();
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget2 == null) {
                var5 = this.dir;
            } else {
                var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var3 = dir2 == var5;
        } else {
            var3 = false;
        }
        if (var3 && super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var31 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var33 = 99999.0;
                } else {
                    var40 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var53 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var33 = var40 * var40 + var53 * var53;
                }
                var31 = Math.sqrt(var33);
            }
            var16 = var31 <= 3.0;
        } else {
            var16 = false;
        }
        if (var16) {
            this.move.stop();
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Comboter.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Comboter.__clid;
    }

    public static function __anon_27712(f: __ClosureCtx_12071_Comboter): Void {
        (switch (f) { case __ClosureCtx_12071_Comboter.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071_Comboter.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071_Comboter.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_27715(arg0: __ClosureCtx_12729, maxDist: Entity): Bool {
        var var3: Float;
        var var20: Float;
        var var36: Float;
        if (maxDist.get_pf() != null) {
            if (maxDist == null) {
                var3 = 99999.0;
            } else {
                var20 = (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).xr - (maxDist.cx + maxDist.xr);
                var36 = (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).yr - 0.020833333333333332 * (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).hei - (maxDist.cy + maxDist.yr - 0.020833333333333332 * maxDist.hei);
                var3 = var20 * var20 + var36 * var36;
            }
        } else {
            return false;
        }
        return var3 <= cast((switch (arg0) { case __ClosureCtx_12729.Ctx(_, __param): __param; }), Float) * cast((switch (arg0) { case __ClosureCtx_12729.Ctx(_, __param): __param; }), Float);
    }
}
