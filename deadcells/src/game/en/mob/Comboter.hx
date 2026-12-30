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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            slash0.playChargeSfx(null, null);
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
                    var45 = {var rpTmp: Float = var62; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (var42 < var45) {
                    this.bump(var28, 0.0, true);
                }
            }
            slash0.playReleaseSfx(null, null);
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
            var tr0_var9: level.LevelMap;
            var tr0_var129: level.LevelMap;
            var tr0_var16: level.LevelMap;
            var tr0_var215: level.LevelMap;
            var tr0_var41: level.LevelTypes.SpotFlags;
            var tr0_var231: level.LevelMap;
            var tr0_var35: level.LevelMap;
            var tr0_var322: level.LevelMap;
            var tr0_var332: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var tr0_var364: level.LevelMap;
            var tr0_var397: level.LevelMap;
            var tr0_var451: level.LevelMap;
            var tr0_var461: level.LevelTypes.SpotFlags;
            var tr0_var480: level.LevelMap;
            var tr0_var516: level.LevelMap;
            var tr0_var573: level.LevelMap;
            var tr0_var584: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = this_.cx;
                var tr0_eCy: Int = this_.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var98 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if (tr0_rtOwner0._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = tr0_rtOwner0._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        if (tr0_rtOwner0._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if (tr0_rtOwner0._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        var98 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        var98 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var98 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        var98 = tr0_var626;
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
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        var672 = ((this_.cx + this_.xr) * 24.0 < rpPosX ? -1 : 1);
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
        slash1.dynOnChargeStart = function(): Void { slash1.playChargeSfx(null, null); };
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
                    var45 = {var rpTmp: Float = var62; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (var42 < var45) {
                    this.bump(var28, 0.0, true);
                }
            }
            slash1.playReleaseSfx(null, null);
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
            var tr1_var9: level.LevelMap;
            var tr1_var129: level.LevelMap;
            var tr1_var16: level.LevelMap;
            var tr1_var215: level.LevelMap;
            var tr1_var41: level.LevelTypes.SpotFlags;
            var tr1_var231: level.LevelMap;
            var tr1_var35: level.LevelMap;
            var tr1_var322: level.LevelMap;
            var tr1_var332: level.LevelTypes.SpotFlags;
            var tr1_var354: Int;
            var tr1_var364: level.LevelMap;
            var tr1_var397: level.LevelMap;
            var tr1_var451: level.LevelMap;
            var tr1_var461: level.LevelTypes.SpotFlags;
            var tr1_var480: level.LevelMap;
            var tr1_var516: level.LevelMap;
            var tr1_var573: level.LevelMap;
            var tr1_var584: level.LevelTypes.SpotFlags;
            var tr1_var615: Int;
            var tr1_rtFlag0:Bool = false;
            var tr1_rtLimit0:Null<Int> = null;
            var tr1_rtOwner0:Entity = this;
            var tr1_var13: Bool;
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr1_var9 = null;
                } else {
                    tr1_var9 = this._level.map;
                }
                var tr1_eCx: Int = inf.cx;
                var tr1_eCy: Int = inf.cy;
                tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
            } else {
                tr1_var13 = false;
            }
            if (tr1_var13) {
                var98 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
            } else {
                var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                if (tr1_rtLimit0 != null) {
                    var tr1_var127: Int = tr1_var95;
                    var tr1_var29: Int = tr1_var106;
                    var tr1_var30: Int = tr1_var115;
                    var tr1_var31: Int = tr1_var126;
                    if (tr1_rtOwner0._level == null) {
                        tr1_var129 = null;
                    } else {
                        tr1_var129 = tr1_rtOwner0._level.map;
                    }
                    var tr1_var37: Bool;
                    if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var16 = null;
                            } else {
                                tr1_var16 = tr1_rtOwner0._level.map;
                            }
                            if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                    if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                        var tr1_rtIndex = tr1_var106 - 1;
                                        tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                    } else {
                                        tr1_var37 = true;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = false;
                        }
                    } else {
                        tr1_var37 = true;
                    }
                    var tr1_var40: Bool;
                    if (!tr1_var37) {
                        if (tr1_rtOwner0._level == null) {
                            tr1_var215 = null;
                        } else {
                            tr1_var215 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                        var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                        if (tr1_var220 >= tr1_var215.fastSpots.length) {
                            tr1_var40 = false;
                        } else {
                            tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                            if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                        }
                    } else {
                        tr1_var40 = true;
                    }
                    var tr1_var341: Bool;
                    if (tr1_var40) {
                        if (tr1_rtOwner0._level == null) {
                            tr1_var231 = null;
                        } else {
                            tr1_var231 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var44: Bool;
                        if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var35 = null;
                                } else {
                                    tr1_var35 = tr1_rtOwner0._level.map;
                                }
                                if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                    if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                        if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                            var tr1_rtIndex = tr1_var126 - 1;
                                            tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                        } else {
                                            tr1_var44 = true;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = false;
                            }
                        } else {
                            tr1_var44 = true;
                        }
                        var tr1_var45: Bool;
                        if (!tr1_var44) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var322 = null;
                            } else {
                                tr1_var322 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                            if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                tr1_var45 = false;
                            } else {
                                tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                            }
                        } else {
                            tr1_var45 = true;
                        }
                        tr1_var341 = !tr1_var45;
                    } else {
                        tr1_var341 = true;
                    }
                    if (tr1_var341) {
                        var98 = false;
                    } else {
                        var tr1_var344: Int = tr1_var126 - tr1_var106;
                        var tr1_var345: Int = tr1_var115 - tr1_var95;
                        var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                        var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                        var tr1_var350: Bool = tr1_var347 > tr1_var349;
                        if (tr1_var350) {
                            tr1_var127 = tr1_var106;
                            tr1_var29 = tr1_var95;
                            tr1_var30 = tr1_var126;
                            tr1_var31 = tr1_var115;
                        }
                        if (tr1_var30 < tr1_var127) {
                            var tr1_var351: Int = tr1_var127;
                            tr1_var127 = tr1_var30;
                            tr1_var30 = tr1_var351;
                            var tr1_var352: Int = tr1_var29;
                            tr1_var29 = tr1_var31;
                            tr1_var31 = tr1_var352;
                        }
                        var tr1_var353: Int = tr1_var30 - tr1_var127;
                        var tr1_var354: Int = tr1_var31 - tr1_var29;
                        var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                        var tr1_var356: Int = Math.floor(tr1_var356T);
                        var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                        var tr1_var49: Int = tr1_var29;
                        var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                        var tr1_var361: Bool = true;
                        if (tr1_var350) {
                            for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var364 = null;
                                } else {
                                    tr1_var364 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var58: Bool;
                                if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var397 = null;
                                        } else {
                                            tr1_var397 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                            if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                    var tr1_rtIndex = tr1_var362 - 1;
                                                    tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                } else {
                                                    tr1_var58 = true;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = false;
                                    }
                                } else {
                                    tr1_var58 = true;
                                }
                                var tr1_var60: Bool;
                                if (!tr1_var58) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var451 = null;
                                    } else {
                                        tr1_var451 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                    if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                        tr1_var60 = false;
                                    } else {
                                        tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                        if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                    }
                                } else {
                                    tr1_var60 = true;
                                }
                                if (!tr1_var60) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var tr1_var471: Int = tr1_var360 - tr1_var356;
                                tr1_var360 = tr1_var471;
                                if (tr1_var471 < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += tr1_var353;
                                }
                            }
                        } else {
                            for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var480 = null;
                                } else {
                                    tr1_var480 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var571: Bool;
                                if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var516 = null;
                                        } else {
                                            tr1_var516 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                            if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                    var tr1_rtIndex = tr1_var49 - 1;
                                                    tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                } else {
                                                    tr1_var571 = true;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = false;
                                    }
                                } else {
                                    tr1_var571 = true;
                                }
                                var tr1_var581: Bool;
                                if (!tr1_var571) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var573 = null;
                                    } else {
                                        tr1_var573 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                    if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                        tr1_var581 = false;
                                    } else {
                                        tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                        if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                    }
                                } else {
                                    tr1_var581 = true;
                                }
                                if (!tr1_var581) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var tr1_var594: Int = tr1_var360 - tr1_var356;
                                tr1_var360 = tr1_var594;
                                if (tr1_var594 < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += tr1_var353;
                                }
                            }
                        }
                        var98 = tr1_var361;
                    }
                } else {
                    var tr1_var598: Int = tr1_var95;
                    var tr1_var599: Int = tr1_var106;
                    var tr1_var600: Int = tr1_var115;
                    var tr1_var601: Int = tr1_var126;
                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                        var98 = false;
                    } else {
                        var tr1_var605: Int = tr1_var126 - tr1_var106;
                        var tr1_var606: Int = tr1_var115 - tr1_var95;
                        var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                        var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                        var tr1_var611: Bool = tr1_var608 > tr1_var610;
                        if (tr1_var611) {
                            tr1_var598 = tr1_var106;
                            tr1_var599 = tr1_var95;
                            tr1_var600 = tr1_var126;
                            tr1_var601 = tr1_var115;
                        }
                        if (tr1_var600 < tr1_var598) {
                            var tr1_var612: Int = tr1_var598;
                            tr1_var598 = tr1_var600;
                            tr1_var600 = tr1_var612;
                            var tr1_var613: Int = tr1_var599;
                            tr1_var599 = tr1_var601;
                            tr1_var601 = tr1_var613;
                        }
                        var tr1_var614: Int = tr1_var600 - tr1_var598;
                        var tr1_var615: Int = tr1_var601 - tr1_var599;
                        var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                        var tr1_var619: Int = Math.floor(tr1_var619T);
                        var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                        var tr1_var624: Int = tr1_var599;
                        var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                        var tr1_var626: Bool = true;
                        if (tr1_var611) {
                            for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(tr1_var624, tr1_var630)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var tr1_var633: Int = tr1_var623 - tr1_var619;
                                tr1_var623 = tr1_var633;
                                if (tr1_var633 < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += tr1_var614;
                                }
                            }
                        } else {
                            for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(tr1_var640, tr1_var624)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var tr1_var643: Int = tr1_var623 - tr1_var619;
                                tr1_var623 = tr1_var643;
                                if (tr1_var643 < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += tr1_var614;
                                }
                            }
                        }
                        var98 = tr1_var626;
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
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        var672 = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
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
            slash2.playChargeSfx(null, null);
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 0.6, (this.cy + this.yr) * 24.0 - 72.0, inf2.charge, 10862801);
            return;
        };
        slash2.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        var shockWaveHit: ((Float, Float) -> Void) = (inf, x) -> {
            var cdInst: tool.Cooldown.CdInst;
            var propsDuration: Float;
            this._level.fx.groundExplosion(inf, x, 13117457, cast 0);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var36: tool.Team = this._team;
                e = var36.opponentsIterator.reset(var36);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var var43: Float = (e1.cx + e1.xr) * 24.0 - inf;
                if ((var43 < 0.0 ? -var43 : var43) <= 14.399999999999999 && x >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0 && x - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0) <= 72.0 && !e1.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
                    var e1Cd: tool.Cooldown = e1.cd;
                    var var83: Int = -2084569088 | (this.__uid & 2097151);
                    var var91: Float = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst = e1Cd.fastCheck.get(var83);
                    if (get2 != null && var91 < get2.frames && false) {} else {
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
                        e1.setAffectS(8, cast(inf2.props.duration, Float), true);
                        var var113: Int;
                        if (e1 == null) {
                            var113 = this.dir;
                        } else {
                            var rpPosX = (this.cx + this.xr) * 24.0;
                            var113 = ((e1.cx + e1.xr) * 24.0 < rpPosX ? -1 : 1);
                        }
                        e1.bump(var113 * 0.2, 0.3, null);
                    }
                }
            }
            return;
        };
        slash2.dynOnChargeComplete = () -> {
            var var70: Float;
            var var73: Int;
            var pf: Platform;
            var cx2: Int;
            var var103: en.mob.Comboter;
            var var106: en.mob.Comboter;
            var var31: LevelMap;
            var var39: (Void -> Void);
            this._level.viewport.shakeS(0.0, 0.5, 0.8);
            var var46: Float = this.dir * 0.35;
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var var51: Int = (var46 > 0.0 ? 1 : -1);
                var var61: Float = 0.5 + (this.dx + this.bdx + (var46 < 0.0 ? -var46 : var46)) * 5.0;
                var var64: Float;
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
                    var64 = {var rpTmp: Float = ((var70 - var73) : Float); rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (var61 < var64) {
                    this.bump(var46, 0.0, true);
                }
            }
            slash2.playReleaseSfx(null, null);
            for(o in 1...({var var90:Float = cast(inf2.props.distance, Float) + 2.0;Std.int(var90 > 0.0 ? var90+0.5 : var90 < 0.0 ? var90-0.5 : 0.0);})) {
                var var27: LevelMap;
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                var var105 = this.cx + this.dir * o; var var108 = this.cy + 1;
                var var148: Bool;
                if (var27.hasColl(var105, var108)) {
                    if (this._level == null) {
                        var31 = null;
                    } else {
                        var31 = this._level.map;
                    }
                    var var131: Int = this.cx + this.dir * o;
                    var cy3: Int = this.cy;
                    var148 = !(var31.hasColl(var131, cy3));
                } else {
                    var148 = false;
                }
                if(var148) {
                    var wave = shockWaveHit; var px = (this.cx + o*this.dir + 0.5)*24.0; var py = (this.cy+this.yr)*24.0;
                    var39 = () -> wave(px,py);
                    slash2.delayer.addS(null, var39, 0.1 * o / (cast(inf2.props.distance, Float) + 1.0));} else break;
            }
            return;
        };
        slash2.dynOnTouchEntity = (inf) -> {
            var var14: Bool;
            var var10: LevelMap;
            var var103: Bool;
            var var30: Int;
            var var31: Int;
            var var32: Int;
            var var17: LevelMap;
            var var38: Bool;
            var var235: LevelMap;
            var var240: Int;
            var var41: Bool;
            var var42: SpotFlags;
            var var245: Int;
            var var36: LevelMap;
            var var45: Bool;
            var var342: LevelMap;
            var var347: Int;
            var var46: Bool;
            var var356: Int;
            var var364: Int;
            var var365: Int;
            var var367: Int;
            var var369: Int;
            var var371: Int;
            var var376: Int;
            var var50: Int;
            var var51: Int;
            var var53: Int;
            var wid2: Int;
            var wid3: Int;
            var var59: Bool;
            var var471: LevelMap;
            var wid4: Int;
            var var476: Int;
            var var61: Bool;
            var var485: Int;
            var wid5: Int;
            var wid6: Int;
            var var593: LevelMap;
            var wid7: Int;
            var var608: Int;
            var var614: Int;
            var var62: ((Int, Int) -> Bool);
            var var627: Int;
            var var628: Int;
            var var630: Int;
            var var632: Int;
            var var636: Int;
            var var641: Int;
            var var646: Int;
            var var647: Int;
            var cdInst: tool.Cooldown.CdInst;
            var tr2_var9: level.LevelMap;
            var tr2_var129: level.LevelMap;
            var tr2_var16: level.LevelMap;
            var tr2_var215: level.LevelMap;
            var tr2_var41: level.LevelTypes.SpotFlags;
            var tr2_var231: level.LevelMap;
            var tr2_var35: level.LevelMap;
            var tr2_var322: level.LevelMap;
            var tr2_var332: level.LevelTypes.SpotFlags;
            var tr2_var354: Int;
            var tr2_var364: level.LevelMap;
            var tr2_var397: level.LevelMap;
            var tr2_var451: level.LevelMap;
            var tr2_var461: level.LevelTypes.SpotFlags;
            var tr2_var480: level.LevelMap;
            var tr2_var516: level.LevelMap;
            var tr2_var573: level.LevelMap;
            var tr2_var584: level.LevelTypes.SpotFlags;
            var tr2_var615: Int;
            var tr2_rtFlag0:Bool = false;
            var tr2_rtLimit0:Null<Int> = null;
            var tr2_rtOwner0:Entity = this;
            var tr2_var13: Bool;
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr2_var9 = null;
                } else {
                    tr2_var9 = this._level.map;
                }
                var tr2_eCx: Int = inf.cx;
                var tr2_eCy: Int = inf.cy;
                tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
            } else {
                tr2_var13 = false;
            }
            if (tr2_var13) {
                var103 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
            } else {
                var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr2_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                var tr2_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                if (tr2_rtLimit0 != null) {
                    var tr2_var127: Int = tr2_var95;
                    var tr2_var29: Int = tr2_var106;
                    var tr2_var30: Int = tr2_var115;
                    var tr2_var31: Int = tr2_var126;
                    if (tr2_rtOwner0._level == null) {
                        tr2_var129 = null;
                    } else {
                        tr2_var129 = tr2_rtOwner0._level.map;
                    }
                    var tr2_var37: Bool;
                    if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var16 = null;
                            } else {
                                tr2_var16 = tr2_rtOwner0._level.map;
                            }
                            if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                                if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                    if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                        var tr2_rtIndex = tr2_var106 - 1;
                                        tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                    } else {
                                        tr2_var37 = true;
                                    }
                                } else {
                                    tr2_var37 = false;
                                }
                            } else {
                                tr2_var37 = false;
                            }
                        } else {
                            tr2_var37 = false;
                        }
                    } else {
                        tr2_var37 = true;
                    }
                    var tr2_var40: Bool;
                    if (!tr2_var37) {
                        if (tr2_rtOwner0._level == null) {
                            tr2_var215 = null;
                        } else {
                            tr2_var215 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                        var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                        if (tr2_var220 >= tr2_var215.fastSpots.length) {
                            tr2_var40 = false;
                        } else {
                            tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                            if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                        }
                    } else {
                        tr2_var40 = true;
                    }
                    var tr2_var341: Bool;
                    if (tr2_var40) {
                        if (tr2_rtOwner0._level == null) {
                            tr2_var231 = null;
                        } else {
                            tr2_var231 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var44: Bool;
                        if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                            if (tr2_rtFlag0) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var35 = null;
                                } else {
                                    tr2_var35 = tr2_rtOwner0._level.map;
                                }
                                if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                    if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                        if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                            var tr2_rtIndex = tr2_var126 - 1;
                                            tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                        } else {
                                            tr2_var44 = true;
                                        }
                                    } else {
                                        tr2_var44 = false;
                                    }
                                } else {
                                    tr2_var44 = false;
                                }
                            } else {
                                tr2_var44 = false;
                            }
                        } else {
                            tr2_var44 = true;
                        }
                        var tr2_var45: Bool;
                        if (!tr2_var44) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var322 = null;
                            } else {
                                tr2_var322 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                            var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                            if (tr2_var327 >= tr2_var322.fastSpots.length) {
                                tr2_var45 = false;
                            } else {
                                tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                                if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                            }
                        } else {
                            tr2_var45 = true;
                        }
                        tr2_var341 = !tr2_var45;
                    } else {
                        tr2_var341 = true;
                    }
                    if (tr2_var341) {
                        var103 = false;
                    } else {
                        var tr2_var344: Int = tr2_var126 - tr2_var106;
                        var tr2_var345: Int = tr2_var115 - tr2_var95;
                        var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                        var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                        var tr2_var350: Bool = tr2_var347 > tr2_var349;
                        if (tr2_var350) {
                            tr2_var127 = tr2_var106;
                            tr2_var29 = tr2_var95;
                            tr2_var30 = tr2_var126;
                            tr2_var31 = tr2_var115;
                        }
                        if (tr2_var30 < tr2_var127) {
                            var tr2_var351: Int = tr2_var127;
                            tr2_var127 = tr2_var30;
                            tr2_var30 = tr2_var351;
                            var tr2_var352: Int = tr2_var29;
                            tr2_var29 = tr2_var31;
                            tr2_var31 = tr2_var352;
                        }
                        var tr2_var353: Int = tr2_var30 - tr2_var127;
                        var tr2_var354: Int = tr2_var31 - tr2_var29;
                        var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                        var tr2_var356: Int = Math.floor(tr2_var356T);
                        var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                        var tr2_var49: Int = tr2_var29;
                        var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                        var tr2_var361: Bool = true;
                        if (tr2_var350) {
                            for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var364 = null;
                                } else {
                                    tr2_var364 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var58: Bool;
                                if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var397 = null;
                                        } else {
                                            tr2_var397 = tr2_rtOwner0._level.map;
                                        }
                                        if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                            if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                                if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                    var tr2_rtIndex = tr2_var362 - 1;
                                                    tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                                } else {
                                                    tr2_var58 = true;
                                                }
                                            } else {
                                                tr2_var58 = false;
                                            }
                                        } else {
                                            tr2_var58 = false;
                                        }
                                    } else {
                                        tr2_var58 = false;
                                    }
                                } else {
                                    tr2_var58 = true;
                                }
                                var tr2_var60: Bool;
                                if (!tr2_var58) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var451 = null;
                                    } else {
                                        tr2_var451 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                    if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                        tr2_var60 = false;
                                    } else {
                                        tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                        if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                    }
                                } else {
                                    tr2_var60 = true;
                                }
                                if (!tr2_var60) {
                                    tr2_var361 = false;
                                    break;
                                }
                                var tr2_var471: Int = tr2_var360 - tr2_var356;
                                tr2_var360 = tr2_var471;
                                if (tr2_var471 < 0) {
                                    tr2_var49 += tr2_var50;
                                    tr2_var360 += tr2_var353;
                                }
                            }
                        } else {
                            for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var480 = null;
                                } else {
                                    tr2_var480 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var571: Bool;
                                if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var516 = null;
                                        } else {
                                            tr2_var516 = tr2_rtOwner0._level.map;
                                        }
                                        if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                            if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                                if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                    var tr2_rtIndex = tr2_var49 - 1;
                                                    tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                                } else {
                                                    tr2_var571 = true;
                                                }
                                            } else {
                                                tr2_var571 = false;
                                            }
                                        } else {
                                            tr2_var571 = false;
                                        }
                                    } else {
                                        tr2_var571 = false;
                                    }
                                } else {
                                    tr2_var571 = true;
                                }
                                var tr2_var581: Bool;
                                if (!tr2_var571) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var573 = null;
                                    } else {
                                        tr2_var573 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                    if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                        tr2_var581 = false;
                                    } else {
                                        tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                        if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                    }
                                } else {
                                    tr2_var581 = true;
                                }
                                if (!tr2_var581) {
                                    tr2_var361 = false;
                                    break;
                                }
                                var tr2_var594: Int = tr2_var360 - tr2_var356;
                                tr2_var360 = tr2_var594;
                                if (tr2_var594 < 0) {
                                    tr2_var49 += tr2_var50;
                                    tr2_var360 += tr2_var353;
                                }
                            }
                        }
                        var103 = tr2_var361;
                    }
                } else {
                    var tr2_var598: Int = tr2_var95;
                    var tr2_var599: Int = tr2_var106;
                    var tr2_var600: Int = tr2_var115;
                    var tr2_var601: Int = tr2_var126;
                    var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                        var103 = false;
                    } else {
                        var tr2_var605: Int = tr2_var126 - tr2_var106;
                        var tr2_var606: Int = tr2_var115 - tr2_var95;
                        var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                        var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                        var tr2_var611: Bool = tr2_var608 > tr2_var610;
                        if (tr2_var611) {
                            tr2_var598 = tr2_var106;
                            tr2_var599 = tr2_var95;
                            tr2_var600 = tr2_var126;
                            tr2_var601 = tr2_var115;
                        }
                        if (tr2_var600 < tr2_var598) {
                            var tr2_var612: Int = tr2_var598;
                            tr2_var598 = tr2_var600;
                            tr2_var600 = tr2_var612;
                            var tr2_var613: Int = tr2_var599;
                            tr2_var599 = tr2_var601;
                            tr2_var601 = tr2_var613;
                        }
                        var tr2_var614: Int = tr2_var600 - tr2_var598;
                        var tr2_var615: Int = tr2_var601 - tr2_var599;
                        var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                        var tr2_var619: Int = Math.floor(tr2_var619T);
                        var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                        var tr2_var624: Int = tr2_var599;
                        var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                        var tr2_var626: Bool = true;
                        if (tr2_var611) {
                            for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                                if (!tr2_var61(tr2_var624, tr2_var630)) {
                                    tr2_var626 = false;
                                    break;
                                }
                                var tr2_var633: Int = tr2_var623 - tr2_var619;
                                tr2_var623 = tr2_var633;
                                if (tr2_var633 < 0) {
                                    tr2_var624 += tr2_var625;
                                    tr2_var623 += tr2_var614;
                                }
                            }
                        } else {
                            for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                                if (!tr2_var61(tr2_var640, tr2_var624)) {
                                    tr2_var626 = false;
                                    break;
                                }
                                var tr2_var643: Int = tr2_var623 - tr2_var619;
                                tr2_var623 = tr2_var643;
                                if (tr2_var643 < 0) {
                                    tr2_var624 += tr2_var625;
                                    tr2_var623 += tr2_var614;
                                }
                            }
                        }
                        var103 = tr2_var626;
                    }
                }
            }
            if (!var103 || inf.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
            if (a.isSuccess()) {
                inf.setAffectS(8, cast(inf2.props.duration, Float), true);
                var var685: Int;
                if (inf == null) {
                    var685 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    var685 = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                inf.bump(var685 * 0.2, 0.3, null);
                var infCd: tool.Cooldown = inf.cd;
                infCd._setF(((-2084569088 | (this.__uid & 2097151)) : Int), 0.5 * inf.cd.baseFps, false);
            }
            return;
        };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("blink");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var maxDist: Null<Float> = inf3.props.distance;
        atk.addFrontRect(cast(maxDist, Float) - 8.0, 2.0, cast 8, null, null);
        var target:tool.CPoint=null;
        atk.dynOnChargeStart = () -> {
            var var20: Bool;
            var var70: Float;
            var var74: Bool;
            var var106: Bool;
            var cx2: Int;
            var aTarget2: Entity;
            var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast this.aTarget.get_pf().getPoints() : Array<tool.CPoint>));
            for (var10 in 0...dh.elementsCount) {
                if (!dh.all[var10].out) {
                    var var19: Float = this.cx - (dh.all[var10].item : tool.CPoint).cx;
                    var20 = (var19 < 0.0 ? -var19 : var19) > cast(maxDist, Float);
                } else {
                    var20 = false;
                }
                if (var20) {
                    dh.all[var10].out = true;
                }
            }
            for (var52 in 0...dh.elementsCount) {
                if (!dh.all[var52].out) {
                    var var70:Float = this.cx - (dh.all[var52].item : tool.CPoint).cx;
                    var74 = (var70 < 0.0 ? -var70 : var70) <= 5.0;
                } else {
                    var74 = false;
                }
                if (var74) {
                    dh.all[var52].out = true;
                }
            }
            for (var83 in 0...dh.elementsCount) {
                if (!dh.all[var83].out) {
                    var var102: Float = this.aTarget.cx - (dh.all[var83].item : tool.CPoint).cx;
                    var106 = (var102 < 0.0 ? -var102 : var102) <= 1.0;
                } else {
                    var106 = false;
                }
                if (var106) {
                    dh.all[var83].out = true;
                }
            }
            dh.remove(function(element1) return !this.sightCheckCase(element1.cx, element1.cy, (null:Null<Int>)));
            dh.score(function(element2) {
                var var161: Float = this.aTarget.cx - element2.cx;
                return -(var161 < 0.0 ? -var161 : var161);
            });
            dh.score(function(element3) {
                var aTarget3: Entity = this.aTarget;
                var var190: Int;
                if (aTarget3 == null) {
                    var190 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    var190 = ((aTarget3.cx + aTarget3.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                var var210: Entity;
                var var212: Int;
                var var218: Float;
                var var231: Bool;
                var231 = var190 == -1 && element3.cx > this.aTarget.cx || {var210=this.aTarget;
                    if (var210==null) var212=this.dir; else {
                        var rpPosX = (this.cx + this.xr)*24.0;
                        var212 = ((var210.cx + var210.xr)*24.0 < rpPosX ? -1:1);
                    }
                    var212==1 && element3.cx < this.aTarget.cx;};
                return var231 ? 3.0 : 0.0;
            });
            var best: tool.CPoint = dh.getBest();
            target = best;
            var var24: tool.CPoint = target;
            if (var24 != null) {
                atk.playChargeSfx(null, null);
            } else {
                atk.interrupt();
                atk.resetCoolDown();
            }
            return;
        };
        atk.canUseOn = function(__lam0: Entity): Bool {
            var var3: Float;
            if (__lam0.get_pf() != null) {
                if (__lam0 == null) {
                    var3 = 99999.0;
                } else {
                    var scale = 0.020833333333333332;
                    var var20: Float = this.cx + this.xr - (__lam0.cx + __lam0.xr);
                    var var36: Float = this.cy + this.yr - scale * this.hei - (__lam0.cy + __lam0.yr - scale * __lam0.hei);
                    var3 = var20 * var20 + var36 * var36;
                }
                return var3 <= cast(maxDist, Float) * cast(maxDist, Float);
            } else {
                return false;
            }
        };
        atk.dynOnChargeComplete = () -> {
            var var38: Float;
            var var51: Float;
            var var74: Int;
            var aTarget2: Entity;
            var var112: Float;
            var var30: Bool;
            if (!atk.canUse() || this.aTarget == null || target == null) return;
            atk.playReleaseSfx(null, null);
            this._level.fx.entityHorizontalTeleport(this, (this.cx+this.xr)*24.0, (this.cy+this.yr)*24.0-this.hei*0.5, (target.cx+0.5)*24.0, (target.cy+1)*24-this.hei*0.5, 3250126);
            this.get_mvWalk().hJump(target.cx - this.cx, 0.0, 3.0, true);
            this.lockAiS(0.5);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
            if (this.aTarget != null) {
                aTarget2 = this.aTarget;
                var var110: Float;
                if (aTarget2 == null) {
                    var110 = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        var112 = 99999.0;
                    } else {
                        var scale = 0.020833333333333332;
                        var var124: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var var140: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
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
            return;
        };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var2: Float = (this.aTarget != null ? 1.8 : 1.0);
        this.spr.get_anim().setStateAnimSpeed("walk", var2);
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        var var3: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir2: Int = this.dir;
            var var5: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var3 = dir2 == var5;
        } else {
            var3 = false;
        }
        var var16: Bool;
        if (var3 && super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var var31: Float;
            if (aTarget3 == null) {
                var31 = 99999.0;
            } else {
                var var33: Float;
                if (aTarget3 == null) {
                    var33 = 99999.0;
                } else {
                    var var40: Float;
                    var40 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var var53: Float;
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
        if (maxDist.get_pf() != null) {
            if (maxDist == null) {
                var3 = 99999.0;
            } else {
                var var20: Float;
                var20 = (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).xr - (maxDist.cx + maxDist.xr);
                var var36: Float;
                var36 = (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).yr - 0.020833333333333332 * (switch (arg0) { case __ClosureCtx_12729.Ctx(__param, _): __param; }).hei - (maxDist.cy + maxDist.yr - 0.020833333333333332 * maxDist.hei);
                var3 = var20 * var20 + var36 * var36;
            }
        } else {
            return false;
        }
        return var3 <= cast((switch (arg0) { case __ClosureCtx_12729.Ctx(_, __param): __param; }), Float) * cast((switch (arg0) { case __ClosureCtx_12729.Ctx(_, __param): __param; }), Float);
    }
}
