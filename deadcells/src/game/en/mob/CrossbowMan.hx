// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_12740;
import tool.Cooldown.__ClosureCtx_12757;
import tool.Cooldown.__ClosureCtx_12759;
class CrossbowMan extends en.Mob {
    public static var __eclids: Array<Int> = [27370, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.CrossbowMan);

    public var swap: OldSkill;
    public var dodge: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "CrossbowMan", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.CrossbowMan {
        var e: en.mob.CrossbowMan = new en.mob.CrossbowMan(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_arrowTipTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop1");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/CrossbowMan.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/CrossbowMan0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(16744448, 16711680, null, null);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/CrossbowMan_tracks.json", hxd.res.Resource));
        this.spr.get_anim().registerStateAnim("land", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.75, function(): Bool {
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
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 48.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(-2048917504);
        atk.addFrontRect((cast 11) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var var7: Int;
        var var36: Float;
        var var5: Bool;
        if (this.moveBlocked()) {
            var aTarget2: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget2 == null) {
                var7 = this.dir;
            } else {
                var36 = this.cx + this.xr;
                var7 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var36 * 24.0 ? -1 : 1);
            }
            var5 = dir2 != var7;
        } else {
            var5 = false;
        }
        if (var5) {
            return;
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27724(__ClosureCtx_12740.Ctx(inf, atk, this), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ark2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect((cast 11) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk1.dynOnChargeStart = () -> {
        var var7: Int;
        var var36: Float;
        var var5: Bool;
        if (this.moveBlocked()) {
            var aTarget2: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget2 == null) {
                var7 = this.dir;
            } else {
                var36 = this.cx + this.xr;
                var7 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var36 * 24.0 ? -1 : 1);
            }
            var5 = dir2 != var7;
        } else {
            var5 = false;
        }
        if (var5) {
            return;
        }
        atk1.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        var nbArrows: Int = 2;
        this.throwArrows(nbArrows, a, true);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("atkMelee");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, null, null);
        atk2.dynOnChargeStart = () -> {
        var var7: Int;
        var var41: Float;
        var var5: Bool;
        if (this.moveBlocked()) {
            var aTarget2: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget2 == null) {
                var7 = this.dir;
            } else {
                var41 = this.cx + this.xr;
                var7 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var41 * 24.0 ? -1 : 1);
            }
            var5 = dir2 != var7;
        } else {
            var5 = false;
        }
        if (var5) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-2048917504, 3.0 * this.cd.baseFps, false);
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk2.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        return;
    };
        atk2.dynOnExecute = (atk) -> {
        var var7: Float;
        var var35: Float;
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var7 = this.spr.x;
        } else {
            var7 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var35 = this.spr.y;
        } else {
            var35 = (this.cy + this.yr) * 24.0;
        }
        var p: HParticle = fx2.playEnmAnimTop("FXCrossbowManAtkMelee", var7, var35, this.dir, 1.0, atk2.getCastSpeed(), null);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0, 19.200000000000003, 4940167, null, null);
        this._level.fx.meleeAtkBlow((this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0, 72.0, 16701503, 9717936);
        this._level.viewport.shakeS(0.3, 0.5, 0.3);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var var10: Int;
        var var21: Float;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (a.isSuccess()) {
            if (inf == null) {
                var10 = this.dir;
            } else {
                var21 = this.cx + this.xr;
                var10 = ((inf.cx + inf.xr) * 24.0 < var21 * 24.0 ? -1 : 1);
            }
            var var32: Float = Math.random() * 0.19999999999999996;
            var var37: Float = var10 * (0.4 + var32) * cast(inf2.props.bump, Float);
            var var42: Float = 0.1 + Math.random() * 0.1;
            var propsBump: Float = cast(inf2.props.bump, Float);
            inf.bump(var37, -var42 * propsBump, null);
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swap");
        this.swap = new OldSkill(inf3.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swap.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swap.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swap.data, Int) * 0.4, 0.0, null);
        this.swap.playReleaseSfx(null, null, false, 0.0, null);
    });
        this.swap.useSoundsFromMob(inf3);
        this.swap.setTimers(inf3.charge, inf3.coolDown, null);
        this.swap.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
        inf3 = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf3.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump((cast(this.dodge.data, Int) : Int) * 3, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null, false, 0.0, null);
    });
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
    }

    public function throwArrows(nbArrows: Int, a: tool.atk.AttackData, isCritical: Bool = false): Void {
        var var12: Null<Float>;
        var b: en.Bullet;
        var var69: Float;
        var var75: Float;
        var diffHeight: Float;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var79: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var85: Float;
        var bHei: Float;
        var fx3: Fx;
        var bCx3: Int;
        var bCx4: Float;
        var bXr2: Float;
        var var97: Float;
        var bCy3: Int;
        var bCy4: Float;
        var bYr2: Float;
        var var103: Float;
        var bHei2: Float;
        var bSpr: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var145: LibGroup;
        var var45: FrameData;
        var var185: Null<Float>;
        var var193: Float;
        var fx4: Fx;
        var shootX: Float;
        var shootY: Float;
        var bBdy: Float;
        var var210: Float;
        var bBdx: Float;
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        for (i in 0...nbArrows) {
            if (isCritical) {
                var12 = super.getOldSkillInfos("ark2").props.speed;
            } else {
                var12 = super.getOldSkillInfos("shoot").props.speed;
            }
            if (var12 == null) {
                var12 = 1.0;
            }
            b = new en.Bullet(this, a, ang, var12, "smallArrow");
            b.init();
            var69 = i * 22;
            if (nbArrows == 2) {
                var75 = 8.0 * (1.0 + (this.sprScaleY - 1.0) * 4.0);
            } else {
                var75 = 0.0;
            }
            diffHeight = var69 - var75;
            bCx = b.cx;
            bCx2 = b.cx;
            bXr = b.xr;
            var79 = bCx2 + b.xr;
            bCy = b.cy;
            bCy2 = b.cy;
            bYr = b.yr;
            var85 = bCy2 + b.yr;
            bHei = b.hei;
            b.setPosPixel(var79 * 24.0, var85 * 24.0 - b.hei * 0.5 + diffHeight);
            b.noCounterBullet = true;
            fx3 = this._level.fx;
            bCx3 = b.cx;
            bCx4 = b.cx;
            bXr2 = b.xr;
            var97 = bCx4 + b.xr;
            bCy3 = b.cy;
            bCy4 = b.cy;
            bYr2 = b.yr;
            var103 = bCy4 + b.yr;
            bHei2 = b.hei;
            fx3.playAnimOld("shot", var97 * 24.0, var103 * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.enableHeroFalling(null);
            b.maxDist = (cast 11) * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            bSpr = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = null;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                if (bSpr.pivot.isUndefined) {
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bSpr.groupName != "explosiveArrow") {
                bSpr.groupName = "explosiveArrow";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                lib3 = bSpr.lib;
                groupName2 = bSpr.groupName;
                if (groupName2 == null) {
                    var40 = lib3.currentGroup;
                } else {
                    var40 = lib3.groups.get(groupName2);
                }
                bSpr.group = var40;
                lib2 = bSpr.lib;
                groupName3 = bSpr.groupName;
                if (groupName3 == null) {
                    var145 = lib2.currentGroup;
                } else {
                    var145 = lib2.groups.get(groupName3);
                }
                if (var145 == null) {
                    var45 = null;
                } else {
                    var45 = var145.frames[0];
                }
                bSpr.frameData = var45;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${0})';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(0);
            } else {
                bSpr.setEmptyTexture();
            }
            b.ammoSkin = "brokenExplosiveArrow";
            var185 = cast 2;
            if (var185 == null) {
                var185 = 1.0;
            }
            b.removeAllLights(true);
            var193 = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(16711680, 1.2 * cast(var185, Float), 5.0 * var193, 0.35);
            b.onFixedUpdate = () -> {
        var var5: Float;
        var var22: Float;
        var fx2: Fx = this._level.fx;
        if (b.spr != null) {
            var5 = b.spr.x;
        } else {
            var5 = (b.cx + b.xr) * 24.0;
        }
        if (b.spr != null) {
            var22 = b.spr.y;
        } else {
            var22 = (b.cy + b.yr) * 24.0;
        }
        fx2.candleFire(var5, var22);
        return;
    };
            b.beforeHit = function(e: Entity, a: tool.atk.AttackData) {
        var arg0Cd: tool.Cooldown;
        if (e.life > 0 && !e.destroyed && Std.is(e, en.Hero)) {
            if (e.affects[124].length > 0 && this.life > 0 && !this.destroyed && this.cd != null) {
                arg0Cd = this.cd;
                arg0Cd._setF(-2046820352, 0.3 * this.cd.baseFps, false);
            }
        }
    };
            b.onBulletHit = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_27737(__ClosureCtx_12757.Ctx(isCritical, b, this), __lam0, __lam1);
            b.onBlock = (__lam0: Bool) -> __anon_27738(__ClosureCtx_12759.Ctx(a, b, this), __lam0);
            fx4 = this._level.fx;
            shootX = super.get_shootX();
            shootY = this.get_shootY();
            bBdy = b.bdy;
            var210 = b.dy + b.bdy;
            bBdx = b.bdx;
            fx4.shoot(shootX, shootY, Math.atan2(var210, b.dx + b.bdx), 16711680);
        }
    }

    public function explode(b: en.Bullet, ta: tool.atk.AttackData, te: Entity, isCritical: Null<Bool> = false): Void {
        var range: Null<Int>;
        this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24 * (cast(super.getOldSkillInfos("shoot").props.range, Int) : Int), 16701503, 9717936);
        this._level.viewport.shakeS(0.6, 0.2, 0.5);
        if (this.life > 0 && !this.destroyed && this.cd != null && this.cd.fastCheck.exists(-2046820352)) {
            return;
        }
        var oldSkill: OldSkill = super.getOldSkill("shoot");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shoot";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playHitSfx(null, null, false, 0.0, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var125: tool.Team = this._team;
            e = var125.opponentsIterator.reset(var125);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var distCase: Float;
            if (e1 == null) {
                distCase = 99999.0;
            } else {
                var var131: Float;
                if (e1 == null) {
                    var131 = 99999.0;
                } else {
                    var bCx: Int;
                    bCx = b.cx;
                    var bCx2: Float;
                    bCx2 = b.cx;
                    var bXr: Float;
                    bXr = b.xr;
                    var var135: Float;
                    var135 = bCx2 + b.xr;
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var e1Xr: Float;
                    e1Xr = e1.xr;
                    var var139: Float;
                    var139 = var135 - (e1Cx2 + e1.xr);
                    var bCy: Int;
                    bCy = b.cy;
                    var bCy2: Float;
                    bCy2 = b.cy;
                    var bYr: Float;
                    bYr = b.yr;
                    var var143: Float;
                    var143 = bCy2 + b.yr;
                    var bHei: Float;
                    bHei = b.hei;
                    var var145: Float;
                    var145 = var143 - 0.020833333333333332 * b.hei;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    var e1Cy2: Float;
                    e1Cy2 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var var149: Float;
                    var149 = e1Cy2 + e1.yr;
                    var e1Hei: Float;
                    e1Hei = e1.hei;
                    var var152: Float;
                    var152 = var145 - (var149 - 0.020833333333333332 * e1.hei);
                    var131 = var139 * var139 + var152 * var152;
                }
                distCase = Math.sqrt(var131);
            }
            var canBeHitByThis: Bool;
            canBeHitByThis = e1.canBeHitBy(this);
            var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = oldSkillInfos.props;
            range = oldSkillInfos.props.range;
            var var194: Bool;
            if (e1.life > 0 && !e1.destroyed && canBeHitByThis && cast(range, Int) >= distCase) {
                var var48: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var48 = false;
                } else {
                    var var47: LevelMap;
                    if (this._level == null) {
                        var47 = null;
                    } else {
                        var47 = this._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var47.wid && e1Cy3 >= 0 && e1Cy3 < var47.hei) {
                        var wid2: Int;
                        wid2 = var47.wid;
                        var48 = var47.collisions[e1Cx3 + e1Cy3 * var47.wid] & 1 != 0;
                    } else {
                        var48 = true;
                    }
                }
                if (var48) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var183: Int;
                    var183 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var194 = super.sightCheckCase(var183, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx2: Int;
                    cx2 = this.cx;
                    var cx3: Float;
                    cx3 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var var203: Int;
                    var203 = Std.int((cx3 + this.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var var209: Float;
                    var209 = (cy3 + this.yr) * 24.0;
                    var hei2: Float;
                    hei2 = this.hei;
                    var var216: Int;
                    var216 = Std.int((var209 - this.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var225: Int;
                    var225 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var231: Float;
                    var231 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var238: Int;
                    var238 = Std.int((var231 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var239: Int;
                        var239 = var203;
                        var var57: Int;
                        var57 = var216;
                        var var58: Int;
                        var58 = var225;
                        var var59: Int;
                        var59 = var238;
                        var var241: LevelMap;
                        if (this._level == null) {
                            var241 = null;
                        } else {
                            var241 = this._level.map;
                        }
                        var var51: LevelMap;
                        var var65: Bool;
                        if (var203 >= 0 && var203 < var241.wid && var216 >= 0 && var216 < var241.hei) {
                            var var260: Bool;
                            if (var203 >= 0 && var203 < var241.wid && var216 >= 0 && var216 < var241.hei) {
                                var wid3: Int;
                                wid3 = var241.wid;
                                var260 = var241.collisions[var203 + var216 * var241.wid] & 1 != 0;
                            } else {
                                var260 = true;
                            }
                            if (var260) {
                                var wid5: Int;
                                wid5 = var241.wid;
                                if (var241.collisions[var203 + var216 * var241.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var51 = null;
                                        } else {
                                            var51 = this._level.map;
                                        }
                                        if (var203 >= 0 && var203 < var51.wid && var216 >= 0 && var216 < var51.hei) {
                                            if (var51.collisions[var203 + var216 * var51.wid] & 8 != 0) {
                                                if (var203 < 0 || var203 >= var51.wid || var216 + 1 < 0 || var216 + 1 >= var51.hei || var51.collisions[var203 + (var216 + 1) * var51.wid] & 1 != 0) {
                                                    var65 = var203 >= 0 && var203 < var51.wid && var216 - 1 >= 0 && var216 - 1 < var51.hei && var51.collisions[var203 + (var216 - 1) * var51.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                var65 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                if (var203 >= 0 && var203 < var51.wid && var216 >= 0 && var216 < var51.hei) {
                                    if (var51.collisions[var203 + var216 * var51.wid] & 8 != 0) {
                                        if (var203 < 0 || var203 >= var51.wid || var216 + 1 < 0 || var216 + 1 >= var51.hei || var51.collisions[var203 + (var216 + 1) * var51.wid] & 1 != 0) {
                                            var65 = var203 >= 0 && var203 < var51.wid && var216 - 1 >= 0 && var216 - 1 < var51.hei && var51.collisions[var203 + (var216 - 1) * var51.wid] & 512 != 0;
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            } else {
                                var65 = false;
                            }
                        }
                        var var68: Bool;
                        if (!var65) {
                            var var327: LevelMap;
                            if (this._level == null) {
                                var327 = null;
                            } else {
                                var327 = this._level.map;
                            }
                            var var329: Int;
                            var329 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var327.wid;
                            var var332: Int;
                            var332 = var203 + var216 * var327.wid;
                            if (var332 >= var327.fastSpots.length) {
                                var68 = false;
                            } else {
                                var var69: SpotFlags;
                                var69 = var327.fastSpots[var332];
                                if (var69 != null) {
                                    var var337: Int;
                                    if (var329 > 31) {
                                        var337 = var69.high;
                                    } else {
                                        var337 = var69.low;
                                    }
                                    var68 = var337 & 1 << var329 != 0;
                                } else {
                                    var68 = false;
                                }
                            }
                        } else {
                            var68 = true;
                        }
                        var var453: Bool;
                        if (var68) {
                            var var343: LevelMap;
                            if (this._level == null) {
                                var343 = null;
                            } else {
                                var343 = this._level.map;
                            }
                            var var63: LevelMap;
                            var var71: Bool;
                            if (var225 >= 0 && var225 < var343.wid && var238 >= 0 && var238 < var343.hei) {
                                var var365: Bool;
                                if (var225 >= 0 && var225 < var343.wid && var238 >= 0 && var238 < var343.hei) {
                                    var wid7: Int;
                                    wid7 = var343.wid;
                                    var365 = var343.collisions[var225 + var238 * var343.wid] & 1 != 0;
                                } else {
                                    var365 = true;
                                }
                                if (var365) {
                                    var wid8: Int;
                                    wid8 = var343.wid;
                                    if (var343.collisions[var225 + var238 * var343.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var63 = null;
                                            } else {
                                                var63 = this._level.map;
                                            }
                                            if (var225 >= 0 && var225 < var63.wid && var238 >= 0 && var238 < var63.hei) {
                                                if (var63.collisions[var225 + var238 * var63.wid] & 8 != 0) {
                                                    if (var225 < 0 || var225 >= var63.wid || var238 + 1 < 0 || var238 + 1 >= var63.hei || var63.collisions[var225 + (var238 + 1) * var63.wid] & 1 != 0) {
                                                        var71 = var225 >= 0 && var225 < var63.wid && var238 - 1 >= 0 && var238 - 1 < var63.hei && var63.collisions[var225 + (var238 - 1) * var63.wid] & 512 != 0;
                                                    } else {
                                                        var71 = true;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    var71 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var63 = null;
                                    } else {
                                        var63 = this._level.map;
                                    }
                                    if (var225 >= 0 && var225 < var63.wid && var238 >= 0 && var238 < var63.hei) {
                                        if (var63.collisions[var225 + var238 * var63.wid] & 8 != 0) {
                                            if (var225 < 0 || var225 >= var63.wid || var238 + 1 < 0 || var238 + 1 >= var63.hei || var63.collisions[var225 + (var238 + 1) * var63.wid] & 1 != 0) {
                                                var71 = var225 >= 0 && var225 < var63.wid && var238 - 1 >= 0 && var238 - 1 < var63.hei && var63.collisions[var225 + (var238 - 1) * var63.wid] & 512 != 0;
                                            } else {
                                                var71 = true;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = false;
                                }
                            }
                            var var72: Bool;
                            if (!var71) {
                                var var434: LevelMap;
                                if (this._level == null) {
                                    var434 = null;
                                } else {
                                    var434 = this._level.map;
                                }
                                var var436: Int;
                                var436 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var434.wid;
                                var var439: Int;
                                var439 = var225 + var238 * var434.wid;
                                if (var439 >= var434.fastSpots.length) {
                                    var72 = false;
                                } else {
                                    var var444: SpotFlags;
                                    var444 = var434.fastSpots[var439];
                                    if (var444 != null) {
                                        var var448: Int;
                                        if (var436 > 31) {
                                            var448 = var444.high;
                                        } else {
                                            var448 = var444.low;
                                        }
                                        var72 = var448 & 1 << var436 != 0;
                                    } else {
                                        var72 = false;
                                    }
                                }
                            } else {
                                var72 = true;
                            }
                            var453 = !var72;
                        } else {
                            var453 = true;
                        }
                        if (var453) {
                            var194 = false;
                        } else {
                            var var456: Int;
                            var456 = var238 - var216;
                            var var457: Int;
                            var457 = var225 - var203;
                            var var459: Int;
                            var459 = (var456 < 0 ? -var456 : var456);
                            var var461: Int;
                            var461 = (var457 < 0 ? -var457 : var457);
                            var var462: Bool;
                            var462 = var459 > var461;
                            if (var459 > var461) {
                                var239 = var216;
                                var57 = var203;
                                var58 = var238;
                                var59 = var225;
                            }
                            if (var58 < var239) {
                                var var463: Int;
                                var463 = var239;
                                var239 = var58;
                                var58 = var463;
                                var var464: Int;
                                var464 = var57;
                                var57 = var59;
                                var59 = var464;
                            }
                            var var465: Int;
                            var465 = var58 - var239;
                            var var466: Int;
                            var466 = var59 - var57;
                            var var468: Int;
                            var468 = Math.floor((var59 - var57 < 0 ? -var466 : var466));
                            var var472: Int;
                            var472 = Math.floor(var465 / 2.0);
                            var var76: Int;
                            var76 = var57;
                            var var77: Int;
                            var77 = (var57 < var59 ? 1 : -1);
                            var var473: Bool;
                            var473 = true;
                            if (var462) {
                                var var79: Int;
                                var79 = var58 + 1;
                                for (var474 in var239...var79) {
                                    var var476: LevelMap;
                                    if (this._level == null) {
                                        var476 = null;
                                    } else {
                                        var476 = this._level.map;
                                    }
                                    var var509: LevelMap;
                                    var var85: Bool;
                                    if (var76 >= 0 && var76 < var476.wid && var474 >= 0 && var474 < var476.hei) {
                                        var var495: Bool;
                                        if (var76 >= 0 && var76 < var476.wid && var474 >= 0 && var474 < var476.hei) {
                                            var wid4: Int;
                                            wid4 = var476.wid;
                                            var495 = var476.collisions[var76 + var474 * var476.wid] & 1 != 0;
                                        } else {
                                            var495 = true;
                                        }
                                        if (var495) {
                                            var wid10: Int;
                                            wid10 = var476.wid;
                                            if (var476.collisions[var76 + var474 * var476.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var509 = null;
                                                    } else {
                                                        var509 = this._level.map;
                                                    }
                                                    if (var76 >= 0 && var76 < var509.wid && var474 >= 0 && var474 < var509.hei) {
                                                        if (var509.collisions[var76 + var474 * var509.wid] & 8 != 0) {
                                                            if (var76 < 0 || var76 >= var509.wid || var474 + 1 < 0 || var474 + 1 >= var509.hei || var509.collisions[var76 + (var474 + 1) * var509.wid] & 1 != 0) {
                                                                var85 = var76 >= 0 && var76 < var509.wid && var474 - 1 >= 0 && var474 - 1 < var509.hei && var509.collisions[var76 + (var474 - 1) * var509.wid] & 512 != 0;
                                                            } else {
                                                                var85 = true;
                                                            }
                                                        } else {
                                                            var85 = false;
                                                        }
                                                    } else {
                                                        var85 = false;
                                                    }
                                                } else {
                                                    var85 = false;
                                                }
                                            } else {
                                                var85 = true;
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var509 = null;
                                            } else {
                                                var509 = this._level.map;
                                            }
                                            if (var76 >= 0 && var76 < var509.wid && var474 >= 0 && var474 < var509.hei) {
                                                if (var509.collisions[var76 + var474 * var509.wid] & 8 != 0) {
                                                    if (var76 < 0 || var76 >= var509.wid || var474 + 1 < 0 || var474 + 1 >= var509.hei || var509.collisions[var76 + (var474 + 1) * var509.wid] & 1 != 0) {
                                                        var85 = var76 >= 0 && var76 < var509.wid && var474 - 1 >= 0 && var474 - 1 < var509.hei && var509.collisions[var76 + (var474 - 1) * var509.wid] & 512 != 0;
                                                    } else {
                                                        var85 = true;
                                                    }
                                                } else {
                                                    var85 = false;
                                                }
                                            } else {
                                                var85 = false;
                                            }
                                        } else {
                                            var85 = false;
                                        }
                                    }
                                    var var87: Bool;
                                    if (!var85) {
                                        var var563: LevelMap;
                                        if (this._level == null) {
                                            var563 = null;
                                        } else {
                                            var563 = this._level.map;
                                        }
                                        var var565: Int;
                                        var565 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var563.wid;
                                        var var568: Int;
                                        var568 = var76 + var474 * var563.wid;
                                        if (var568 >= var563.fastSpots.length) {
                                            var87 = false;
                                        } else {
                                            var var573: SpotFlags;
                                            var573 = var563.fastSpots[var568];
                                            if (var573 != null) {
                                                var var577: Int;
                                                if (var565 > 31) {
                                                    var577 = var573.high;
                                                } else {
                                                    var577 = var573.low;
                                                }
                                                var87 = var577 & 1 << var565 != 0;
                                            } else {
                                                var87 = false;
                                            }
                                        }
                                    } else {
                                        var87 = true;
                                    }
                                    if (!var87) {
                                        var473 = false;
                                        break;
                                    }
                                    var var583: Int;
                                    var583 = var472 - var468;
                                    var472 = var583;
                                    if (var583 < 0) {
                                        var76 += var77;
                                        var472 += var465;
                                    }
                                }
                            } else {
                                var var589: Int;
                                var589 = var58 + 1;
                                for (var590 in var239...var589) {
                                    var var592: LevelMap;
                                    if (this._level == null) {
                                        var592 = null;
                                    } else {
                                        var592 = this._level.map;
                                    }
                                    var var628: LevelMap;
                                    var var683: Bool;
                                    if (var590 >= 0 && var590 < var592.wid && var76 >= 0 && var76 < var592.hei) {
                                        var var614: Bool;
                                        if (var590 >= 0 && var590 < var592.wid && var76 >= 0 && var76 < var592.hei) {
                                            var wid12: Int;
                                            wid12 = var592.wid;
                                            var614 = var592.collisions[var590 + var76 * var592.wid] & 1 != 0;
                                        } else {
                                            var614 = true;
                                        }
                                        if (var614) {
                                            var wid13: Int;
                                            wid13 = var592.wid;
                                            if (var592.collisions[var590 + var76 * var592.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var628 = null;
                                                    } else {
                                                        var628 = this._level.map;
                                                    }
                                                    if (var590 >= 0 && var590 < var628.wid && var76 >= 0 && var76 < var628.hei) {
                                                        if (var628.collisions[var590 + var76 * var628.wid] & 8 != 0) {
                                                            if (var590 < 0 || var590 >= var628.wid || var76 + 1 < 0 || var76 + 1 >= var628.hei || var628.collisions[var590 + (var76 + 1) * var628.wid] & 1 != 0) {
                                                                var683 = var590 >= 0 && var590 < var628.wid && var76 - 1 >= 0 && var76 - 1 < var628.hei && var628.collisions[var590 + (var76 - 1) * var628.wid] & 512 != 0;
                                                            } else {
                                                                var683 = true;
                                                            }
                                                        } else {
                                                            var683 = false;
                                                        }
                                                    } else {
                                                        var683 = false;
                                                    }
                                                } else {
                                                    var683 = false;
                                                }
                                            } else {
                                                var683 = true;
                                            }
                                        } else {
                                            var683 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var628 = null;
                                            } else {
                                                var628 = this._level.map;
                                            }
                                            if (var590 >= 0 && var590 < var628.wid && var76 >= 0 && var76 < var628.hei) {
                                                if (var628.collisions[var590 + var76 * var628.wid] & 8 != 0) {
                                                    if (var590 < 0 || var590 >= var628.wid || var76 + 1 < 0 || var76 + 1 >= var628.hei || var628.collisions[var590 + (var76 + 1) * var628.wid] & 1 != 0) {
                                                        var683 = var590 >= 0 && var590 < var628.wid && var76 - 1 >= 0 && var76 - 1 < var628.hei && var628.collisions[var590 + (var76 - 1) * var628.wid] & 512 != 0;
                                                    } else {
                                                        var683 = true;
                                                    }
                                                } else {
                                                    var683 = false;
                                                }
                                            } else {
                                                var683 = false;
                                            }
                                        } else {
                                            var683 = false;
                                        }
                                    }
                                    var var693: Bool;
                                    if (!var683) {
                                        var var685: LevelMap;
                                        if (this._level == null) {
                                            var685 = null;
                                        } else {
                                            var685 = this._level.map;
                                        }
                                        var var687: Int;
                                        var687 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var685.wid;
                                        var var690: Int;
                                        var690 = var590 + var76 * var685.wid;
                                        if (var690 >= var685.fastSpots.length) {
                                            var693 = false;
                                        } else {
                                            var var696: SpotFlags;
                                            var696 = var685.fastSpots[var690];
                                            if (var696 != null) {
                                                var var700: Int;
                                                if (var687 > 31) {
                                                    var700 = var696.high;
                                                } else {
                                                    var700 = var696.low;
                                                }
                                                var693 = var700 & 1 << var687 != 0;
                                            } else {
                                                var693 = false;
                                            }
                                        }
                                    } else {
                                        var693 = true;
                                    }
                                    if (!var693) {
                                        var473 = false;
                                        break;
                                    }
                                    var var706: Int;
                                    var706 = var472 - var468;
                                    var472 = var706;
                                    if (var706 < 0) {
                                        var76 += var77;
                                        var472 += var465;
                                    }
                                }
                            }
                            var194 = var473;
                        }
                    } else {
                        var var710: Int;
                        var710 = var203;
                        var var711: Int;
                        var711 = var216;
                        var var712: Int;
                        var712 = var225;
                        var var713: Int;
                        var713 = var238;
                        var var88: ((Int, Int) -> Bool);
                        if (false) {
                            var88 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var88 = this.isPositionEmpty;
                        }
                        if (var88(var203, var216) && var88(var225, var238)) {
                            var var717: Int;
                            var717 = var238 - var216;
                            var var718: Int;
                            var718 = var225 - var203;
                            var var720: Int;
                            var720 = (var717 < 0 ? -var717 : var717);
                            var var722: Int;
                            var722 = (var718 < 0 ? -var718 : var718);
                            var var723: Bool;
                            var723 = var720 > var722;
                            if (var720 > var722) {
                                var710 = var216;
                                var711 = var203;
                                var712 = var238;
                                var713 = var225;
                            }
                            if (var712 < var710) {
                                var var724: Int;
                                var724 = var710;
                                var710 = var712;
                                var712 = var724;
                                var var725: Int;
                                var725 = var711;
                                var711 = var713;
                                var713 = var725;
                            }
                            var var726: Int;
                            var726 = var712 - var710;
                            var var727: Int;
                            var727 = var713 - var711;
                            var var731: Int;
                            var731 = Math.floor((var713 - var711 < 0 ? -var727 : var727));
                            var var735: Int;
                            var735 = Math.floor(var726 / 2.0);
                            var var736: Int;
                            var736 = var711;
                            var var737: Int;
                            var737 = (var711 < var713 ? 1 : -1);
                            var var738: Bool;
                            var738 = true;
                            if (var723) {
                                var var741: Int;
                                var741 = var712 + 1;
                                for (var742 in var710...var741) {
                                    if (!var88(var736, var742)) {
                                        var738 = false;
                                        break;
                                    }
                                    var var745: Int;
                                    var745 = var735 - var731;
                                    var735 = var745;
                                    if (var745 < 0) {
                                        var736 += var737;
                                        var735 += var726;
                                    }
                                }
                            } else {
                                var var751: Int;
                                var751 = var712 + 1;
                                for (var752 in var710...var751) {
                                    if (!var88(var752, var736)) {
                                        var738 = false;
                                        break;
                                    }
                                    var var755: Int;
                                    var755 = var735 - var731;
                                    var735 = var755;
                                    if (var755 < 0) {
                                        var736 += var737;
                                        var735 += var726;
                                    }
                                }
                            }
                            var194 = var738;
                        } else {
                            var194 = false;
                        }
                    }
                }
            } else {
                var194 = false;
            }
            if (var194) {
                ta.carrier = b;
                var var764: Null<Int>;
                if (cast(isCritical, Bool)) {
                    var764 = super.getOldSkillInfos("ark2").props.dps;
                } else {
                    var764 = super.getOldSkillInfos("shoot").props.dps;
                }
                ta.overrideBaseDamage(var764);
                tool.atk.AttackUtils.hit(ta, e1);
                var oldSkill2: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).playHitSfx(null, null, false, 0.0, null);
                if (!Std.is(e1, en.Mob)) {
                    var var783: Int;
                    if (e1 == null) {
                        var783 = b.dir;
                    } else {
                        var bCx3: Int;
                        bCx3 = b.cx;
                        var bCx4: Float;
                        bCx4 = b.cx;
                        var bXr2: Float;
                        bXr2 = b.xr;
                        var var787: Float;
                        var787 = bCx4 + b.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e1.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var783 = ((e1Cx8 + e1.xr) * 24.0 < var787 * 24.0 ? -1 : 1);
                    }
                    var var802: Float;
                    var802 = var783 * (0.4 + Math.random() * 0.19999999999999996);
                    var oldSkillInfos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos2 = super.getOldSkillInfos("shoot");
                    var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props3 = oldSkillInfos2.props;
                    var var808: Float;
                    var808 = var802 * cast(oldSkillInfos2.props.bump, Float);
                    var var814: Float;
                    var814 = -(0.1 + Math.random() * 0.1);
                    var oldSkillInfos3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos3 = super.getOldSkillInfos("shoot");
                    var props4: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props4 = oldSkillInfos3.props;
                    e1.bump(var808, var814 * cast(oldSkillInfos3.props.bump, Float), null);
                }
                if (ta.isSuccess()) {
                    e1.setAffectS(8, super.getOldSkillInfos("shoot").lockAiAfter * e1.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var108: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            var var16: LevelMap;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var108 = !(eCx < 0 || eCx >= var16.wid || eCy < 0 || eCy >= var16.hei || var16.collisions[eCx + eCy * var16.wid] & 1 != 0);
        } else {
            var108 = false;
        }
        var var109: Bool;
        var var25: Null<Int>;
        var var2: Entity;
        var var29: Bool;
        if (var108) {
            var109 = false;
            var25 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var29 = false;
            } else {
                var var112: LevelMap;
                if (this._level == null) {
                    var112 = null;
                } else {
                    var112 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var29 = eCx2 < 0 || eCx2 >= var112.wid || eCy2 < 0 || eCy2 >= var112.hei || var112.collisions[eCx2 + eCy2 * var112.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var29) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var153: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var166: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var175: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var188: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var189: Int = var153;
            var var32: Int = var166;
            var var33: Int = var175;
            var var34: Int = var188;
            var var191: LevelMap;
            if (this._level == null) {
                var191 = null;
            } else {
                var191 = this._level.map;
            }
            var var21: LevelMap;
            var var40: Bool;
            if (var153 >= 0 && var153 < var191.wid && var166 >= 0 && var166 < var191.hei) {
                if (var153 < 0 || var153 >= var191.wid || var166 < 0 || var166 >= var191.hei || var191.collisions[var153 + var166 * var191.wid] & 1 != 0 && var191.collisions[var153 + var166 * var191.wid] & 4 == 0) {
                    if (var109) {
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                            if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                                if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                    var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = true;
                }
            } else {
                if (var109) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                        if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                            if (var153 < 0 || var153 >= var21.wid || var166 + 1 < 0 || var166 + 1 >= var21.hei || var21.collisions[var153 + (var166 + 1) * var21.wid] & 1 != 0) {
                                var40 = var153 >= 0 && var153 < var21.wid && var166 - 1 >= 0 && var166 - 1 < var21.hei && var21.collisions[var153 + (var166 - 1) * var21.wid] & 512 != 0;
                            } else {
                                var40 = true;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = false;
                }
            }
            var var42: Bool;
            if (!var40) {
                var var277: LevelMap;
                if (this._level == null) {
                    var277 = null;
                } else {
                    var277 = this._level.map;
                }
                var var279: Int;
                var279 = cast(var25, Int);
                var var282: Int;
                var282 = var153 + var166 * var277.wid;
                if (var282 >= var277.fastSpots.length) {
                    var42 = false;
                } else {
                    var var43: SpotFlags;
                    var43 = var277.fastSpots[var282];
                    if (var43 != null) {
                        var var290: Int;
                        if (var279 > 31) {
                            var290 = var43.high;
                        } else {
                            var290 = var43.low;
                        }
                        var42 = var290 & 1 << var279 != 0;
                    } else {
                        var42 = false;
                    }
                }
            } else {
                var42 = true;
            }
            var var406: Bool;
            if (var42) {
                var var296: LevelMap;
                if (this._level == null) {
                    var296 = null;
                } else {
                    var296 = this._level.map;
                }
                var var38: LevelMap;
                var var44: Bool;
                if (var175 >= 0 && var175 < var296.wid && var188 >= 0 && var188 < var296.hei) {
                    if (var175 < 0 || var175 >= var296.wid || var188 < 0 || var188 >= var296.hei || var296.collisions[var175 + var188 * var296.wid] & 1 != 0 && var296.collisions[var175 + var188 * var296.wid] & 4 == 0) {
                        if (var109) {
                            if (this._level == null) {
                                var38 = null;
                            } else {
                                var38 = this._level.map;
                            }
                            if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                                if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                    if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                        var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                } else {
                    if (var109) {
                        if (this._level == null) {
                            var38 = null;
                        } else {
                            var38 = this._level.map;
                        }
                        if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                            if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                if (var175 < 0 || var175 >= var38.wid || var188 + 1 < 0 || var188 + 1 >= var38.hei || var38.collisions[var175 + (var188 + 1) * var38.wid] & 1 != 0) {
                                    var44 = var175 >= 0 && var175 < var38.wid && var188 - 1 >= 0 && var188 - 1 < var38.hei && var38.collisions[var175 + (var188 - 1) * var38.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                }
                var var45: Bool;
                if (!var44) {
                    var var387: LevelMap;
                    if (this._level == null) {
                        var387 = null;
                    } else {
                        var387 = this._level.map;
                    }
                    var var389: Int;
                    var389 = cast(var25, Int);
                    var var392: Int;
                    var392 = var175 + var188 * var387.wid;
                    if (var392 >= var387.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var397: SpotFlags;
                        var397 = var387.fastSpots[var392];
                        if (var397 != null) {
                            var var401: Int;
                            if (var389 > 31) {
                                var401 = var397.high;
                            } else {
                                var401 = var397.low;
                            }
                            var45 = var401 & 1 << var389 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var406 = !var45;
            } else {
                var406 = true;
            }
            if (var406) {
                return false;
            }
            var var409: Int = var188 - var166;
            var var410: Int = var175 - var153;
            var var412: Int = (var409 < 0 ? -var409 : var409);
            var var414: Int = (var410 < 0 ? -var410 : var410);
            var var415: Bool = var412 > var414;
            if (var412 > var414) {
                var189 = var166;
                var32 = var153;
                var33 = var188;
                var34 = var175;
            }
            if (var33 < var189) {
                var var416: Int;
                var416 = var189;
                var189 = var33;
                var33 = var416;
                var var417: Int;
                var417 = var32;
                var32 = var34;
                var34 = var417;
            }
            var var418: Int = var33 - var189;
            var var419: Int = var34 - var32;
            var var421: Int = Math.floor((var34 - var32 < 0 ? -var419 : var419));
            var var425: Int = Math.floor(var418 / 2.0);
            var var49: Int = var32;
            var var50: Int = (var32 < var34 ? 1 : -1);
            var var426: Bool = true;
            if (var415) {
                var var52: Int;
                var52 = var33 + 1;
                for (var427 in var189...var52) {
                    var var429: LevelMap;
                    if (var2._level == null) {
                        var429 = null;
                    } else {
                        var429 = var2._level.map;
                    }
                    var var462: LevelMap;
                    var var58: Bool;
                    if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                        var var448: Bool;
                        if (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                            var wid2: Int;
                            wid2 = var429.wid;
                            var448 = var429.collisions[var49 + var427 * var429.wid] & 1 != 0;
                        } else {
                            var448 = true;
                        }
                        if (var448) {
                            var wid3: Int;
                            wid3 = var429.wid;
                            if (var429.collisions[var49 + var427 * var429.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var462 = null;
                                    } else {
                                        var462 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                        if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            var58 = true;
                        }
                    } else {
                        if (var109) {
                            if (var2._level == null) {
                                var462 = null;
                            } else {
                                var462 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var49 + (var427 + 1) * var462.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var49 + (var427 - 1) * var462.wid] & 512 != 0;
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = false;
                        }
                    }
                    var var60: Bool;
                    if (!var58) {
                        var var516: LevelMap;
                        if (var2._level == null) {
                            var516 = null;
                        } else {
                            var516 = var2._level.map;
                        }
                        var var518: Int;
                        var518 = cast(var25, Int);
                        var wid4: Int;
                        wid4 = var516.wid;
                        var var521: Int;
                        var521 = var49 + var427 * var516.wid;
                        if (var521 >= var516.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var526: SpotFlags;
                            var526 = var516.fastSpots[var521];
                            if (var526 != null) {
                                var var530: Int;
                                if (var518 > 31) {
                                    var530 = var526.high;
                                } else {
                                    var530 = var526.low;
                                }
                                var60 = var530 & 1 << var518 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var426 = false;
                        break;
                    }
                    var var536: Int;
                    var536 = var425 - var421;
                    var425 = var536;
                    if (var536 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            } else {
                var var542: Int;
                var542 = var33 + 1;
                for (var543 in var189...var542) {
                    var var545: LevelMap;
                    if (var2._level == null) {
                        var545 = null;
                    } else {
                        var545 = var2._level.map;
                    }
                    var var581: LevelMap;
                    var var636: Bool;
                    if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                        var var567: Bool;
                        if (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) {
                            var wid5: Int;
                            wid5 = var545.wid;
                            var567 = var545.collisions[var543 + var49 * var545.wid] & 1 != 0;
                        } else {
                            var567 = true;
                        }
                        if (var567) {
                            var wid6: Int;
                            wid6 = var545.wid;
                            if (var545.collisions[var543 + var49 * var545.wid] & 4 == 0) {
                                if (var109) {
                                    if (var2._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = var2._level.map;
                                    }
                                    if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                        if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                            if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                                var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                            } else {
                                                var636 = true;
                                            }
                                        } else {
                                            var636 = false;
                                        }
                                    } else {
                                        var636 = false;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = true;
                            }
                        } else {
                            var636 = true;
                        }
                    } else {
                        if (var109) {
                            if (var2._level == null) {
                                var581 = null;
                            } else {
                                var581 = var2._level.map;
                            }
                            if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                    if (var543 < 0 || var543 >= var581.wid || var49 + 1 < 0 || var49 + 1 >= var581.hei || var581.collisions[var543 + (var49 + 1) * var581.wid] & 1 != 0) {
                                        var636 = var543 >= 0 && var543 < var581.wid && var49 - 1 >= 0 && var49 - 1 < var581.hei && var581.collisions[var543 + (var49 - 1) * var581.wid] & 512 != 0;
                                    } else {
                                        var636 = true;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = false;
                            }
                        } else {
                            var636 = false;
                        }
                    }
                    var var646: Bool;
                    if (!var636) {
                        var var638: LevelMap;
                        if (var2._level == null) {
                            var638 = null;
                        } else {
                            var638 = var2._level.map;
                        }
                        var var640: Int;
                        var640 = cast(var25, Int);
                        var wid7: Int;
                        wid7 = var638.wid;
                        var var643: Int;
                        var643 = var543 + var49 * var638.wid;
                        if (var643 >= var638.fastSpots.length) {
                            var646 = false;
                        } else {
                            var var649: SpotFlags;
                            var649 = var638.fastSpots[var643];
                            if (var649 != null) {
                                var var653: Int;
                                if (var640 > 31) {
                                    var653 = var649.high;
                                } else {
                                    var653 = var649.low;
                                }
                                var646 = var653 & 1 << var640 != 0;
                            } else {
                                var646 = false;
                            }
                        }
                    } else {
                        var646 = true;
                    }
                    if (!var646) {
                        var426 = false;
                        break;
                    }
                    var var659: Int;
                    var659 = var425 - var421;
                    var425 = var659;
                    if (var659 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            }
            return var426;
        }
        var var663: Int = var153;
        var var664: Int = var166;
        var var665: Int = var175;
        var var666: Int = var188;
        var var61: ((Int, Int) -> Bool);
        if (var109) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var671: Int;
        var var673: Int;
        if (var61(var153, var166) && var61(var175, var188)) {
            var var670: Int = var188 - var166;
            var671 = var175 - var153;
            var673 = (var670 < 0 ? -var670 : var670);
        } else {
            return false;
        }
        var var675: Int = (var671 < 0 ? -var671 : var671);
        var var676: Bool = var673 > var675;
        if (var673 > var675) {
            var663 = var166;
            var664 = var153;
            var665 = var188;
            var666 = var175;
        }
        if (var665 < var663) {
            var var677: Int = var663;
            var663 = var665;
            var665 = var677;
            var var678: Int = var664;
            var664 = var666;
            var666 = var678;
        }
        var var679: Int = var665 - var663;
        var var680: Int = var666 - var664;
        var var684: Int = Math.floor((var666 - var664 < 0 ? -var680 : var680));
        var var688: Int = Math.floor(var679 / 2.0);
        var var689: Int = var664;
        var var690: Int = (var664 < var666 ? 1 : -1);
        var var691: Bool = true;
        if (var676) {
            var var694: Int = var665 + 1;
            for (var695 in var663...var694) {
                if (!var61(var689, var695)) {
                    var691 = false;
                    break;
                }
                var var698: Int;
                var698 = var688 - var684;
                var688 = var698;
                if (var698 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        } else {
            var var704: Int = var665 + 1;
            for (var705 in var663...var704) {
                if (!var61(var705, var689)) {
                    var691 = false;
                    break;
                }
                var var708: Int;
                var708 = var688 - var684;
                var688 = var708;
                if (var708 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        }
        return var691;
    }

    public function arrowX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_arrowTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function arrowY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_arrowTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.get_arrowTipTracks() == null) {
            return;
        }
        this._level.fx.candleFire(this.arrowX(), this.arrowY());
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
                var var63: LevelMap;
                if (this._level == null) {
                    var63 = null;
                } else {
                    var63 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var65: Int;
                var65 = this.cy + 1;
                var var88: LevelMap;
                var var90: Int;
                var var91: Int;
                if (cx2 < 0 || cx2 >= var63.wid || var65 < 0 || var65 >= var63.hei || var63.collisions[cx2 + var65 * var63.wid] & 1 != 0) {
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
                                var88 = null;
                            } else {
                                var88 = this._level.map;
                            }
                            var90 = this.cx;
                            var91 = this.cy;
                            var19 = var90 >= 0 && var90 < var88.wid && var91 >= 0 && var91 < var88.hei && var88.collisions[var90 + var91 * var88.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var88 = null;
                        } else {
                            var88 = this._level.map;
                        }
                        var90 = this.cx;
                        var91 = this.cy;
                        var19 = var90 >= 0 && var90 < var88.wid && var91 >= 0 && var91 < var88.hei && var88.collisions[var90 + var91 * var88.wid] & 512 != 0;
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
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var var24: Bool;
            if (super.moveBlocked()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dir2: Int;
                dir2 = this.dir;
                var var109: Int;
                if (aTarget3 == null) {
                    var109 = this.dir;
                } else {
                    var109 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var24 = dir2 != var109;
            } else {
                var24 = false;
            }
            if (var24) {
                return;
            }
            var d: Float = (cast 11) * 0.75;
            var aTarget4: Entity = this.aTarget;
            var var126: Float;
            if (aTarget4 == null) {
                var126 = 99999.0;
            } else {
                var var127: Float;
                if (aTarget4 == null) {
                    var127 = 99999.0;
                } else {
                    var var134: Float;
                    var134 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var var147: Float;
                    var147 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                    var127 = var134 * var134 + var147 * var147;
                }
                var126 = Math.sqrt(var127);
            }
            if (d / 2.0 >= var126 && super.get_pf() == this.aTarget.get_pf() && this.aTarget.canBeDetected() && !super.hasSkillCharging()) {
                if (!super.moveBlocked()) {
                    super.lookAt(this.aTarget);
                }
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("atkMelee");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "atkMelee";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            } else {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var var167: Float;
                if (aTarget5 == null) {
                    var167 = 99999.0;
                } else {
                    var var169: Float;
                    if (aTarget5 == null) {
                        var169 = 99999.0;
                    } else {
                        var var179: Float;
                        var179 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var var193: Float;
                        var193 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var169 = var179 * var179 + var193 * var193;
                    }
                    var167 = Math.sqrt(var169);
                }
                if ((cast 11) * 0.75 >= var167 && !super.hasSkillCharging()) {
                    if (super.lookAtDelayed(this.aTarget) && !super.moveBlocked()) {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var var206: Int;
                        if (aTarget6 == null) {
                            var206 = this.dir;
                        } else {
                            var206 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var221: Float;
                        if (super.get_pf() == null) {
                            var221 = 0.0;
                        } else {
                            var var225: Float;
                            var225 = this.cx + this.xr;
                            var var229: Int;
                            if (-var206 == -1) {
                                var229 = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                var229 = pf.left + pf.wid - 1 + 1;
                            }
                            var var238: Float;
                            var238 = var225 - var229;
                            var221 = (var238 < 0.0 ? -var238 : var238);
                        }
                        if (var221 >= 2.0 && !this.cd._hasSetF(-2120220672, 0.6 * this.cd.baseFps, false)) {
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var dodge2: OldSkill;
                            dodge2 = this.dodge;
                            var var270: Int;
                            if (aTarget2 == null) {
                                var270 = this.dir;
                            } else {
                                var270 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            dodge2.prepare(-var270);
                        } else {
                            var var329: Bool;
                            if (this.swap.isReady() && super.get_pf() != null && super.get_pf().wid >= 6) {
                                var aTarget7: Entity;
                                aTarget7 = this.aTarget;
                                var var293: Int;
                                if (aTarget7 == null) {
                                    var293 = this.dir;
                                } else {
                                    var293 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var var308: Float;
                                if (super.get_pf() == null) {
                                    var308 = 0.0;
                                } else {
                                    var var312: Float;
                                    var312 = this.cx + this.xr;
                                    var var316: Int;
                                    if (-var293 == -1) {
                                        var316 = super.get_pf().left;
                                    } else {
                                        var pf2: Platform;
                                        pf2 = super.get_pf();
                                        var316 = pf2.left + pf2.wid - 1 + 1;
                                    }
                                    var var325: Float;
                                    var325 = var312 - var316;
                                    var308 = (var325 < 0.0 ? -var325 : var325);
                                }
                                var329 = var308 < 2.0;
                            } else {
                                var329 = false;
                            }
                            var var56: Bool;
                            if (var329) {
                                var aTarget8: Entity;
                                aTarget8 = this.aTarget;
                                var var332: Float;
                                if (aTarget8 == null) {
                                    var332 = 99999.0;
                                } else {
                                    var var334: Float;
                                    if (aTarget8 == null) {
                                        var334 = 99999.0;
                                    } else {
                                        var var344: Float;
                                        var344 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                                        var var357: Float;
                                        var357 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                                        var334 = var344 * var344 + var357 * var357;
                                    }
                                    var332 = Math.sqrt(var334);
                                }
                                var56 = var332 <= 3.0;
                            } else {
                                var56 = false;
                            }
                            if (var56 && !this.cd._hasSetF(-2118123520, 3.5 * this.cd.baseFps, false) && !super.moveBlocked()) {
                                var aTarget9: Entity;
                                aTarget9 = this.aTarget;
                                var swap2: OldSkill;
                                swap2 = this.swap;
                                var var400: Int;
                                if (aTarget9 == null) {
                                    var400 = this.dir;
                                } else {
                                    var400 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                swap2.prepare(var400);
                            } else {
                                this.move.stop();
                            }
                        }
                    }
                } else {
                    var aTarget10: Entity;
                    aTarget10 = this.aTarget;
                    var var417: Float;
                    if (aTarget10 == null) {
                        var417 = 99999.0;
                    } else {
                        var var419: Float;
                        if (aTarget10 == null) {
                            var419 = 99999.0;
                        } else {
                            var var429: Float;
                            var429 = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                            var var444: Float;
                            var444 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget10.cy + aTarget10.yr - 0.020833333333333332 * aTarget10.hei);
                            var419 = var429 * var429 + var444 * var444;
                        }
                        var417 = Math.sqrt(var419);
                    }
                    if ((cast 11) < var417 && !super.hasSkillCharging()) {
                        var aTarget11: Entity;
                        aTarget11 = this.aTarget;
                        var var453: Int;
                        if (aTarget11 == null) {
                            var453 = this.dir;
                        } else {
                            var453 = ((aTarget11.cx + aTarget11.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var468: Float;
                        if (super.get_pf() == null) {
                            var468 = 0.0;
                        } else {
                            var var472: Float;
                            var472 = this.cx + this.xr;
                            var var475: Int;
                            if (var453 == -1) {
                                var475 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                var475 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var var484: Float;
                            var484 = var472 - var475;
                            var468 = (var484 < 0.0 ? -var484 : var484);
                        }
                        if (var468 <= 1.0) {
                            if (!super.moveBlocked()) {
                                super.lookAtDelayed(this.aTarget);
                            }
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            var move2: tool.AutoMove;
                            move2 = this.move;
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            var aTarget12: Entity;
                            aTarget12 = this.aTarget;
                            var var500: Int;
                            if (aTarget12 == null) {
                                var500 = this.dir;
                            } else {
                                var500 = ((aTarget12.cx + aTarget12.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var var514: Int;
                            if (var500 == -1) {
                                var514 = pf4.left;
                            } else {
                                var514 = pf4.left + pf4.wid - 1;
                            }
                            var pf5: Platform;
                            pf5 = super.get_pf();
                            move2.goto(var514, pf5.walkY);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CrossbowMan.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.CrossbowMan.__clid;
    }

    public static function __anon_27724(inf: __ClosureCtx_12740, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12740.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12740.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_12740.Ctx(__param, _, _): __param; }).power, null);
        var nbArrows: Int = ((switch (inf) { case __ClosureCtx_12740.Ctx(_, _, __param): __param; }).elite ? 2 : 1);
        (switch (inf) { case __ClosureCtx_12740.Ctx(_, _, __param): __param; }).throwArrows(nbArrows, a);
        var oldSkill: OldSkill = (switch (inf) { case __ClosureCtx_12740.Ctx(_, _, __param): __param; }).getOldSkill("ark2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "ark2";
        }
        var var29: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        (switch (inf) { case __ClosureCtx_12740.Ctx(_, _, __param): __param; }).queueAttack(var29, false, null);
    }

    public static function __anon_27737(isCritical: __ClosureCtx_12757, b: Entity, this_: tool.atk.AttackData): Void {
        if (!b.dontStopBullets) {
            (switch (isCritical) { case __ClosureCtx_12757.Ctx(_, _, __param): __param; }).explode((switch (isCritical) { case __ClosureCtx_12757.Ctx(_, __param, _): __param; }), this_, b, (switch (isCritical) { case __ClosureCtx_12757.Ctx(__param, _, _): __param; }));
        }
    }

    public static function __anon_27738(a: __ClosureCtx_12759, b: Bool): Void {
        (switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).explode((switch (a) { case __ClosureCtx_12759.Ctx(_, __param, _): __param; }), (switch (a) { case __ClosureCtx_12759.Ctx(__param, _, _): __param; }), null, null);
        var life2: Int = (switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).life;
        if (life2 > 0 && !(switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).destroyed && (switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).cd != null) {
            var cd2: tool.Cooldown = (switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).cd;
            cd2._setF(-2046820352, 0.3 * (switch (a) { case __ClosureCtx_12759.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        }
    }
}
