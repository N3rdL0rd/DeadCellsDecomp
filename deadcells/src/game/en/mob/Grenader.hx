// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

enum __ClosureCtx_13100 {
    Ctx(arg0: Array<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.Grenader, arg3: Array<Int>, arg4: Array<Int>);
}

enum __ClosureCtx_13105 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Grenader);
}

class Grenader extends en.Mob {
    public static var __eclids: Array<Int> = [3218, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Grenader);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Grenader", dmgTier, lifeTier);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Grenader {
        var e: en.mob.Grenader = new en.mob.Grenader(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/grenadier.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/grenadier_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var33: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var33;
        spr2.posChanged = true;
        spr2.scaleY = var33;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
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
        var tLocked: Array<Bool> = [false];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 8.0, cast 2, true);
        atk.canUse = function(): Bool {
        var var2: LevelMap;
        var var23: LevelMap;
        var arg0Cx: Int;
        var var25: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var var48: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var59: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                arg0Cx = this.cx;
                var25 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var23.wid || var25 < 0 || var25 >= var23.hei || var23.collisions[arg0Cx + var25 * var23.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    if (arg0Yr >= var8.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        return true;
                    }
                }
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                } else {
                    return false;
                }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < var48.wid && arg0Cy >= 0 && arg0Cy < var48.hei) {
                    var59 = var48.collisions[arg0Cx2 + arg0Cy * var48.wid];
                } else {
                    return false;
                }
                return var59 & 512 != 0;
            }
        }
        return false;
    };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var var7_: Array<Dynamic> = tLocked;
        var7_[0] = false;
        var aTargetCy: Int = this.aTarget.cy;
        var var15: Array<Int> = var7;
        var15[0] = this.aTarget.cx;
        var var35: Array<Int> = var4;
        var35[0] = aTargetCy;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = function(__lam0: Float): Void { __anon_28002(__ClosureCtx_13100.Ctx(tLocked, atk, this, var7, var4), __lam0); };
        atk.dynOnAnnounce = () -> {
        var var1: Array<Dynamic> = tLocked;
        var1[0] = true;
        var var31: Int = (((var7[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        this.dir = var31;
        return;
    };
        atk.dynOnAttackAnim = function(): Void { __anon_28004(__ClosureCtx_13105.Ctx(atk, this)); };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gCd: tool.Cooldown = g.cd;
        var var32: Float = Math.ffloor(cast(inf.props.triggerDelay, Float) * (this.elite ? 0.7 : 1.0) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
        if (get2 == null || !(var32 < get2.frames) || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var32);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        g.throwUsingFakePhysics(var7[0], var4[0]);
        g.onTrigger = () -> this.explosion(inf, g, 1.0);
        return;
    };
        atk.dynNeedFacing = function(): Bool {
        var var16: Float;
        var var4: Float = this.aTarget.cy - this.cy;
        if ((var4 < 0.0 ? -var4 : var4) >= 2.0) {
            var var15: Float = this.cx - this.aTarget.cx;
            var16 = (var15 < 0.0 ? -var15 : var15);
        } else {
            return false;
        }
        return var16 >= 2.0;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play("backDash", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            var var13: AnimInstance = play2.stack[play2.stack.length - 1];
            var propsSpeed: Null<Float> = inf1.props.speed;
            var13.speed = cast(propsSpeed, Float);
        }
        return;
    };
        s.dynOnExecute = (inf) -> {
        var var14: Int;
        var cdInst: tool.Cooldown.CdInst;
        s.playReleaseSfx(null, null, false, 0.0, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var14 = this.dir;
        } else {
            var var34: Float = this.cx + this.xr;
            var14 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var34 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast(inf1.props.distance, Float);
        mvWalk.hJump(-var14 * propsDistance, 0.5, 0.75, false);
        var cd2: tool.Cooldown = this.cd;
        var var59: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(562036736);
        if (get2 == null || !(var59 < get2.frames) || !false) {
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
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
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
            oldSkill = super.getOldSkill("grenade");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "grenade";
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

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(562036736)) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        }
    }

    public function explosion(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, g: en.Grenade, feedBack: Float): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var73: Float;
        var var79: Float;
        var var88: Float;
        var var94: Float;
        var var102: Float;
        var var28: Bool;
        var var112: Int;
        var var133: Float;
        var var46: String;
        var var41: Array<Float>;
        var var150: Float;
        var var159: Float;
        var var164: Float;
        var var177: Float;
        var var190: Float;
        var var208: Float;
        var var224: Float;
        var var232: Float;
        var var265: Float;
        var var267: Float;
        var var277: Float;
        var var290: Float;
        var var296: Float;
        var var298: Bool;
        var r: Float = inf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(feedBack, feedBack, 0.5 * feedBack);
        if (this._team == null) {
            e = null;
        } else {
            var var68: tool.Team = this._team;
            e = var68.opponentsIterator.reset(var68);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var73 = 99999.0;
                } else {
                    var79 = (g.cx + g.xr) * 24.0;
                    var88 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var94 = (e1.cx + e1.xr) * 24.0;
                    var102 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var73 = (var79 - var94) * (var79 - var94) + (var88 - var102) * (var88 - var102);
                }
                var28 = var73 <= r * r;
            } else {
                var28 = false;
            }
            if (var28) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var112 = g.dir;
                    } else {
                        var112 = ((e1.cx + e1.xr) * 24.0 < (g.cx + g.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(var112 * 0.3, -0.2, null);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        if (infPower == null) {
            var133 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(infPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var133 = cast(infPower, Float);
                case TBool:
                    var133 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var133 = 0.0;
                        } else {
                            if (infPower == null) {
                                var46 = null;
                            } else {
                                var46 = Std.string(infPower);
                            }
                            var133 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                        }
                    } else {
                        var41 = infPower;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var150 = var41[0];
                                if (null == null) {
                                    var159 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var164 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var164;
                                    var159 = 0.9 + ((Std.int(var164) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var177 = var150 * var159;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var190 = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0)));
                                } else {
                                    var190 = var177;
                                }
                                var133 = var190;
                            } else {
                                var133 = var41[0];
                            }
                        } else {
                            if (false) {
                                var133 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var208 = var41[0];
                                    var133 = var208 + Math.random() * (var41[1] - var208);
                                } else {
                                    var224 = var41[0];
                                    var232 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var232;
                                    var133 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var224);
                                }
                            }
                        }
                    }
                default:
                    var133 = 0.0;
            }
        }
        if (!(0.0 >= var133) && g._level != null) {
            for (var21 in g._level.listCurrentQuadElements) {
                if (var21 == null) {
                    var265 = 99999.0;
                } else {
                    if (var21 == null) {
                        var267 = 99999.0;
                    } else {
                        var277 = g.cx + g.xr - (var21.cx + var21.xr);
                        var290 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var267 = var277 * var277 + var290 * var290;
                    }
                    var265 = Math.sqrt(var267);
                }
                if (var265 < infRadius) {
                    var296 = var133 * g.getIntensityFromDist(var21, infRadius);
                    if (var296 <= 0.0) {
                        continue;
                    }
                    var298 = true;
                    if (g.parent != null) {
                        var298 = Std.is(g.parent, en.Hero);
                    }
                    if (var298) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var296, null, var21);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var296, null, var21);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var38: Float;
        var var39: Float;
        var var46: Float;
        var var59: Float;
        var oldSkill: OldSkill;
        var var67: Bool;
        var var71: Float;
        var aTarget4: Entity;
        var var77: Float;
        var var79: Float;
        var var89: Float;
        var var102: Float;
        var aTarget5: Entity;
        var var109: Int;
        var var124: Float;
        var var128: Float;
        var var131: Int;
        var pf2: Platform;
        var var139: Float;
        var aTarget6: Entity;
        var var152: Float;
        var var154: Float;
        var var164: Float;
        var var178: Float;
        var aTarget2: Entity;
        var var185: Int;
        var var200: Float;
        var var204: Float;
        var var207: Int;
        var pf3: Platform;
        var var216: Float;
        var move2: tool.AutoMove;
        var pf4: Platform;
        var aTarget7: Entity;
        var var231: Int;
        var var245: Int;
        var pf: Platform;
        var aTargetCx: Int;
        var pf5: Platform;
        var var36: Bool;
        var aTargetCx2: Int;
        var var292: Entity;
        var var293: Int;
        var var308: Float;
        var var312: Float;
        var var315: Int;
        var var316: Platform;
        var var324: Float;
        var var328: tool.AutoMove;
        var var329: Platform;
        var var330: Entity;
        var var331: Int;
        var var345: Int;
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var safeDist: Float = (cast 11) * 0.6;
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var38 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var39 = 99999.0;
                } else {
                    var46 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var39 = var46 * var46 + var59 * var59;
                }
                var38 = Math.sqrt(var39);
            }
            if (var38 >= safeDist) {
                oldSkill = super.getOldSkill("grenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grenade";
                }
                var67 = Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null;
            } else {
                var67 = false;
            }
            if (var67) {
                this.move.stop();
            } else {
                var71 = this.cy - this.aTarget.cy;
                if ((var71 < 0.0 ? -var71 : var71) <= 3.0) {
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var77 = 99999.0;
                    } else {
                        if (aTarget4 == null) {
                            var79 = 99999.0;
                        } else {
                            var89 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var102 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                            var79 = var89 * var89 + var102 * var102;
                        }
                        var77 = Math.sqrt(var79);
                    }
                    if (var77 < safeDist) {
                        if (super.lookAtDelayed(this.aTarget)) {
                            aTarget5 = this.aTarget;
                            if (aTarget5 == null) {
                                var109 = this.dir;
                            } else {
                                var109 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var124 = 0.0;
                            } else {
                                var128 = this.cx + this.xr;
                                if (-var109 == -1) {
                                    var131 = super.get_pf().left;
                                } else {
                                    pf2 = super.get_pf();
                                    var131 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var139 = var128 - var131;
                                var124 = (var139 < 0.0 ? -var139 : var139);
                            }
                            if (var124 >= 2.0 && super.getOldSkill("jump").isReady()) {
                                super.getOldSkill("jump").prepare(null);
                            } else {
                                this.move.stop();
                            }
                        }
                    } else {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var152 = 99999.0;
                        } else {
                            if (aTarget6 == null) {
                                var154 = 99999.0;
                            } else {
                                var164 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var178 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var154 = var164 * var164 + var178 * var178;
                            }
                            var152 = Math.sqrt(var154);
                        }
                        if ((cast 11) < var152) {
                            aTarget2 = this.aTarget;
                            if (aTarget2 == null) {
                                var185 = this.dir;
                            } else {
                                var185 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var200 = 0.0;
                            } else {
                                var204 = this.cx + this.xr;
                                if (var185 == -1) {
                                    var207 = super.get_pf().left;
                                } else {
                                    pf3 = super.get_pf();
                                    var207 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var216 = var204 - var207;
                                var200 = (var216 < 0.0 ? -var216 : var216);
                            }
                            if (var200 <= 1.0) {
                                super.lookAtDelayed(this.aTarget);
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            } else {
                                move2 = this.move;
                                pf4 = super.get_pf();
                                aTarget7 = this.aTarget;
                                if (aTarget7 == null) {
                                    var231 = this.dir;
                                } else {
                                    var231 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var231 == -1) {
                                    var245 = pf4.left;
                                } else {
                                    var245 = pf4.left + pf4.wid - 1;
                                }
                                pf = super.get_pf();
                                move2.goto(var245, pf.walkY);
                            }
                        }
                    }
                } else {
                    if (this.cx + 3 < this.aTarget.cx) {
                        aTargetCx = this.aTarget.cx;
                        pf5 = super.get_pf();
                        var36 = aTargetCx < pf5.left + pf5.wid - 1 + 3;
                    } else {
                        var36 = false;
                    }
                    if (var36) {
                        this.move.goto(this.aTarget.cx - 1, this.cy);
                    } else {
                        if (this.aTarget.cx < this.cx - 3) {
                            aTargetCx2 = this.aTarget.cx;
                            if (super.get_pf().left - 3 < aTargetCx2) {
                                this.move.goto(this.aTarget.cx + 1, this.cy);
                            } else {
                                var292 = this.aTarget;
                                if (var292 == null) {
                                    var293 = this.dir;
                                } else {
                                    var293 = ((var292.cx + var292.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (super.get_pf() == null) {
                                    var308 = 0.0;
                                } else {
                                    var312 = this.cx + this.xr;
                                    if (var293 == -1) {
                                        var315 = super.get_pf().left;
                                    } else {
                                        var316 = super.get_pf();
                                        var315 = var316.left + var316.wid - 1 + 1;
                                    }
                                    var324 = var312 - var315;
                                    var308 = (var324 < 0.0 ? -var324 : var324);
                                }
                                if (var308 > 1.0) {
                                    var328 = this.move;
                                    var329 = super.get_pf();
                                    var330 = this.aTarget;
                                    if (var330 == null) {
                                        var331 = this.dir;
                                    } else {
                                        var331 = ((var330.cx + var330.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                    }
                                    if (var331 == -1) {
                                        var345 = var329.left;
                                    } else {
                                        var345 = var329.left + var329.wid - 1;
                                    }
                                    var328.goto(var345, this.cy);
                                } else {
                                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                                }
                            }
                        } else {
                            var292 = this.aTarget;
                            if (var292 == null) {
                                var293 = this.dir;
                            } else {
                                var293 = ((var292.cx + var292.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var308 = 0.0;
                            } else {
                                var312 = this.cx + this.xr;
                                if (var293 == -1) {
                                    var315 = super.get_pf().left;
                                } else {
                                    var316 = super.get_pf();
                                    var315 = var316.left + var316.wid - 1 + 1;
                                }
                                var324 = var312 - var315;
                                var308 = (var324 < 0.0 ? -var324 : var324);
                            }
                            if (var308 > 1.0) {
                                var328 = this.move;
                                var329 = super.get_pf();
                                var330 = this.aTarget;
                                if (var330 == null) {
                                    var331 = this.dir;
                                } else {
                                    var331 = ((var330.cx + var330.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var331 == -1) {
                                    var345 = var329.left;
                                } else {
                                    var345 = var329.left + var329.wid - 1;
                                }
                                var328.goto(var345, this.cy);
                            } else {
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Grenader.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Grenader.__clid;
    }

    public static function __anon_28002(tLocked: __ClosureCtx_13100, atk: Float): Void {
        var var6: Bool = (switch (tLocked) { case __ClosureCtx_13100.Ctx(__param, _, _, _, _): __param; })[0];
        if (!var6 && (switch (tLocked) { case __ClosureCtx_13100.Ctx(_, __param, _, _, _): __param; }).getTouchingAreaFor((switch (tLocked) { case __ClosureCtx_13100.Ctx(_, _, __param, _, _): __param; }).aTarget) != null) {
            var aTargetCy: Int = (switch (tLocked) { case __ClosureCtx_13100.Ctx(_, _, __param, _, _): __param; }).aTarget.cy;
            var var13: Array<Int> = (switch (tLocked) { case __ClosureCtx_13100.Ctx(_, _, _, __param, _): __param; });
            var13[0] = (switch (tLocked) { case __ClosureCtx_13100.Ctx(_, _, __param, _, _): __param; }).aTarget.cx;
            var var25: Array<Int> = (switch (tLocked) { case __ClosureCtx_13100.Ctx(_, _, _, _, __param): __param; });
            var25[0] = aTargetCy;
        }
    }

    public static function __anon_28004(atk: __ClosureCtx_13105): Void {
        (switch (atk) { case __ClosureCtx_13105.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13105.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
