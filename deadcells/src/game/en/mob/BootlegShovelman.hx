// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class BootlegShovelman extends en.mob.BootlegBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BootlegShovelman);
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegShovelman {
        var e: en.mob.BootlegShovelman = new en.mob.BootlegShovelman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public var repelSkill: OldSkill;
    public var repelSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var repelArea: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegShovelman", dmgTier, lifeTier, reveal);
    }

    public static var __eclids: Array<Int> = [34558, 16926, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedShovel.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedShovel0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden);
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
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shovelAttack");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        atk.fxStartFrame = Std.int(cast(inf.props.delay, Float));
        atk.addFrontRect(inf.radius, 2.0, null, null, false);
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
        play2.stopOnLastFrame();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnFxFrame = () -> {
        var fx2: Fx = this._level.fx;
        var var16: Float = cast(inf.chargeAnimSpd, Float) * atk.getCastSpeed();
        fx2.playWeaponFx(this, "fxShovelA", var16, null, null, null);
        return;
    };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        this.repelSkillInf = super.getOldSkillInfos("repel");
        this.repelSkill = super.createOldSkill("repel", null);
        this.repelSkill.useSoundsFromMob(this.repelSkillInf);
        this.repelSkill.setTimers(this.repelSkillInf.charge, this.repelSkillInf.coolDown, this.repelSkillInf.lockAiAfter);
        this.repelArea = new tool.Area(this.repelSkillInf.radius * 24.0, null);
        this.repelArea.setRelativePos(this, 1.0, -1.0);
        this.repelSkill.fxStartFrame = Std.int(cast(this.repelSkillInf.props.delay, Float));
        this.repelSkill.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play(this.repelSkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.repelSkillInf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.repelSkill.playReleaseSfx(null, null, false, 0.0, null);
    };
        var repelSkill2: OldSkill = this.repelSkill;
        var var22: (Void -> HSprite) = () -> this._level.fx.playWeaponFx(this, "fxShovelC", cast(this.repelSkillInf.chargeAnimSpd, Float) * this.repelSkill.getCastSpeed(), null, null, null);
        var var62: (Void -> Void);
        var62 = var22;
        repelSkill2.dynOnFxFrame = var62;
        this.repelSkill.dynOnChargeComplete = function() {
        var arg0RepelArea: tool.Area;
        var var32: Float;
        var relativeTo2: Entity;
        var var84: Float;
        var relativeTo3: Entity;
        var var37: Bool;
        var var115: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var39: Bool;
        var var174: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var53: Bool;
        var var236: Float;
        var relativeTo8: Entity;
        var var262: Float;
        var relativeTo9: Entity;
        var var287: Bool;
        var var289: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var342: Bool;
        var var344: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var31: Float;
        var relativeTo14: Entity;
        var var417: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var459: Float;
        var var469: Float;
        var var497: Float;
        var relativeTo17: Entity;
        var var527: Float;
        var relativeTo18: Entity;
        var var555: Bool;
        var var558: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var613: Bool;
        var var616: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var674: Float;
        var ang: Float;
        var dx: Float;
        var dy: Float;
        var var730: Float;
        this.repelSkill.playHitSfx(null, null, false, 0.0, null);
        this._level.fx.playWeaponFx(this, "fxShovelC", cast(this.repelSkillInf.chargeAnimSpd, Float) * this.repelSkill.getCastSpeed(), null, null, null);
        for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (this.isOpponent(g.parent)) {
                arg0RepelArea = this.repelArea;
                if (g.life > 0 && !g.destroyed) {
                    if (g.useRectHitbox) {
                        if (arg0RepelArea.isCircle) {
                            if (arg0RepelArea.relativeTo == null) {
                                var32 = arg0RepelArea.x;
                            } else {
                                relativeTo2 = arg0RepelArea.relativeTo;
                                var32 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (var32 >= (g.cx + g.xr) * 24.0 - g.radius - arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var84 = arg0RepelArea.x;
                                } else {
                                    relativeTo3 = arg0RepelArea.relativeTo;
                                    var84 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                var37 = var84 < (g.cx + g.xr) * 24.0 + g.radius + arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var37 = false;
                            }
                            if (var37) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var115 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = arg0RepelArea.relativeTo;
                                        var115 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo5 = arg0RepelArea.relativeTo;
                                        var115 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var39 = var115 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var39 = false;
                            }
                            if (var39) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var174 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = arg0RepelArea.relativeTo;
                                        var174 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo7 = arg0RepelArea.relativeTo;
                                        var174 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var53 = var174 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var53 = false;
                            }
                        } else {
                            if (arg0RepelArea.relativeTo == null) {
                                var236 = arg0RepelArea.x;
                            } else {
                                relativeTo8 = arg0RepelArea.relativeTo;
                                var236 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (var236 >= (g.cx + g.xr) * 24.0 - g.radius - arg0RepelArea.widPx * 0.5) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var262 = arg0RepelArea.x;
                                } else {
                                    relativeTo9 = arg0RepelArea.relativeTo;
                                    var262 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                var287 = var262 < (g.cx + g.xr) * 24.0 + g.radius + arg0RepelArea.widPx * 0.5;
                            } else {
                                var287 = false;
                            }
                            if (var287) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var289 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = arg0RepelArea.relativeTo;
                                        var289 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo11 = arg0RepelArea.relativeTo;
                                        var289 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var342 = var289 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - arg0RepelArea.heiPx * 0.5;
                            } else {
                                var342 = false;
                            }
                            if (var342) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var344 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = arg0RepelArea.relativeTo;
                                        var344 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo13 = arg0RepelArea.relativeTo;
                                        var344 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var53 = var344 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + arg0RepelArea.heiPx * 0.5;
                            } else {
                                var53 = false;
                            }
                        }
                    } else {
                        if (arg0RepelArea.isCircle) {
                            if (arg0RepelArea.relativeTo == null) {
                                var31 = arg0RepelArea.x;
                            } else {
                                relativeTo14 = arg0RepelArea.relativeTo;
                                var31 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (arg0RepelArea.relativeTo == null) {
                                var417 = arg0RepelArea.y;
                            } else {
                                if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = arg0RepelArea.relativeTo;
                                    var417 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                } else {
                                    relativeTo16 = arg0RepelArea.relativeTo;
                                    var417 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0RepelArea.y;
                                }
                            }
                            var459 = (g.cx + g.xr) * 24.0;
                            var469 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                            var53 = (var31 - var459) * (var31 - var459) + (var417 - var469) * (var417 - var469) <= (arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius) * (arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius);
                        } else {
                            if (arg0RepelArea.relativeTo == null) {
                                var497 = arg0RepelArea.x;
                            } else {
                                relativeTo17 = arg0RepelArea.relativeTo;
                                var497 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if ((g.cx + g.xr) * 24.0 >= var497 - arg0RepelArea.widPx * 0.5 - g.radius * 0.75) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var527 = arg0RepelArea.x;
                                } else {
                                    relativeTo18 = arg0RepelArea.relativeTo;
                                    var527 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                var555 = (g.cx + g.xr) * 24.0 < var527 + arg0RepelArea.widPx * 0.5 + g.radius * 0.75;
                            } else {
                                var555 = false;
                            }
                            if (var555) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var558 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = arg0RepelArea.relativeTo;
                                        var558 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo20 = arg0RepelArea.relativeTo;
                                        var558 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var613 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 >= var558 - arg0RepelArea.heiPx * 0.5 - g.radius * 0.75;
                            } else {
                                var613 = false;
                            }
                            if (var613) {
                                if (arg0RepelArea.relativeTo == null) {
                                    var616 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = arg0RepelArea.relativeTo;
                                        var616 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo22 = arg0RepelArea.relativeTo;
                                        var616 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                var53 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 < var616 + arg0RepelArea.heiPx * 0.5 + g.radius * 0.75;
                            } else {
                                var53 = false;
                            }
                        }
                    }
                } else {
                    var53 = false;
                }
            } else {
                var53 = false;
            }
            if (var53) {
                g.cancelVelocities();
                if (g == null) {
                    var674 = 0.0;
                } else {
                    var674 = Math.atan2((g.cy + g.yr) * 24.0 - g.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (g.cx + g.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                ang = var674 + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
                dx = Math.cos(ang) * cast(this.repelSkillInf.props.bump, Float);
                dy = Math.sin(ang) * cast(this.repelSkillInf.props.bump, Float);
                var730 = (dy > -0.1 ? -0.1 : dy);
                dy = var730;
                g.throwFree(dx, dy);
            }
        }
        this.lockAiS(this.repelSkillInf.lockAiAfter);
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var37: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            var37 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            var37 = false;
        }
        if (var37) {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (!super.aiLocked() && !(0.0 < this.repelSkill.coolDownF)) {
            for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var var51: Bool;
                if (super.isOpponent(g.parent)) {
                    var repelArea2: tool.Area;
                    repelArea2 = this.repelArea;
                    if (g.life > 0 && !g.destroyed) {
                        if (g.useRectHitbox) {
                            if (repelArea2.isCircle) {
                                var var55: Float;
                                if (repelArea2.relativeTo == null) {
                                    var55 = repelArea2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = repelArea2.relativeTo;
                                    var55 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                }
                                var var27: Bool;
                                if (var55 >= (g.cx + g.xr) * 24.0 - g.radius - repelArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var83: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var83 = repelArea2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = repelArea2.relativeTo;
                                        var83 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                    }
                                    var27 = var83 < (g.cx + g.xr) * 24.0 + g.radius + repelArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var27 = false;
                                }
                                var var29: Bool;
                                if (var27) {
                                    var var114: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var114 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = repelArea2.relativeTo;
                                            var114 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = repelArea2.relativeTo;
                                            var114 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var29 = var114 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - repelArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var29 = false;
                                }
                                if (var29) {
                                    var var173: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var173 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = repelArea2.relativeTo;
                                            var173 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = repelArea2.relativeTo;
                                            var173 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var51 = var173 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + repelArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var var235: Float;
                                if (repelArea2.relativeTo == null) {
                                    var235 = repelArea2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = repelArea2.relativeTo;
                                    var235 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                }
                                var var286: Bool;
                                if (var235 >= (g.cx + g.xr) * 24.0 - g.radius - repelArea2.widPx * 0.5) {
                                    var var261: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var261 = repelArea2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = repelArea2.relativeTo;
                                        var261 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                    }
                                    var286 = var261 < (g.cx + g.xr) * 24.0 + g.radius + repelArea2.widPx * 0.5;
                                } else {
                                    var286 = false;
                                }
                                var var341: Bool;
                                if (var286) {
                                    var var288: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var288 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = repelArea2.relativeTo;
                                            var288 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = repelArea2.relativeTo;
                                            var288 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var341 = var288 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - repelArea2.heiPx * 0.5;
                                } else {
                                    var341 = false;
                                }
                                if (var341) {
                                    var var343: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var343 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = repelArea2.relativeTo;
                                            var343 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = repelArea2.relativeTo;
                                            var343 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var51 = var343 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + repelArea2.heiPx * 0.5;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            if (repelArea2.isCircle) {
                                var var401: Float;
                                if (repelArea2.relativeTo == null) {
                                    var401 = repelArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = repelArea2.relativeTo;
                                    var401 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                }
                                var var417: Float;
                                if (repelArea2.relativeTo == null) {
                                    var417 = repelArea2.y;
                                } else {
                                    if (repelArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = repelArea2.relativeTo;
                                        var417 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = repelArea2.relativeTo;
                                        var417 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + repelArea2.y;
                                    }
                                }
                                var var459: Float;
                                var459 = (g.cx + g.xr) * 24.0;
                                var var469: Float;
                                var469 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                                var51 = (var401 - var459) * (var401 - var459) + (var417 - var469) * (var417 - var469) <= (repelArea2.widPx / 24.0 * 24.0 * 0.5 + g.radius) * (repelArea2.widPx / 24.0 * 24.0 * 0.5 + g.radius);
                            } else {
                                var var497: Float;
                                if (repelArea2.relativeTo == null) {
                                    var497 = repelArea2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = repelArea2.relativeTo;
                                    var497 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                }
                                var var555: Bool;
                                if ((g.cx + g.xr) * 24.0 >= var497 - repelArea2.widPx * 0.5 - g.radius * 0.75) {
                                    var var527: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var527 = repelArea2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = repelArea2.relativeTo;
                                        var527 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + repelArea2.x * repelArea2.relativeTo.dir;
                                    }
                                    var555 = (g.cx + g.xr) * 24.0 < var527 + repelArea2.widPx * 0.5 + g.radius * 0.75;
                                } else {
                                    var555 = false;
                                }
                                var var613: Bool;
                                if (var555) {
                                    var var558: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var558 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = repelArea2.relativeTo;
                                            var558 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = repelArea2.relativeTo;
                                            var558 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var613 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 >= var558 - repelArea2.heiPx * 0.5 - g.radius * 0.75;
                                } else {
                                    var613 = false;
                                }
                                if (var613) {
                                    var var616: Float;
                                    if (repelArea2.relativeTo == null) {
                                        var616 = repelArea2.y;
                                    } else {
                                        if (repelArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = repelArea2.relativeTo;
                                            var616 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - repelArea2.relativeTo.hei * 0.5 + repelArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = repelArea2.relativeTo;
                                            var616 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + repelArea2.y;
                                        }
                                    }
                                    var51 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 < var616 + repelArea2.heiPx * 0.5 + g.radius * 0.75;
                                } else {
                                    var51 = false;
                                }
                            }
                        }
                    } else {
                        var51 = false;
                    }
                } else {
                    var51 = false;
                }
                if (var51) {
                    this.repelSkill.prepare(null);
                    break;
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.BootlegShovelman.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegShovelman.__eclids;
    }
}
