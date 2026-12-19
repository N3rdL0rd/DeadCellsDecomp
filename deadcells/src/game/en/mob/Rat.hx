// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13706;
class Rat extends en.Mob {
    public static var __eclids: Array<Int> = [18174, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Rat);

    public var jumpHit: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Rat", dmgTier, lifeTier);
        this.radius = 18.0;
        this.hei = 30.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Rat {
        var e: en.mob.Rat = new en.mob.Rat(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        super.disableRepellingForS(99999.0, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Rat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Rat0_n.png", hxd.res.Image) : hxd.res.Image)));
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
    });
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("run", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        anim = this.spr.get_anim();
        anim.registerStateAnim("idle", 0, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("land", "idle", "rise", null, null, null);
        anim = this.spr.get_anim();
        anim.registerTransition("stun", "idle", "stunIdle", null, null, null);
        anim = this.spr.get_anim();
        var var108_src: Array<String> = ["idle", "run"];
        var var36: Array<String> = ["loadAtk"];
        for (var108 in var108_src) {
            for (var112 in var36) {
                anim.registerTransition(var108, var112, "idleLoadAtk", 1.0, false, null);
            }
        }
        anim = this.spr.get_anim();
        anim.registerTransition("atk", "idle", "atkLoadIdle", null, null, null);
    }

    public function safeToDash(): Bool {
        if (this.aTarget == null || super.get_pf() == null) {
            return false;
        }
        var pf2: Platform = super.get_pf();
        var aTarget4: Entity = this.aTarget;
        var aTarget2: Entity = this.aTarget;
        var var5: Int;
        if (aTarget4 == null) {
            var5 = this.dir;
        } else {
            var5 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var31: Int;
        if (var5 == -1) {
            var31 = pf2.left;
        } else {
            var31 = pf2.left + pf2.wid - 1;
        }
        var var36: Int;
        if (aTarget2 == null) {
            var36 = this.dir;
        } else {
            var36 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var cxEnd: Int = var31 + var36;
        var pf: Platform = super.get_pf();
        var cx2: Int = this.cx;
        var aTarget3: Entity = this.aTarget;
        var var12: Int;
        if (aTarget3 == null) {
            var12 = this.dir;
        } else {
            var12 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var63: Int;
        if (var12 == -1) {
            var63 = cx2 - pf.left;
        } else {
            var63 = pf.left + pf.wid - 1 - cx2;
        }
        var var14: LevelMap;
        if (var63 <= 2) {
            if (this._level == null) {
                var14 = null;
            } else {
                var14 = this._level.map;
            }
        } else {
            return true;
        }
        var cy2: Int = this.cy;
        var var78: Int;
        if (cxEnd >= 0 && cxEnd < var14.wid && cy2 >= 0 && cy2 < var14.hei) {
            var78 = var14.collisions[cxEnd + cy2 * var14.wid];
        } else {
            return true;
        }
        return var78 & 1 != 0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("nibble");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.canUseOn = function(e: Entity): Bool {
        var oldSkill: OldSkill = this.getOldSkill("nibble");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "nibble";
        }
        return !(0.0 < Std.downcast(oldSkill, tool.skill.OldMobSkill).coolDownF) && this.get_pf() != null && e.get_pf() == this.get_pf();
    };
        atk.dynOnBeforePrepare = () -> {
        var var15: Float;
        var var40: Float;
        var var56: Float;
        var var22: Bool;
        var var71: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var t: Float;
        var count: Int = 0;
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.life > 0) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    var40 = this.cx + this.xr - (e.cx + e.xr);
                    var56 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var15 = var40 * var40 + var56 * var56;
                }
                var22 = var15 <= 25.0;
            } else {
                var22 = false;
            }
            if (var22) {
                for (a in (cast e.oldSkills : Array<OldSkill>)) {
                    if (a.id == inf.id && !(0.0 < a.chargeF) && !(0.0 < a.coolDownF)) {
                        count++;
                        var71 = inf;
                        props2 = var71.props;
                        if (cast(var71.props.count, Int) < count) {
                            t = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                            a.coolDownF = t;
                        }
                    }
                }
            }
        }
        return;
    };
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.setGlowColor(16735022, null, null, null);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_28458(__ClosureCtx_13706.Ctx(inf, atk, this), __lam0); };
        atk.dynOnInterrupt = function(r: Float) {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        this.spr.get_anim().stopWithStateAnims();
        var oldSkill: OldSkill = this.getOldSkill("nibble");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "nibble";
        }
        var var19: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        var secToFrames2: Float = var19.secToFrames(3.0);
        var19.coolDownF = secToFrames2;
        var19.onSetCooldown(secToFrames2);
    };
        this.jumpHit = new tool.Area(24.0, null);
        this.jumpHit.setRelativePos(this, 0.0, 0.0);
    }

    public override function behaviourAi(): Void {
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                var var46: LevelMap;
                if (this._level == null) {
                    var46 = null;
                } else {
                    var46 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var48: Int;
                var48 = this.cy + 1;
                var var71: LevelMap;
                var var73: Int;
                var var74: Int;
                if (cx2 < 0 || cx2 >= var46.wid || var48 < 0 || var48 >= var46.hei || var46.collisions[cx2 + var48 * var46.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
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
        var var99: Bool;
        if (var19 && super.get_pf() != null && super.get_pf().wid >= 6) {
            var oldSkill: OldSkill = super.getOldSkill("nibble");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "nibble";
            }
            var99 = Std.downcast(oldSkill, tool.skill.OldMobSkill).coolDownF > 0.0 || !this.safeToDash();
        } else {
            var99 = false;
        }
        if (var99) {
            var tooClose: Bool;
            if (this.aTarget != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var108: Float;
                var108 = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                tooClose = (var108 < 0.0 ? -var108 : var108) <= cast(this._infos.props.near, Float);
            } else {
                tooClose = false;
            }
            if (!this.move.hasTarget() || tooClose) {
                var dirTo: Int;
                if (this.aTarget != null && tooClose) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var119: Int;
                    if (aTarget3 == null) {
                        var119 = this.dir;
                    } else {
                        var119 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    dirTo = -var119;
                } else {
                    dirTo = -this.dir;
                }
                var var146: Float;
                if (tooClose) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var146 = cast(this._infos.props.far, Float);
                } else {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsFar: Float;
                    propsFar = cast(this._infos.props.far, Float);
                    var146 = 3.0 + Math.random() * (propsFar - 3.0);
                }
                var pf: Platform;
                pf = super.get_pf();
                var cx3: Int;
                cx3 = this.cx;
                var var165: Int;
                if (dirTo == -1) {
                    var165 = cx3 - pf.left;
                } else {
                    var165 = pf.left + pf.wid - 1 - cx3;
                }
                var dist: Float;
                dist = Math.min(var146, var165);
                if (dirTo != this.dir) {
                    super.setDirDelayed(dirTo);
                }
                this.move.goto(this.cx + dirTo * Std.int(dist), this.cy);
            }
        } else {
            super.behaviourAi();
        }
    }

    public override function behaviour_platformPatrol(): Void {
        super.behaviour_platformPatrol();
        if (!this.cd._hasSetF(1935671296, (1.5 + Math.random()) * this.cd.baseFps, false)) {
            super.lockAiS(0.8 + Math.random() * 0.3999999999999999);
            this.move.stop();
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        super.bump(dx, dy, ignoreResist);
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (this.cd.fastCheck.exists(1226833920)) {
            return false;
        }
        var var10: Float;
        if (Std.is(e, en.mob.Rat) && this._team == e._team) {
            if (super.get_pf() == null) {
                var10 = 0.0;
            } else {
                var var32: Float;
                var32 = this.cx + this.xr - super.get_pf().left;
                var10 = (var32 < 0.0 ? -var32 : var32);
            }
        } else {
            return super.canHaveRepellingWith(e);
        }
        var var17: Bool;
        if (!(1.0 >= var10)) {
            var var37: Float;
            if (super.get_pf() == null) {
                var37 = 0.0;
            } else {
                var var41: Float;
                var41 = this.cx + this.xr;
                var pf: Platform;
                pf = super.get_pf();
                var var49: Float;
                var49 = var41 - (pf.left + pf.wid - 1 + 1);
                var37 = (var49 < 0.0 ? -var49 : var49);
            }
            var17 = var37 <= 1.0;
        } else {
            var17 = true;
        }
        if (var17) {
            return false;
        }
        var e1: en.mob.Rat = (cast e : en.mob.Rat);
        if (this.dir == e1.dir && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && e1.collisionMode != CollisionMode.Ladder && e1.collisionMode != CollisionMode.WallGrab && e1.move.hasTarget() == this.move.hasTarget() && e1.delayedVolte == null && this.delayedVolte == null && !super.hasSkillCharging() && !e1.hasSkillCharging()) {
            return true;
        }
        return false;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.applyJumpHit();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(65011712);
            var var24: Float;
            if (get3 == null) {
                var24 = 0.0;
            } else {
                var24 = get3.frames;
            }
            super.lockAiS(var24 / this.cd.baseFps + 0.5);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var var8: LevelMap;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var groundY: Int = var8.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            this._level.fx.tailLine(this, 16735022, 0.5, 2.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1226833920);
            }
            this.applyJumpHit();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public function applyJumpHit(): Void {
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var41: tool.Team = this._team;
            e = var41.opponentsIterator.reset(var41);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var48: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var jumpHit2: tool.Area = this.jumpHit;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (jumpHit2.isCircle) {
                            var var13: Float;
                            if (jumpHit2.relativeTo == null) {
                                var13 = jumpHit2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = jumpHit2.relativeTo;
                                var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            var var18: Bool;
                            if (var13 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var78: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var78 = jumpHit2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = jumpHit2.relativeTo;
                                    var78 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var18 = var78 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var18 = false;
                            }
                            var var23: Bool;
                            if (var18) {
                                var var109: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var109 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = jumpHit2.relativeTo;
                                        var109 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = jumpHit2.relativeTo;
                                        var109 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var23 = var109 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                var var166: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var166 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = jumpHit2.relativeTo;
                                        var166 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = jumpHit2.relativeTo;
                                        var166 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var48 = var166 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var48 = false;
                            }
                        } else {
                            var var228: Float;
                            if (jumpHit2.relativeTo == null) {
                                var228 = jumpHit2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = jumpHit2.relativeTo;
                                var228 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            var var279: Bool;
                            if (var228 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit2.widPx * 0.5) {
                                var var254: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var254 = jumpHit2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = jumpHit2.relativeTo;
                                    var254 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var279 = var254 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit2.widPx * 0.5;
                            } else {
                                var279 = false;
                            }
                            var var334: Bool;
                            if (var279) {
                                var var281: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var281 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = jumpHit2.relativeTo;
                                        var281 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = jumpHit2.relativeTo;
                                        var281 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var334 = var281 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit2.heiPx * 0.5;
                            } else {
                                var334 = false;
                            }
                            if (var334) {
                                var var336: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var336 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = jumpHit2.relativeTo;
                                        var336 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = jumpHit2.relativeTo;
                                        var336 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var48 = var336 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit2.heiPx * 0.5;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        if (jumpHit2.isCircle) {
                            var var12: Float;
                            if (jumpHit2.relativeTo == null) {
                                var12 = jumpHit2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = jumpHit2.relativeTo;
                                var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            var var409: Float;
                            if (jumpHit2.relativeTo == null) {
                                var409 = jumpHit2.y;
                            } else {
                                if (jumpHit2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = jumpHit2.relativeTo;
                                    var409 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = jumpHit2.relativeTo;
                                    var409 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + jumpHit2.y;
                                }
                            }
                            var var451: Float;
                            var451 = (e1.cx + e1.xr) * 24.0;
                            var var461: Float;
                            var461 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var48 = (var12 - var451) * (var12 - var451) + (var409 - var461) * (var409 - var461) <= (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (jumpHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var489: Float;
                            if (jumpHit2.relativeTo == null) {
                                var489 = jumpHit2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = jumpHit2.relativeTo;
                                var489 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                            }
                            var var547: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= var489 - jumpHit2.widPx * 0.5 - e1.radius * 0.75) {
                                var var519: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var519 = jumpHit2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = jumpHit2.relativeTo;
                                    var519 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + jumpHit2.x * jumpHit2.relativeTo.dir;
                                }
                                var547 = (e1.cx + e1.xr) * 24.0 < var519 + jumpHit2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var547 = false;
                            }
                            var var605: Bool;
                            if (var547) {
                                var var550: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var550 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = jumpHit2.relativeTo;
                                        var550 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = jumpHit2.relativeTo;
                                        var550 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var605 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var550 - jumpHit2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var605 = false;
                            }
                            if (var605) {
                                var var608: Float;
                                if (jumpHit2.relativeTo == null) {
                                    var608 = jumpHit2.y;
                                } else {
                                    if (jumpHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = jumpHit2.relativeTo;
                                        var608 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - jumpHit2.relativeTo.hei * 0.5 + jumpHit2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = jumpHit2.relativeTo;
                                        var608 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + jumpHit2.y;
                                    }
                                }
                                var48 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var608 + jumpHit2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var48 = false;
                            }
                        }
                    }
                } else {
                    var48 = false;
                }
            } else {
                var48 = false;
            }
            var var693: Bool;
            if (var48) {
                var cd2: tool.Cooldown = this.cd;
                var var669: Int = 1728053248 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var var672: Bool;
                if (cd2.fastCheck.exists(var669)) {
                    var672 = true;
                } else {
                    cd2._setF(var669, cdBaseFps, false);
                    var672 = false;
                }
                var693 = !var672;
            } else {
                var693 = false;
            }
            if (var693 && !super.moveBlocked()) {
                var dir2: Int = this.dir;
                var var697: Int;
                if (e1 == null) {
                    var697 = this.dir;
                } else {
                    var697 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (dir2 == var697) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("nibble").power, null, e1);
                    if (a.isSuccess()) {
                        if (Std.is(e1, en.Hero)) {
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._unsetK(1226833920);
                        }
                        e1.bump(this.dir * 0.3, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            cd4._unsetK(1226833920);
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Rat.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Rat.__clid;
    }

    public static function __anon_28458(inf: __ClosureCtx_13706, atk: Float): Void {
        var p: HParticle = (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; })._level.fx.playEnmAnim("ratAtk/fxRatAtk", ((switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).xr) * 24.0 + (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).dir * cast((switch (inf) { case __ClosureCtx_13706.Ctx(__param, _, _): __param; }).props.x, Float), ((switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).yr) * 24.0 + cast((switch (inf) { case __ClosureCtx_13706.Ctx(__param, _, _): __param; }).props.y, Float), (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).dir, 1.0, (switch (inf) { case __ClosureCtx_13706.Ctx(_, __param, _): __param; }).getCastSpeed(), null);
        p.rotation = Math.PI / 4.0 * -(switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).dir;
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13706.Ctx(__param, _, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13706.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        if (!(switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).moveBlocked()) {
            (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).get_mvWalk().hJump((switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).dir * (switch (inf) { case __ClosureCtx_13706.Ctx(__param, _, _): __param; }).radius, 0.75, 1.0, false);
        }
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(1226833920, (switch (inf) { case __ClosureCtx_13706.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        (switch (inf) { case __ClosureCtx_13706.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
