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
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_12844 {
    Ctx(arg0: en.mob.Demon, arg1: en.bu.FireBall);
}

class Demon extends en.Mob {
    public static var __eclids: Array<Int> = [47246, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Demon);

    public var isFlying: Bool;
    public var flyTo: tool.CPoint;
    public var flySkill: OldSkill;
    public var flyInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var onFront: Bool;
    public var yFlightOff: Float;
    public var remainingShots: Int;
    public var hoverSprYOffset: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.hoverSprYOffset = 0.0;
        this.remainingShots = 0;
        super(lvl, x, y, "Demon", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.isFlying = false;
        this.flyTo = new tool.CPoint(this.cx, this.cy);
        super.setAffectResist(88, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Demon {
        var e: en.mob.Demon = new en.mob.Demon(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.yFlightOff = 0.0;
        var get2: SpriteLib = Assets.lib.get("atlas/Demon.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Demon0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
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
        if (!var18) {
            return this.isUnconscious();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walkB", 3, null, () -> this.dy + this.bdy < -0.05, true, null);
        this.spr.get_anim().registerStateAnim("walkC", 2, null, () -> this.dy + this.bdy > 0.05, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkCIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("land", "*", "rise", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "*", "stunIdle", 1.5, null, null);
        var var154: Float = Math.random() * 0.04999999999999993;
        this.sprScaleX = this.sprScaleY = 0.55 + var154;
        this.onFront = false;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(-2042626048);
        atk.addFrontRect(inf.radius, 3.0, 0.75, null, null);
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
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        var oldSkill: OldSkill = this.getOldSkill("chain1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "chain1";
        }
        var var18: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var18, false, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        var var57: Float = Math.ffloor(cast(this._infos.props.delay, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2042626048);
        if (get2 == null || var57 >= get2.frames || !false) {
            if (var57 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2042626048, var57);
                    cd2.fastCheck.set(-2042626048, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var var6: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        var var31: Float = var6 + this.dir * 20;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        fx2.playEnmAnim("fxDemonAtkB/fxDemonAtkB", var31, var36, this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk.getCastSpeed(), null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (a.isSuccess()) {
            this_.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("chain1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 3.0, 0.75, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var var6: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        var var31: Float = var6 + this.dir * 20;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        fx2.playEnmAnim("fxDemonAtkC/fxDemonAtkC", var31, var36, this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnExecute = (this_) -> this.bump(this.dir * cast(inf1.props.bump, Float), 0.0, null);
        atk1.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain2";
            }
            var var14: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var14, true, null);
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("chain2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, 0.75, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        var var6: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        var var31: Float = var6 + this.dir * 20;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        fx2.playEnmAnim("fxDemonAtkB/fxDemonAtkB", var31, var36, this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk2.getCastSpeed(), null);
        return;
    };
        atk2.dynOnExecute = (this_) -> this.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null);
        atk2.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain1";
            }
            var var14: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var14, true, null);
        }
        return;
    };
        this.remainingShots = 0;
        var a: tool.Area = new tool.Area((cast 11) * 24.0 - 60.0, cast 96);
        a.setRelativePos(this, (cast 11) * 24.0 * 0.5 + 60.0, 48.0);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("airShoot");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.canUse = () -> this.isFlying && !this.cd.fastCheck.exists(-2040528896) && this.remainingShots > 0;
        atk3.areas.push(a);
        atk3.dynOnAttackAnim = () -> {
        atk3.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        return;
    };
        atk3.dynOnChargeStart = () -> {
        var var15: Float;
        var var35: Float;
        var var43: Float;
        var var59: Float;
        var var23: Bool;
        var eCd: tool.Cooldown;
        var var73: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var35 = 99999.0;
                    } else {
                        var43 = this.cx + this.xr - (e.cx + e.xr);
                        var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var35 = var43 * var43 + var59 * var59;
                    }
                    var15 = Math.sqrt(var35);
                }
                var23 = var15 <= 8.0;
            } else {
                var23 = false;
            }
            if (var23) {
                e.remainingShots = 0;
                eCd = e.cd;
                var73 = Math.ffloor(cast(inf3.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2040528896);
                if (get2 != null && var73 < get2.frames && false) {
                    continue;
                }
                if (var73 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var73;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2040528896, var73);
                        eCd.fastCheck.set(-2040528896, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var var57: Float;
        var var2: en.mob.Demon = this;
        var2.remainingShots--;
        var remainingShots2: Int = this.remainingShots;
        if (remainingShots2 <= 0) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2038431744);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        atk3.playReleaseSfx(null, null, false, 0.0, null);
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var57 = 0.0;
        } else {
            var57 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var var97: Float = (this.dir == 1 ? 0.0 : 3.14);
        var propsAng: Float = cast(inf3.props.ang, Float);
        var var26: Float = var57;
        while (var26 < -3.141592653589793) {
            var26 += 6.283185307179586;
        }
        while (var26 > 3.141592653589793) {
            var26 -= 6.283185307179586;
        }
        var var105: Float = var97;
        while (var105 < -3.141592653589793) {
            var105 += 6.283185307179586;
        }
        while (var105 > 3.141592653589793) {
            var105 -= 6.283185307179586;
        }
        var var111: Float = var26 - var105;
        while (var111 < -3.141592653589793) {
            var111 += 6.283185307179586;
        }
        while (var111 > 3.141592653589793) {
            var111 -= 6.283185307179586;
        }
        var ang: Float = (propsAng < var111 ? var97 + propsAng : (var111 < -propsAng ? var97 - propsAng : var57));
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        var b: en.bu.FireBall = new en.bu.FireBall(this, atk, ang, cast(inf3.props.speed, Float));
        b.init();
        b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5);
        this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 0.5;
        b.onBlock = (this_) -> this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        b.onBulletHit = (__anon_27816).bind(__ClosureCtx_12844.Ctx(this, b), _, _);
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        atk = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        var b1: en.bu.FireBall = new en.bu.FireBall(this, atk, ang, cast(inf3.props.speed, Float) - 0.1);
        b1.init();
        b1.setPosPixel((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5 + 22.0);
        this._level.fx.playAnimOld("shot", (b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, this.dir, null, null, null);
        b1.maxDist = (cast 11) * 24.0;
        b1.tail = en.BulletTail.Line(16711680, 1.0, null);
        b1.sprScaleX = b1.sprScaleY = 0.5;
        b1.onBlock = (this_) -> this._level.fx.deflagration((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        b1.onBulletHit = (b, e) -> {
        if (e.isSuccess()) {
            this._level.fx.deflagration((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        }
        return;
        };
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b1.dy + b1.bdy, b1.dx + b1.bdx), 16711680);
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("fly");
        var s: OldSkill = super.createOldSkill(inf4.id, null);
        this.flyInfos = inf4;
        this.flySkill = s;
        s.setTimers(inf4.charge, inf4.coolDown, null);
        s.useSoundsFromMob(inf4);
        s.dynOnChargeStart = () -> {
        var var15: Float;
        var var40: Float;
        var var48: Float;
        var var64: Float;
        var var23: Bool;
        var eCd: tool.Cooldown;
        var var77: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var40 = 99999.0;
                    } else {
                        var48 = this.cx + this.xr - (e.cx + e.xr);
                        var64 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var40 = var48 * var48 + var64 * var64;
                    }
                    var15 = Math.sqrt(var40);
                }
                var23 = var15 <= 12.0;
            } else {
                var23 = false;
            }
            if (var23) {
                eCd = e.cd;
                var77 = Math.ffloor(cast(inf4.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2036334592);
                if (get2 != null && var77 < get2.frames && false) {
                    continue;
                }
                if (var77 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var77;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2036334592, var77);
                        eCd.fastCheck.set(-2036334592, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(-2038431744);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        s.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 10795474);
        s.dynOnExecute = (inf) -> {
        var var14: Int;
        var var32: Float;
        this.startFlight();
        if (this.aTarget == null) {
            this.bump(0.0, -cast(inf4.props.bump, Float), null);
        } else {
            var aTarget2: Entity = this.aTarget;
            var var26: en.mob.Demon = this;
            var data2: Int = cast(s.data, Int);
            if (aTarget2 == null) {
                var14 = this.dir;
            } else {
                var32 = this.cx + this.xr;
                var14 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var32 * 24.0 ? -1 : 1);
            }
            var26.bump(data2 * var14 * 0.15, -cast(inf4.props.bump, Float), null);
        }
        this.lockAiS(inf4.lockAiAfter);
        s.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var4: LevelMap;
        var var34: Bool;
        super.onDamage(a);
        if (this.isFlying) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var34 = !(cx2 < 0 || cx2 >= var4.wid || cy2 < 0 || cy2 >= var4.hei || var4.collisions[cx2 + cy2 * var4.wid] & 1 != 0);
        } else {
            var34 = false;
        }
        if (var34 && a.dmgType == DamageType.Physical) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r, 0.0, null);
            super.bump(-0.2 * a.dirSourceToTarget(), 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public override function postUpdate(): Void {
        var var7: LevelMap;
        var var62: LevelMap;
        var cx2: Int;
        var var64: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var89: LevelMap;
        var var91: Int;
        var var92: Int;
        var var25: String;
        var var138: String;
        var var143: Bool;
        var var43: Bool;
        var var158: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var gameTw2: Tweenie;
        var var50: (Void -> Dynamic);
        var var51: (Void -> Float);
        var var52: ((Dynamic) -> Void);
        var var53: ((Float) -> Void);
        var _tween: Tween;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += this.yFlightOff;
        if (this._level != null) {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            if (var7 != null) {
                if (this._level == null) {
                    var62 = null;
                } else {
                    var62 = this._level.map;
                }
                cx2 = this.cx;
                var64 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var62.wid || var64 < 0 || var64 >= var62.hei || var62.collisions[cx2 + var64 * var62.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var89 = null;
                            } else {
                                var89 = this._level.map;
                            }
                            var91 = this.cx;
                            var92 = this.cy;
                            var20 = var91 >= 0 && var91 < var89.wid && var92 >= 0 && var92 < var89.hei && var89.collisions[var91 + var92 * var89.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var89 = null;
                        } else {
                            var89 = this._level.map;
                        }
                        var91 = this.cx;
                        var92 = this.cy;
                        var20 = var91 >= 0 && var91 < var89.wid && var92 >= 0 && var92 < var89.hei && var89.collisions[var91 + var92 * var89.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20 && !super.isUnconscious()) {
            var yFlightOff3: Float = this.yFlightOff;
            var var119: Float = (-18.0 - this.yFlightOff) * 0.1;
            this.yFlightOff = yFlightOff3 + var119;
        } else {
            var yFlightOff2: Float = this.yFlightOff;
            var var112: Float = (0.0 - this.yFlightOff) * 0.25;
            this.yFlightOff = yFlightOff2 + var112;
        }
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var25 = anim.stack[0].group;
        } else {
            var25 = null;
        }
        if (var25 != "idle") {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                var138 = anim2.stack[0].group;
            } else {
                var138 = null;
            }
            var143 = var138.substring(0, 4) == "walk";
        } else {
            var143 = true;
        }
        if (var143) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var152: Float = cast(this._infos.props.speed, Float) * 2.0 * cd3.baseFps;
            if (cd2.fastCheck.exists(-2034237440)) {
                var43 = true;
            } else {
                var158 = Math.ffloor(var152 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2034237440);
                if (get2 == null || var158 >= get2.frames || !false) {
                    if (var158 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var158;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2034237440, var158);
                            cd2.fastCheck.set(-2034237440, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var43 = false;
            }
            if (!var43) {
                gameTw2 = this._level.game.tw;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var50 = () -> this.hoverSprYOffset;
                if (var50 == null) {
                    var51 = null;
                } else {
                    var51 = () -> cast(var50(), Float);
                }
                var52 = (_setV) -> this.hoverSprYOffset = cast(_setV, Float);
                var53 = var52;
                _tween = gameTw2.create_(var51, var53, null, 5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
                _tween.onEnd = function() {
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        var gameTw: Tweenie = this._level.game.tw;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var12: (Void -> Dynamic) = () -> this.hoverSprYOffset;
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = () -> cast(var12(), Float);
        }
        var var14: ((Dynamic) -> Void) = (_setV) -> this.hoverSprYOffset = cast(_setV, Float);
        var15 = var14;
        var _tween: Tween = gameTw.create_(var13, var15, null, -5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
    };
            }
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.y -= this.hoverSprYOffset;
        }
    }

    public override function onTouch(e: Entity): Void {
        var var11: Bool;
        var var29: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var45: Bool;
        super.onTouch(e);
        if (!this.elite && Std.is(e, en.Hero)) {
            var cd2: tool.Cooldown = this.cd;
            var var25: Float = 1.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2032140288)) {
                var11 = true;
            } else {
                var29 = Math.ffloor(var25 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2032140288);
                if (get2 == null || var29 >= get2.frames || !false) {
                    if (var29 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var29;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2032140288, var29);
                            cd2.fastCheck.set(-2032140288, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var45 = !var11;
        } else {
            var45 = false;
        }
        if (var45 && this.isFlying) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r, 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public function startFlight(): Void {
        this.onFront = true;
        super.setDepth(Const.DP_FOREGROUND);
        this.dx *= 0.2;
        this.dy *= 0.2;
        this.isFlying = true;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.frict = cast(this.flyInfos.props.frict, Float);
        this.flySkill.startCooldown(null);
    }

    public function stopFlight(safely: Bool): Void {
        this.remainingShots = 0;
        this.isFlying = false;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (safely) {
            super.setAffectS(63, 3.0, 0.0, null);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var var34: Float;
        var var9: Bool;
        var var11: Room;
        var var13: LevelMap;
        var var14: Room;
        var var43: LevelMap;
        var var48: Float;
        var var50: Float;
        var var58: Float;
        var var71: Float;
        if (!super.inDetectArea(e)) {
            var var5: Float = this.cx - e.cx;
            if ((var5 < 0.0 ? -var5 : var5) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var34 = this.cy - e.cy;
                var9 = (var34 < 0.0 ? -var34 : var34) >= 3.0;
            } else {
                var9 = false;
            }
        } else {
            var9 = true;
        }
        if (!var9) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var11 = var13.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        if (e._level == null) {
            var14 = null;
        } else {
            if (e._level == null) {
                var43 = null;
            } else {
                var43 = e._level.map;
            }
            var14 = var43.getRoomAt(e.cx, e.cy);
        }
        if (var11 == var14) {
            if (e == null) {
                var48 = 99999.0;
            } else {
                if (e == null) {
                    var50 = 99999.0;
                } else {
                    var58 = this.cx + this.xr - (e.cx + e.xr);
                    var71 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var50 = var58 * var58 + var71 * var71;
                }
                var48 = Math.sqrt(var50);
            }
        } else {
            return false;
        }
        return var48 <= (this.affects[33].length > 0 ? 5.0 : 9.0);
    }

    public function searchShootSpot(minDist: Int, maxDist: Int, searchDir: Int): Bool {
        var var14: LevelMap;
        var var16: Bool;
        var var68: LevelMap;
        var wid2: Int;
        var var85: Bool;
        var wid4: Int;
        var var20: LevelMap;
        var var25: Bool;
        var var152: LevelMap;
        var var154: Int;
        var wid5: Int;
        var var157: Int;
        var var28: SpotFlags;
        var var163: Int;
        var var168: Bool;
        var var172: LevelMap;
        var var175: Bool;
        var var177: LevelMap;
        var wid6: Int;
        var var199: Bool;
        var wid7: Int;
        var var213: LevelMap;
        var var31: Bool;
        var var269: LevelMap;
        var var271: Int;
        var wid8: Int;
        var var274: Int;
        var var280: SpotFlags;
        var var284: Int;
        var var289: Bool;
        var var293: Bool;
        var var296: Bool;
        var var297: Int;
        var var298: Int;
        var var300: Int;
        var var302: Int;
        var var303: Bool;
        var var304: Int;
        var var305: Int;
        var var306: Int;
        var var307: Int;
        var var308: Int;
        var var309: Int;
        var var310: Int;
        var var313: Int;
        var var37: Int;
        var var38: Int;
        var var32: Bool;
        var var41: Int;
        var var316: LevelMap;
        var var40: Bool;
        var var319: LevelMap;
        var wid3: Int;
        var var338: Bool;
        var wid9: Int;
        var var352: LevelMap;
        var var48: Bool;
        var var406: LevelMap;
        var var408: Int;
        var wid10: Int;
        var var411: Int;
        var var417: SpotFlags;
        var var421: Int;
        var var426: Bool;
        var var430: Int;
        var var436: Int;
        var var439: LevelMap;
        var var442: Bool;
        var var444: LevelMap;
        var wid11: Int;
        var var466: Bool;
        var wid12: Int;
        var var480: LevelMap;
        var var535: Bool;
        var var537: LevelMap;
        var var539: Int;
        var wid13: Int;
        var var542: Int;
        var var548: SpotFlags;
        var var552: Int;
        var var557: Bool;
        var var561: Int;
        var var566: Bool;
        var exists2: Bool;
        var d: Int = maxDist;
        while (true) {
            if (minDist < d) {
                var aTarget2: Entity = this.aTarget;
                var var59: Int = this.aTarget.cx + searchDir * d;
                var aTarget3: Entity = this.aTarget;
                var var62: Int = this.aTarget.cy - 3;
                var aTarget4: Entity = this.aTarget;
                var var64: Int = this.aTarget.cx;
                var aTarget5: Entity = this.aTarget;
                var var13: Int = this.aTarget.cy;
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                if (var14 == null) {
                    var16 = true;
                } else {
                    if (this._level == null) {
                        var68 = null;
                    } else {
                        var68 = this._level.map;
                    }
                    if (var59 >= 0 && var59 < var68.wid && var62 >= 0 && var62 < var68.hei) {
                        if (var59 >= 0 && var59 < var68.wid && var62 >= 0 && var62 < var68.hei) {
                            wid2 = var68.wid;
                            var85 = var68.collisions[var59 + var62 * var68.wid] & 1 != 0;
                        } else {
                            var85 = true;
                        }
                        if (var85) {
                            wid4 = var68.wid;
                            if (var68.collisions[var59 + var62 * var68.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var20 = null;
                                    } else {
                                        var20 = this._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var20.wid && var62 >= 0 && var62 < var20.hei) {
                                        if (var20.collisions[var59 + var62 * var20.wid] & 8 != 0) {
                                            if (var59 < 0 || var59 >= var20.wid || var62 + 1 < 0 || var62 + 1 >= var20.hei || var20.collisions[var59 + (var62 + 1) * var20.wid] & 1 != 0) {
                                                var25 = var59 >= 0 && var59 < var20.wid && var62 - 1 >= 0 && var62 - 1 < var20.hei && var20.collisions[var59 + (var62 - 1) * var20.wid] & 512 != 0;
                                            } else {
                                                var25 = true;
                                            }
                                        } else {
                                            var25 = false;
                                        }
                                    } else {
                                        var25 = false;
                                    }
                                } else {
                                    var25 = false;
                                }
                            } else {
                                var25 = true;
                            }
                        } else {
                            var25 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var20 = null;
                            } else {
                                var20 = this._level.map;
                            }
                            if (var59 >= 0 && var59 < var20.wid && var62 >= 0 && var62 < var20.hei) {
                                if (var20.collisions[var59 + var62 * var20.wid] & 8 != 0) {
                                    if (var59 < 0 || var59 >= var20.wid || var62 + 1 < 0 || var62 + 1 >= var20.hei || var20.collisions[var59 + (var62 + 1) * var20.wid] & 1 != 0) {
                                        var25 = var59 >= 0 && var59 < var20.wid && var62 - 1 >= 0 && var62 - 1 < var20.hei && var20.collisions[var59 + (var62 - 1) * var20.wid] & 512 != 0;
                                    } else {
                                        var25 = true;
                                    }
                                } else {
                                    var25 = false;
                                }
                            } else {
                                var25 = false;
                            }
                        } else {
                            var25 = false;
                        }
                    }
                    if (!var25) {
                        if (null != null) {
                            if (this._level == null) {
                                var152 = null;
                            } else {
                                var152 = this._level.map;
                            }
                            var154 = cast(null, Int);
                            wid5 = var152.wid;
                            var157 = var59 + var62 * var152.wid;
                            if (var157 >= var152.fastSpots.length) {
                                var16 = false;
                            } else {
                                var28 = var152.fastSpots[var157];
                                if (var28 != null) {
                                    if (var154 > 31) {
                                        var163 = var28.high;
                                    } else {
                                        var163 = var28.low;
                                    }
                                    var168 = var163 & 1 << var154 != 0;
                                } else {
                                    var168 = false;
                                }
                                var16 = var168;
                            }
                        } else {
                            var16 = false;
                        }
                    } else {
                        var16 = true;
                    }
                }
                if (var16) {
                    if (this._level == null) {
                        var172 = null;
                    } else {
                        var172 = this._level.map;
                    }
                    if (var172 == null) {
                        var175 = true;
                    } else {
                        if (this._level == null) {
                            var177 = null;
                        } else {
                            var177 = this._level.map;
                        }
                        if (var64 >= 0 && var64 < var177.wid && var13 >= 0 && var13 < var177.hei) {
                            if (var64 >= 0 && var64 < var177.wid && var13 >= 0 && var13 < var177.hei) {
                                wid6 = var177.wid;
                                var199 = var177.collisions[var64 + var13 * var177.wid] & 1 != 0;
                            } else {
                                var199 = true;
                            }
                            if (var199) {
                                wid7 = var177.wid;
                                if (var177.collisions[var64 + var13 * var177.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var213 = null;
                                        } else {
                                            var213 = this._level.map;
                                        }
                                        if (var64 >= 0 && var64 < var213.wid && var13 >= 0 && var13 < var213.hei) {
                                            if (var213.collisions[var64 + var13 * var213.wid] & 8 != 0) {
                                                if (var64 < 0 || var64 >= var213.wid || var13 + 1 < 0 || var13 + 1 >= var213.hei || var213.collisions[var64 + (var13 + 1) * var213.wid] & 1 != 0) {
                                                    var31 = var64 >= 0 && var64 < var213.wid && var13 - 1 >= 0 && var13 - 1 < var213.hei && var213.collisions[var64 + (var13 - 1) * var213.wid] & 512 != 0;
                                                } else {
                                                    var31 = true;
                                                }
                                            } else {
                                                var31 = false;
                                            }
                                        } else {
                                            var31 = false;
                                        }
                                    } else {
                                        var31 = false;
                                    }
                                } else {
                                    var31 = true;
                                }
                            } else {
                                var31 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var213 = null;
                                } else {
                                    var213 = this._level.map;
                                }
                                if (var64 >= 0 && var64 < var213.wid && var13 >= 0 && var13 < var213.hei) {
                                    if (var213.collisions[var64 + var13 * var213.wid] & 8 != 0) {
                                        if (var64 < 0 || var64 >= var213.wid || var13 + 1 < 0 || var13 + 1 >= var213.hei || var213.collisions[var64 + (var13 + 1) * var213.wid] & 1 != 0) {
                                            var31 = var64 >= 0 && var64 < var213.wid && var13 - 1 >= 0 && var13 - 1 < var213.hei && var213.collisions[var64 + (var13 - 1) * var213.wid] & 512 != 0;
                                        } else {
                                            var31 = true;
                                        }
                                    } else {
                                        var31 = false;
                                    }
                                } else {
                                    var31 = false;
                                }
                            } else {
                                var31 = false;
                            }
                        }
                        if (!var31) {
                            if (null != null) {
                                if (this._level == null) {
                                    var269 = null;
                                } else {
                                    var269 = this._level.map;
                                }
                                var271 = cast(null, Int);
                                wid8 = var269.wid;
                                var274 = var64 + var13 * var269.wid;
                                if (var274 >= var269.fastSpots.length) {
                                    var175 = false;
                                } else {
                                    var280 = var269.fastSpots[var274];
                                    if (var280 != null) {
                                        if (var271 > 31) {
                                            var284 = var280.high;
                                        } else {
                                            var284 = var280.low;
                                        }
                                        var289 = var284 & 1 << var271 != 0;
                                    } else {
                                        var289 = false;
                                    }
                                    var175 = var289;
                                }
                            } else {
                                var175 = false;
                            }
                        } else {
                            var175 = true;
                        }
                    }
                    var293 = !var175;
                } else {
                    var293 = true;
                }
                if (var293) {
                    var296 = false;
                } else {
                    var297 = var13 - var62;
                    var298 = var64 - var59;
                    var300 = (var297 < 0 ? -var297 : var297);
                    var302 = (var298 < 0 ? -var298 : var298);
                    var303 = var300 > var302;
                    if (var300 > var302) {
                        var304 = var59;
                        var59 = var62;
                        var62 = var304;
                        var305 = var64;
                        var64 = var13;
                        var13 = var305;
                    }
                    if (var64 < var59) {
                        var306 = var59;
                        var59 = var64;
                        var64 = var306;
                        var307 = var62;
                        var62 = var13;
                        var13 = var307;
                    }
                    var308 = var64 - var59;
                    var309 = var13 - var62;
                    var310 = Math.floor((var13 - var62 < 0 ? -var309 : var309));
                    var313 = Math.floor(var308 / 2.0);
                    var37 = var62;
                    var38 = (var62 < var13 ? 1 : -1);
                    var32 = true;
                    if (var303) {
                        var41 = var64 + 1;
                        for (var314 in var59...var41) {
                            if (this._level == null) {
                                var316 = null;
                            } else {
                                var316 = this._level.map;
                            }
                            if (var316 == null) {
                                var40 = true;
                            } else {
                                if (this._level == null) {
                                    var319 = null;
                                } else {
                                    var319 = this._level.map;
                                }
                                if (var37 >= 0 && var37 < var319.wid && var314 >= 0 && var314 < var319.hei) {
                                    if (var37 >= 0 && var37 < var319.wid && var314 >= 0 && var314 < var319.hei) {
                                        wid3 = var319.wid;
                                        var338 = var319.collisions[var37 + var314 * var319.wid] & 1 != 0;
                                    } else {
                                        var338 = true;
                                    }
                                    if (var338) {
                                        wid9 = var319.wid;
                                        if (var319.collisions[var37 + var314 * var319.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var352 = null;
                                                } else {
                                                    var352 = this._level.map;
                                                }
                                                if (var37 >= 0 && var37 < var352.wid && var314 >= 0 && var314 < var352.hei) {
                                                    if (var352.collisions[var37 + var314 * var352.wid] & 8 != 0) {
                                                        if (var37 < 0 || var37 >= var352.wid || var314 + 1 < 0 || var314 + 1 >= var352.hei || var352.collisions[var37 + (var314 + 1) * var352.wid] & 1 != 0) {
                                                            var48 = var37 >= 0 && var37 < var352.wid && var314 - 1 >= 0 && var314 - 1 < var352.hei && var352.collisions[var37 + (var314 - 1) * var352.wid] & 512 != 0;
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
                                        var48 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var352 = null;
                                        } else {
                                            var352 = this._level.map;
                                        }
                                        if (var37 >= 0 && var37 < var352.wid && var314 >= 0 && var314 < var352.hei) {
                                            if (var352.collisions[var37 + var314 * var352.wid] & 8 != 0) {
                                                if (var37 < 0 || var37 >= var352.wid || var314 + 1 < 0 || var314 + 1 >= var352.hei || var352.collisions[var37 + (var314 + 1) * var352.wid] & 1 != 0) {
                                                    var48 = var37 >= 0 && var37 < var352.wid && var314 - 1 >= 0 && var314 - 1 < var352.hei && var352.collisions[var37 + (var314 - 1) * var352.wid] & 512 != 0;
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
                                    if (null != null) {
                                        if (this._level == null) {
                                            var406 = null;
                                        } else {
                                            var406 = this._level.map;
                                        }
                                        var408 = cast(null, Int);
                                        wid10 = var406.wid;
                                        var411 = var37 + var314 * var406.wid;
                                        if (var411 >= var406.fastSpots.length) {
                                            var40 = false;
                                        } else {
                                            var417 = var406.fastSpots[var411];
                                            if (var417 != null) {
                                                if (var408 > 31) {
                                                    var421 = var417.high;
                                                } else {
                                                    var421 = var417.low;
                                                }
                                                var426 = var421 & 1 << var408 != 0;
                                            } else {
                                                var426 = false;
                                            }
                                            var40 = var426;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                            }
                            if (!var40) {
                                var32 = false;
                                break;
                            }
                            var430 = var313 - var310;
                            var313 = var430;
                            if (var430 < 0) {
                                var37 += var38;
                                var313 += var308;
                            }
                        }
                    } else {
                        var436 = var64 + 1;
                        for (var437 in var59...var436) {
                            if (this._level == null) {
                                var439 = null;
                            } else {
                                var439 = this._level.map;
                            }
                            if (var439 == null) {
                                var442 = true;
                            } else {
                                if (this._level == null) {
                                    var444 = null;
                                } else {
                                    var444 = this._level.map;
                                }
                                if (var437 >= 0 && var437 < var444.wid && var37 >= 0 && var37 < var444.hei) {
                                    if (var437 >= 0 && var437 < var444.wid && var37 >= 0 && var37 < var444.hei) {
                                        wid11 = var444.wid;
                                        var466 = var444.collisions[var437 + var37 * var444.wid] & 1 != 0;
                                    } else {
                                        var466 = true;
                                    }
                                    if (var466) {
                                        wid12 = var444.wid;
                                        if (var444.collisions[var437 + var37 * var444.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var480 = null;
                                                } else {
                                                    var480 = this._level.map;
                                                }
                                                if (var437 >= 0 && var437 < var480.wid && var37 >= 0 && var37 < var480.hei) {
                                                    if (var480.collisions[var437 + var37 * var480.wid] & 8 != 0) {
                                                        if (var437 < 0 || var437 >= var480.wid || var37 + 1 < 0 || var37 + 1 >= var480.hei || var480.collisions[var437 + (var37 + 1) * var480.wid] & 1 != 0) {
                                                            var535 = var437 >= 0 && var437 < var480.wid && var37 - 1 >= 0 && var37 - 1 < var480.hei && var480.collisions[var437 + (var37 - 1) * var480.wid] & 512 != 0;
                                                        } else {
                                                            var535 = true;
                                                        }
                                                    } else {
                                                        var535 = false;
                                                    }
                                                } else {
                                                    var535 = false;
                                                }
                                            } else {
                                                var535 = false;
                                            }
                                        } else {
                                            var535 = true;
                                        }
                                    } else {
                                        var535 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var480 = null;
                                        } else {
                                            var480 = this._level.map;
                                        }
                                        if (var437 >= 0 && var437 < var480.wid && var37 >= 0 && var37 < var480.hei) {
                                            if (var480.collisions[var437 + var37 * var480.wid] & 8 != 0) {
                                                if (var437 < 0 || var437 >= var480.wid || var37 + 1 < 0 || var37 + 1 >= var480.hei || var480.collisions[var437 + (var37 + 1) * var480.wid] & 1 != 0) {
                                                    var535 = var437 >= 0 && var437 < var480.wid && var37 - 1 >= 0 && var37 - 1 < var480.hei && var480.collisions[var437 + (var37 - 1) * var480.wid] & 512 != 0;
                                                } else {
                                                    var535 = true;
                                                }
                                            } else {
                                                var535 = false;
                                            }
                                        } else {
                                            var535 = false;
                                        }
                                    } else {
                                        var535 = false;
                                    }
                                }
                                if (!var535) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var537 = null;
                                        } else {
                                            var537 = this._level.map;
                                        }
                                        var539 = cast(null, Int);
                                        wid13 = var537.wid;
                                        var542 = var437 + var37 * var537.wid;
                                        if (var542 >= var537.fastSpots.length) {
                                            var442 = false;
                                        } else {
                                            var548 = var537.fastSpots[var542];
                                            if (var548 != null) {
                                                if (var539 > 31) {
                                                    var552 = var548.high;
                                                } else {
                                                    var552 = var548.low;
                                                }
                                                var557 = var552 & 1 << var539 != 0;
                                            } else {
                                                var557 = false;
                                            }
                                            var442 = var557;
                                        }
                                    } else {
                                        var442 = false;
                                    }
                                } else {
                                    var442 = true;
                                }
                            }
                            if (!var442) {
                                var32 = false;
                                break;
                            }
                            var561 = var313 - var310;
                            var313 = var561;
                            if (var561 < 0) {
                                var37 += var38;
                                var313 += var308;
                            }
                        }
                    }
                    var296 = var32;
                }
                var566 = !var296;
            } else {
                var566 = false;
            }
            if (!var566) {
                break;
            }
            var var51: ui.Console = ui.Console.ME;
            var flags2: haxe.ds.StringMap<Dynamic> = var51.flags;
            exists2 = var51.flags.exists("demon");
            if (exists2) {
                var var569: pr.Level = this._level;
                var fx2: Fx = this._level.fx;
                var aTarget6: Entity = this.aTarget;
                var var574: Float = this.aTarget.cx + searchDir * d;
                var aTarget7: Entity = this.aTarget;
                fx2.markerCase(var574, this.aTarget.cy - 3, 16711680, 0.1);
            }
            d--;
        }
        if (minDist < d) {
            var flyTo2: tool.CPoint = this.flyTo;
            flyTo2.cx = this.aTarget.cx + searchDir * d;
            flyTo2.cy = this.aTarget.cy - 3;
            return true;
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var aTarget3: Entity;
        var var81: Bool;
        var cd2: tool.Cooldown;
        var var82: Float;
        var var14: Bool;
        var var85: Float;
        var var16: Float;
        var var86: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var all: Array<h2d.col.IPoint>;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var109: tool.DecisionHelper.DecisionElement;
        var item3: Dynamic;
        var item2: h2d.col.IPoint;
        var var35: LevelMap;
        var x2: Int;
        var y2: Int;
        var wid2: Int;
        var var126: Bool;
        var var39: LevelMap;
        var x3: Int;
        var y3: Int;
        var var132: Int;
        var wid3: Int;
        var var43: Bool;
        var var147: Bool;
        var var149: LevelMap;
        var x4: Int;
        var y4: Int;
        var var154: Int;
        var wid4: Int;
        var var46: Bool;
        var var171: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhElementsCount2: Int;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var190: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var item5: h2d.col.IPoint;
        var cx2: Int;
        var var11: Float;
        var xr2: Float;
        var cy2: Int;
        var cy3: Float;
        var var199: Float;
        var hei2: Float;
        var var200: Float;
        var x5: Int;
        var y5: Int;
        var var205: Float;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var208: tool.DecisionHelper.DecisionElement;
        var var49: Float;
        var var213: Float;
        var dhElementsCount3: Int;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var226: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var233: tool.DecisionHelper.DecisionElement;
        var random2: Float;
        var t: h2d.col.IPoint;
        var flyTo2: tool.CPoint;
        var cd3: tool.Cooldown;
        var var251: Float;
        var var255: Bool;
        var var257: Float;
        var var258: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var277: Bool;
        var aTarget4: Entity;
        var var282: Int;
        var searchShootSpot2: Bool;
        var aTarget2: Entity;
        var var294: Int;
        var aTarget5: Entity;
        var var308: LevelMap;
        var var311: LevelMap;
        var cx3: Int;
        var var316: Int;
        var yr2: Float;
        var var336: LevelMap;
        var var366: Bool;
        var var346: LevelMap;
        var var348: Int;
        var var349: Int;
        var cd4: tool.Cooldown;
        var var374: Bool;
        var var377: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var396: Bool;
        var dhElementsCount4: Int;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
        var var420: tool.DecisionHelper.DecisionElement;
        var item7: Dynamic;
        var item8: h2d.col.IPoint;
        var var426: LevelMap;
        var x6: Int;
        var y6: Int;
        var wid5: Int;
        var var446: Bool;
        var var448: LevelMap;
        var x7: Int;
        var y7: Int;
        var var453: Int;
        var wid6: Int;
        var var470: Bool;
        var var471: Bool;
        var var473: LevelMap;
        var x8: Int;
        var y8: Int;
        var var478: Int;
        var wid7: Int;
        var var57: Bool;
        var var495: Bool;
        var var497: LevelMap;
        var x9: Int;
        var y9: Int;
        var var502: Int;
        var wid8: Int;
        var var58: Bool;
        var var519: Bool;
        var var521: LevelMap;
        var x10: Int;
        var y10: Int;
        var var526: Int;
        var wid9: Int;
        var var59: Bool;
        var var543: Bool;
        var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
        var dhElementsCount5: Int;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
        var var562: tool.DecisionHelper.DecisionElement;
        var item9: Dynamic;
        var item10: h2d.col.IPoint;
        var y11: Int;
        var var571: Bool;
        var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
        var dhElementsCount6: Int;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
        var var589: tool.DecisionHelper.DecisionElement;
        var item11: Dynamic;
        var item12: h2d.col.IPoint;
        var var595: LevelMap;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
        var var599: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var y12: Int;
        var var607: Int;
        var wid10: Int;
        var var63: Platform;
        var aTarget6: Entity;
        var pf: Platform;
        var dhElementsCount7: Int;
        var dhAll19: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll20: Array<tool.DecisionHelper.DecisionElement>;
        var var627: tool.DecisionHelper.DecisionElement;
        var item13: Dynamic;
        var item14: h2d.col.IPoint;
        var dhAll21: Array<tool.DecisionHelper.DecisionElement>;
        var var634: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var aTarget7: Entity;
        var dhElementsCount8: Int;
        var dhAll22: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll23: Array<tool.DecisionHelper.DecisionElement>;
        var var658: tool.DecisionHelper.DecisionElement;
        var item15: Dynamic;
        var item16: h2d.col.IPoint;
        var cx4: Int;
        var cx5: Float;
        var var665: Float;
        var cy4: Int;
        var yr3: Float;
        var x11: Int;
        var var672: Float;
        var y13: Int;
        var dhAll24: Array<tool.DecisionHelper.DecisionElement>;
        var var677: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var var51: Float;
        var dhElementsCount9: Int;
        var dhAll25: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll26: Array<tool.DecisionHelper.DecisionElement>;
        var var697: tool.DecisionHelper.DecisionElement;
        var item17: Dynamic;
        var item18: h2d.col.IPoint;
        var aTarget8: Entity;
        var cx6: Int;
        var cx7: Float;
        var var705: Float;
        var cy5: Int;
        var yr4: Float;
        var x12: Int;
        var var712: Float;
        var y14: Int;
        var dhAll27: Array<tool.DecisionHelper.DecisionElement>;
        var var717: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var dhElementsCount10: Int;
        var dhAll28: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll29: Array<tool.DecisionHelper.DecisionElement>;
        var var738: tool.DecisionHelper.DecisionElement;
        var item19: Dynamic;
        var item20: h2d.col.IPoint;
        var y15: Int;
        var dhAll30: Array<tool.DecisionHelper.DecisionElement>;
        var var746: tool.DecisionHelper.DecisionElement;
        var score6: Float;
        var var751: LevelMap;
        var x13: Int;
        var groundY: Int;
        var dhElementsCount11: Int;
        var dhAll31: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll32: Array<tool.DecisionHelper.DecisionElement>;
        var var769: tool.DecisionHelper.DecisionElement;
        var score7: Float;
        var dhAll33: Array<tool.DecisionHelper.DecisionElement>;
        var var66: tool.DecisionHelper.DecisionElement;
        var item21: Dynamic;
        var item22: h2d.col.IPoint;
        var var780: LevelMap;
        var x14: Int;
        var y16: Int;
        var var785: Int;
        var wid11: Int;
        var var802: Bool;
        var var804: LevelMap;
        var y17: Int;
        var var810: Int;
        var wid12: Int;
        var var815: Platform;
        var aTarget9: Entity;
        var var820: Bool;
        var dhElementsCount12: Int;
        var dhAll34: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll35: Array<tool.DecisionHelper.DecisionElement>;
        var var833: tool.DecisionHelper.DecisionElement;
        var item23: Dynamic;
        var dhAll36: Array<tool.DecisionHelper.DecisionElement>;
        var var840: tool.DecisionHelper.DecisionElement;
        var score8: Float;
        var random3: Int;
        var flyTo3: tool.CPoint;
        var aTarget10: Entity;
        var var861: Bool;
        var flyTo4: tool.CPoint;
        var aTarget11: Entity;
        var aTargetCx: Int;
        var var866: Int;
        var var869: Float;
        var aTarget12: Entity;
        var var883: Float;
        var var895: Float;
        var var904: Bool;
        var var907: LevelMap;
        var cx8: Int;
        var cy6: Int;
        var var928: Bool;
        var pf2: Platform;
        var var932: LevelMap;
        var cx9: Int;
        var var936: LevelMap;
        var groundY2: Int;
        var var948: Bool;
        var var953: LevelMap;
        var cx10: Int;
        var cy7: Int;
        var var974: Bool;
        var var983: LevelMap;
        var var986: LevelMap;
        var cx11: Int;
        var var991: Int;
        var yr5: Float;
        var var1011: LevelMap;
        var var1043: Bool;
        var var1023: LevelMap;
        var var1025: Int;
        var var1026: Int;
        var var1053: LevelMap;
        var var1056: LevelMap;
        var cx12: Int;
        var var1061: Int;
        var yr6: Float;
        var var1081: LevelMap;
        var var1113: Bool;
        var var1093: LevelMap;
        var var1095: Int;
        var var1096: Int;
        var aTarget13: Entity;
        var var1116: Float;
        var var1125: Float;
        var var1138: Float;
        var var1146: Bool;
        var aTarget14: Entity;
        var var1150: LevelMap;
        var var1153: LevelMap;
        var cx13: Int;
        var var1158: Int;
        var yr7: Float;
        var var1178: LevelMap;
        var var1212: Bool;
        var var1192: LevelMap;
        var var1194: Int;
        var var1195: Int;
        var aTarget15: Entity;
        var var1218: Bool;
        var aTarget16: Entity;
        var var1228: Float;
        var var1230: Float;
        var var1240: Float;
        var var1253: Float;
        var cd5: tool.Cooldown;
        var var1288: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        if (this.isFlying) {
            if (this.aTarget != null) {
                aTarget3 = this.aTarget;
                var81 = !(aTarget3.life > 0 && !aTarget3.destroyed);
            } else {
                var81 = true;
            }
            if (var81) {
                cd2 = this.cd;
                var82 = 5.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-2030043136)) {
                    var14 = true;
                } else {
                    var85 = Math.ffloor(var82 * 1000.0);
                    var16 = 1000.0;
                    var86 = var85 / 1000.0;
                    get2 = cd2.fastCheck.get(-2030043136);
                    if (get2 == null || var86 >= get2.frames || !false) {
                        if (var86 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var86;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-2030043136, var86);
                                cd2.fastCheck.set(-2030043136, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var14 = false;
                }
                if (!var14) {
                    ui.Console.ME.flags.exists("demon");
                    all = Bresenham.getDisc(this.cx, this.cy, 12);
                    dh = new tool.DecisionHelper((cast all : Array<Dynamic>));
                    dhElementsCount = dh.elementsCount;
                    for (var105 in 0...dhElementsCount) {
                        dhAll = cast dh.all;
                        if (!dh.all[var105].out) {
                            dhAll2 = cast dh.all;
                            var109 = dh.all[var105];
                            item3 = var109.item;
                            item2 = var109.item;
                            if (this._level == null) {
                                var35 = null;
                            } else {
                                var35 = this._level.map;
                            }
                            x2 = item2.x;
                            y2 = item2.y;
                            if (x2 >= 0 && x2 < var35.wid && y2 >= 0 && y2 < var35.hei) {
                                wid2 = var35.wid;
                                var126 = var35.collisions[x2 + y2 * var35.wid] & 1 != 0;
                            } else {
                                var126 = true;
                            }
                            if (!var126) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                x3 = item2.x;
                                y3 = item2.y;
                                var132 = item2.y + 1;
                                if (x3 >= 0 && x3 < var39.wid && var132 >= 0 && var132 < var39.hei) {
                                    wid3 = var39.wid;
                                    var43 = var39.collisions[x3 + var132 * var39.wid] & 1 != 0;
                                } else {
                                    var43 = true;
                                }
                                var147 = !var43;
                            } else {
                                var147 = false;
                            }
                            if (var147) {
                                if (this._level == null) {
                                    var149 = null;
                                } else {
                                    var149 = this._level.map;
                                }
                                x4 = item2.x;
                                y4 = item2.y;
                                var154 = item2.y + 2;
                                if (x4 >= 0 && x4 < var149.wid && var154 >= 0 && var154 < var149.hei) {
                                    wid4 = var149.wid;
                                    var46 = var149.collisions[x4 + var154 * var149.wid] & 1 != 0;
                                } else {
                                    var46 = true;
                                }
                            } else {
                                var46 = false;
                            }
                            var171 = !var46;
                        } else {
                            var171 = false;
                        }
                        if (var171) {
                            dhAll3 = cast dh.all;
                            dh.all[var105].out = true;
                        }
                    }
                    dhElementsCount2 = dh.elementsCount;
                    for (var181 in 0...dhElementsCount2) {
                        dhAll4 = cast dh.all;
                        if (!dh.all[var181].out) {
                            dhAll5 = cast dh.all;
                            var190 = dh.all[var181];
                            item4 = var190.item;
                            item5 = var190.item;
                            cx2 = this.cx;
                            var11 = this.cx;
                            xr2 = this.xr;
                            var11 += this.xr;
                            cy2 = this.cy;
                            cy3 = this.cy;
                            var16 = this.yr;
                            var199 = cy3 + var16;
                            hei2 = this.hei;
                            var16 = 0.020833333333333332 * this.hei;
                            var200 = var199 - var16;
                            x5 = item5.x;
                            var16 = item5.x;
                            var16 += 0.5;
                            y5 = item5.y;
                            var205 = item5.y + 0.5;
                            dhAll6 = cast dh.all;
                            var208 = dh.all[var181];
                            var49 = var208.score;
                            var213 = Math.sqrt((var11 - var16) * (var11 - var16) + (var200 - var205) * (var200 - var205));
                            var49 += -var213;
                            var208.score = var49;
                        }
                    }
                    dhElementsCount3 = dh.elementsCount;
                    for (var217 in 0...dhElementsCount3) {
                        dhAll7 = cast dh.all;
                        if (!dh.all[var217].out) {
                            dhAll8 = cast dh.all;
                            var226 = dh.all[var217];
                            item6 = var226.item;
                            var226.item;
                            dhAll9 = cast dh.all;
                            var233 = dh.all[var217];
                            var11 = var233.score;
                            random2 = Math.random();
                            var11 += random2 * 4.0;
                            var233.score = var11;
                        }
                    }
                    t = dh.getBest();
                    if (t != null) {
                        flyTo2 = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
            } else {
                if (this.remainingShots > 0) {
                    cd3 = this.cd;
                    var251 = 0.3 * this.cd.baseFps;
                    if (cd3.fastCheck.exists(-2027945984)) {
                        var255 = true;
                    } else {
                        var257 = Math.ffloor(var251 * 1000.0);
                        var16 = 1000.0;
                        var258 = var257 / 1000.0;
                        get3 = cd3.fastCheck.get(-2027945984);
                        if (get3 == null || var258 >= get3.frames || !false) {
                            if (var258 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var258;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-2027945984, var258);
                                    cd3.fastCheck.set(-2027945984, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var255 = false;
                    }
                    var277 = !var255;
                } else {
                    var277 = false;
                }
                if (var277) {
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var282 = this.dir;
                    } else {
                        var282 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    searchShootSpot2 = this.searchShootSpot(4, 9, -var282);
                    if (!searchShootSpot2) {
                        aTarget2 = this.aTarget;
                        if (aTarget2 == null) {
                            var294 = this.dir;
                        } else {
                            var294 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        this.searchShootSpot(4, 9, var294);
                    }
                }
                if (this.remainingShots <= 0) {
                    aTarget5 = this.aTarget;
                    if (aTarget5._level != null) {
                        if (aTarget5._level == null) {
                            var308 = null;
                        } else {
                            var308 = aTarget5._level.map;
                        }
                        if (var308 != null) {
                            if (aTarget5._level == null) {
                                var311 = null;
                            } else {
                                var311 = aTarget5._level.map;
                            }
                            cx3 = aTarget5.cx;
                            var316 = aTarget5.cy + 1;
                            if (cx3 < 0 || cx3 >= var311.wid || var316 < 0 || var316 >= var311.hei || var311.collisions[cx3 + var316 * var311.wid] & 1 != 0) {
                                yr2 = aTarget5.yr;
                                if (aTarget5._level == null) {
                                    var336 = null;
                                } else {
                                    var336 = aTarget5._level.map;
                                }
                                var11 = var336.getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr);
                                if (yr2 >= var11 && aTarget5.dy == 0.0) {
                                    var366 = true;
                                } else {
                                    if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                        if (aTarget5._level == null) {
                                            var346 = null;
                                        } else {
                                            var346 = aTarget5._level.map;
                                        }
                                        var348 = aTarget5.cx;
                                        var349 = aTarget5.cy;
                                        var366 = var348 >= 0 && var348 < var346.wid && var349 >= 0 && var349 < var346.hei && var346.collisions[var348 + var349 * var346.wid] & 512 != 0;
                                    } else {
                                        var366 = false;
                                    }
                                }
                            } else {
                                if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                    if (aTarget5._level == null) {
                                        var346 = null;
                                    } else {
                                        var346 = aTarget5._level.map;
                                    }
                                    var348 = aTarget5.cx;
                                    var349 = aTarget5.cy;
                                    var366 = var348 >= 0 && var348 < var346.wid && var349 >= 0 && var349 < var346.hei && var346.collisions[var348 + var349 * var346.wid] & 512 != 0;
                                } else {
                                    var366 = false;
                                }
                            }
                        } else {
                            var366 = false;
                        }
                    } else {
                        var366 = false;
                    }
                } else {
                    var366 = false;
                }
                if (var366) {
                    cd4 = this.cd;
                    var16 = this.cd.baseFps;
                    if (cd4.fastCheck.exists(-2038431744)) {
                        var374 = true;
                    } else {
                        var377 = Math.ffloor(1.5 * var16 * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(-2038431744);
                        if (get4 == null || var377 >= get4.frames || !false) {
                            if (var377 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var377;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(-2038431744, var377);
                                    cd4.fastCheck.set(-2038431744, cdInst3);
                                    cd4.cdList.push(cdInst3);
                                }
                            }
                        }
                        var374 = false;
                    }
                    var396 = !var374;
                } else {
                    var396 = false;
                }
                if (var396) {
                    ui.Console.ME.flags.exists("demon");
                    all = Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, 6);
                    dh = new tool.DecisionHelper((cast all : Array<Dynamic>));
                    dhElementsCount4 = dh.elementsCount;
                    for (var411 in 0...dhElementsCount4) {
                        dhAll10 = cast dh.all;
                        if (!dh.all[var411].out) {
                            dhAll11 = cast dh.all;
                            var420 = dh.all[var411];
                            item7 = var420.item;
                            item8 = var420.item;
                            if (this._level == null) {
                                var426 = null;
                            } else {
                                var426 = this._level.map;
                            }
                            x6 = item8.x;
                            y6 = item8.y;
                            if (x6 >= 0 && x6 < var426.wid && y6 >= 0 && y6 < var426.hei) {
                                wid5 = var426.wid;
                                var446 = var426.collisions[x6 + y6 * var426.wid] & 1 != 0;
                            } else {
                                var446 = true;
                            }
                            if (!var446) {
                                if (this._level == null) {
                                    var448 = null;
                                } else {
                                    var448 = this._level.map;
                                }
                                x7 = item8.x;
                                y7 = item8.y;
                                var453 = item8.y - 1;
                                if (x7 >= 0 && x7 < var448.wid && var453 >= 0 && var453 < var448.hei) {
                                    wid6 = var448.wid;
                                    var470 = var448.collisions[x7 + var453 * var448.wid] & 1 != 0;
                                } else {
                                    var470 = true;
                                }
                                var471 = !var470;
                            } else {
                                var471 = false;
                            }
                            if (var471) {
                                if (this._level == null) {
                                    var473 = null;
                                } else {
                                    var473 = this._level.map;
                                }
                                x8 = item8.x;
                                y8 = item8.y;
                                var478 = item8.y + 1;
                                if (x8 >= 0 && x8 < var473.wid && var478 >= 0 && var478 < var473.hei) {
                                    wid7 = var473.wid;
                                    var57 = var473.collisions[x8 + var478 * var473.wid] & 1 != 0;
                                } else {
                                    var57 = true;
                                }
                                var495 = !var57;
                            } else {
                                var495 = false;
                            }
                            if (var495) {
                                if (this._level == null) {
                                    var497 = null;
                                } else {
                                    var497 = this._level.map;
                                }
                                x9 = item8.x;
                                y9 = item8.y;
                                var502 = item8.y + 2;
                                if (x9 >= 0 && x9 < var497.wid && var502 >= 0 && var502 < var497.hei) {
                                    wid8 = var497.wid;
                                    var58 = var497.collisions[x9 + var502 * var497.wid] & 1 != 0;
                                } else {
                                    var58 = true;
                                }
                                var519 = !var58;
                            } else {
                                var519 = false;
                            }
                            if (var519) {
                                if (this._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = this._level.map;
                                }
                                x10 = item8.x;
                                y10 = item8.y;
                                var526 = item8.y + 3;
                                if (x10 >= 0 && x10 < var521.wid && var526 >= 0 && var526 < var521.hei) {
                                    wid9 = var521.wid;
                                    var59 = var521.collisions[x10 + var526 * var521.wid] & 1 != 0;
                                } else {
                                    var59 = true;
                                }
                            } else {
                                var59 = false;
                            }
                            var543 = !var59;
                        } else {
                            var543 = false;
                        }
                        if (var543) {
                            dhAll12 = cast dh.all;
                            dh.all[var411].out = true;
                        }
                    }
                    dhElementsCount5 = dh.elementsCount;
                    for (var553 in 0...dhElementsCount5) {
                        dhAll13 = cast dh.all;
                        if (!dh.all[var553].out) {
                            dhAll14 = cast dh.all;
                            var562 = dh.all[var553];
                            item9 = var562.item;
                            item10 = var562.item;
                            y11 = item10.y;
                            var571 = !this.aTarget.sightCheckCase(item10.x, item10.y, false, null);
                        } else {
                            var571 = false;
                        }
                        if (var571) {
                            dhAll15 = cast dh.all;
                            dh.all[var553].out = true;
                        }
                    }
                    dhElementsCount6 = dh.elementsCount;
                    for (var580 in 0...dhElementsCount6) {
                        dhAll16 = cast dh.all;
                        if (!dh.all[var580].out) {
                            dhAll17 = cast dh.all;
                            var589 = dh.all[var580];
                            item11 = var589.item;
                            item12 = var589.item;
                            if (this._level == null) {
                                var595 = null;
                            } else {
                                var595 = this._level.map;
                            }
                            dhAll18 = cast dh.all;
                            var599 = dh.all[var580];
                            score2 = var599.score;
                            y12 = item12.y;
                            var607 = item12.y + 3;
                            wid10 = var595.wid;
                            var63 = var595.platformGrid[item12.x + var607 * var595.wid];
                            aTarget6 = this.aTarget;
                            pf = this.aTarget.get_pf();
                            var16 = (var63 == pf ? 20.0 : 0.0);
                            var599.score = score2 + var16;
                        }
                    }
                    dhElementsCount7 = dh.elementsCount;
                    for (var618 in 0...dhElementsCount7) {
                        dhAll19 = cast dh.all;
                        if (!dh.all[var618].out) {
                            dhAll20 = cast dh.all;
                            var627 = dh.all[var618];
                            item13 = var627.item;
                            item14 = var627.item;
                            dhAll21 = cast dh.all;
                            var634 = dh.all[var618];
                            score3 = var634.score;
                            aTarget7 = this.aTarget;
                            var16 = (item14.y >= this.aTarget.cy - 2 && this.aTarget.cy >= item14.y ? 10.0 : 0.0);
                            var634.score = score3 + var16;
                        }
                    }
                    dhElementsCount8 = dh.elementsCount;
                    for (var649 in 0...dhElementsCount8) {
                        dhAll22 = cast dh.all;
                        if (!dh.all[var649].out) {
                            dhAll23 = cast dh.all;
                            var658 = dh.all[var649];
                            item15 = var658.item;
                            item16 = var658.item;
                            cx4 = this.cx;
                            cx5 = this.cx;
                            var16 = this.xr;
                            var665 = cx5 + var16;
                            cy4 = this.cy;
                            var16 = this.cy;
                            yr3 = this.yr;
                            var16 += this.yr;
                            var49 = this.hei;
                            var16 -= 0.020833333333333332 * var49;
                            x11 = item16.x;
                            var672 = item16.x + 0.5;
                            y13 = item16.y;
                            var49 = item16.y;
                            var49 += 0.5;
                            dhAll24 = cast dh.all;
                            var677 = dh.all[var649];
                            score4 = var677.score;
                            var51 = Math.sqrt((var665 - var672) * (var665 - var672) + (var16 - var49) * (var16 - var49));
                            var51 = -var51;
                            var51 *= 0.3;
                            var677.score = score4 + var51;
                        }
                    }
                    dhElementsCount9 = dh.elementsCount;
                    for (var688 in 0...dhElementsCount9) {
                        dhAll25 = cast dh.all;
                        if (!dh.all[var688].out) {
                            dhAll26 = cast dh.all;
                            var697 = dh.all[var688];
                            item17 = var697.item;
                            item18 = var697.item;
                            aTarget8 = this.aTarget;
                            cx6 = aTarget8.cx;
                            cx7 = aTarget8.cx;
                            var16 = aTarget8.xr;
                            var705 = cx7 + var16;
                            cy5 = aTarget8.cy;
                            var16 = aTarget8.cy;
                            yr4 = aTarget8.yr;
                            var16 += aTarget8.yr;
                            var49 = aTarget8.hei;
                            var16 -= 0.020833333333333332 * var49;
                            x12 = item18.x;
                            var712 = item18.x + 0.5;
                            y14 = item18.y;
                            var49 = item18.y;
                            var49 += 0.5;
                            dhAll27 = cast dh.all;
                            var717 = dh.all[var688];
                            score5 = var717.score;
                            var51 = Math.sqrt((var705 - var712) * (var705 - var712) + (var16 - var49) * (var16 - var49));
                            var51 = (var51 > 3.0 ? 2.0 : 0.0);
                            var717.score = score5 + var51;
                        }
                    }
                    dhElementsCount10 = dh.elementsCount;
                    for (var729 in 0...dhElementsCount10) {
                        dhAll28 = cast dh.all;
                        if (!dh.all[var729].out) {
                            dhAll29 = cast dh.all;
                            var738 = dh.all[var729];
                            item19 = var738.item;
                            item20 = var738.item;
                            y15 = item20.y;
                            dhAll30 = cast dh.all;
                            var746 = dh.all[var729];
                            score6 = var746.score;
                            if (this._level == null) {
                                var751 = null;
                            } else {
                                var751 = this._level.map;
                            }
                            x13 = item20.x;
                            groundY = var751.getGroundY(item20.x, y15);
                            var16 = (groundY - y15 <= 3 ? 3.0 : 0.0);
                            var746.score = score6 + var16;
                        }
                    }
                    dhElementsCount11 = dh.elementsCount;
                    for (var760 in 0...dhElementsCount11) {
                        dhAll31 = cast dh.all;
                        if (!dh.all[var760].out) {
                            dhAll32 = cast dh.all;
                            var769 = dh.all[var760];
                            score7 = var769.score;
                            dhAll33 = cast dh.all;
                            var66 = dh.all[var760];
                            item21 = var66.item;
                            item22 = var66.item;
                            if (this._level == null) {
                                var780 = null;
                            } else {
                                var780 = this._level.map;
                            }
                            x14 = item22.x;
                            y16 = item22.y;
                            var785 = item22.y + 2;
                            if (x14 >= 0 && x14 < var780.wid && var785 >= 0 && var785 < var780.hei) {
                                wid11 = var780.wid;
                                var802 = var780.collisions[x14 + var785 * var780.wid] & 1 != 0;
                            } else {
                                var802 = true;
                            }
                            if (var802) {
                                if (this._level == null) {
                                    var804 = null;
                                } else {
                                    var804 = this._level.map;
                                }
                                y17 = item22.y;
                                var810 = item22.y + 2;
                                wid12 = var804.wid;
                                var815 = var804.platformGrid[item22.x + var810 * var804.wid];
                                aTarget9 = this.aTarget;
                                var820 = var815 == this.aTarget.get_pf();
                            } else {
                                var820 = false;
                            }
                            var769.score = score7 + (var820 ? 5.0 : 0.0);
                        }
                    }
                    dhElementsCount12 = dh.elementsCount;
                    for (var824 in 0...dhElementsCount12) {
                        dhAll34 = cast dh.all;
                        if (!dh.all[var824].out) {
                            dhAll35 = cast dh.all;
                            var833 = dh.all[var824];
                            item23 = var833.item;
                            var833.item;
                            dhAll36 = cast dh.all;
                            var840 = dh.all[var824];
                            score8 = var840.score;
                            random3 = Std.random(3);
                            var16 = random3;
                            var840.score = score8 + var16;
                        }
                    }
                    t = dh.getBest();
                    if (t != null) {
                        flyTo3 = this.flyTo;
                        flyTo3.cx = t.x;
                        flyTo3.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
                if (this.remainingShots <= 0) {
                    aTarget10 = this.aTarget;
                    var861 = aTarget10.collisionMode == CollisionMode.Ladder || aTarget10.collisionMode == CollisionMode.WallGrab;
                } else {
                    var861 = false;
                }
                if (var861) {
                    flyTo4 = this.flyTo;
                    aTarget11 = this.aTarget;
                    aTargetCx = this.aTarget.cx;
                    if (aTarget11 == null) {
                        var866 = this.dir;
                    } else {
                        var869 = this.cx + this.xr;
                        var16 = (aTarget11.cx + aTarget11.xr) * 24.0;
                        var866 = (var16 < var869 * 24.0 ? -1 : 1);
                    }
                    flyTo4.cx = aTargetCx - var866 * 2;
                    flyTo4.cy = this.aTarget.cy;
                }
            }
            if (this.remainingShots <= 0 && this.aTarget != null) {
                aTarget12 = this.aTarget;
                if (aTarget12 == null) {
                    var883 = 99999.0;
                } else {
                    if (aTarget12 == null) {
                        var16 = 99999.0;
                    } else {
                        var49 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                        var895 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var51 = aTarget12.cy + aTarget12.yr - 0.020833333333333332 * aTarget12.hei;
                        var16 = var49 * var49 + (var895 - var51) * (var895 - var51);
                    }
                    var883 = Math.sqrt(var16);
                }
                var904 = var883 <= 8.0;
            } else {
                var904 = false;
            }
            if (var904 && super.distToGroundCase() <= 3.0) {
                if (this._level == null) {
                    var907 = null;
                } else {
                    var907 = this._level.map;
                }
                cx8 = this.cx;
                cy6 = this.cy;
                var928 = !(cx8 < 0 || cx8 >= var907.wid || cy6 < 0 || cy6 >= var907.hei || var907.collisions[cx8 + cy6 * var907.wid] & 1 != 0);
            } else {
                var928 = false;
            }
            if (var928) {
                pf2 = this.aTarget.get_pf();
                if (this._level == null) {
                    var932 = null;
                } else {
                    var932 = this._level.map;
                }
                cx9 = this.cx;
                if (this._level == null) {
                    var936 = null;
                } else {
                    var936 = this._level.map;
                }
                groundY2 = var936.getGroundY(this.cx, this.cy);
                var948 = pf2 == var932.platformGrid[cx9 + groundY2 * var932.wid];
            } else {
                var948 = false;
            }
            if (var948) {
                this.stopFlight(true);
            }
            if (this.aTarget == null && super.distToGroundCase() <= 2.0) {
                if (this._level == null) {
                    var953 = null;
                } else {
                    var953 = this._level.map;
                }
                cx10 = this.cx;
                cy7 = this.cy;
                var974 = !(cx10 < 0 || cx10 >= var953.wid || cy7 < 0 || cy7 >= var953.hei || var953.collisions[cx10 + cy7 * var953.wid] & 1 != 0);
            } else {
                var974 = false;
            }
            if (var974) {
                this.stopFlight(true);
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592)) {
                if (this._level != null) {
                    if (this._level == null) {
                        var983 = null;
                    } else {
                        var983 = this._level.map;
                    }
                    if (var983 != null) {
                        if (this._level == null) {
                            var986 = null;
                        } else {
                            var986 = this._level.map;
                        }
                        cx11 = this.cx;
                        var991 = this.cy + 1;
                        if (cx11 < 0 || cx11 >= var986.wid || var991 < 0 || var991 >= var986.hei || var986.collisions[cx11 + var991 * var986.wid] & 1 != 0) {
                            yr5 = this.yr;
                            if (this._level == null) {
                                var1011 = null;
                            } else {
                                var1011 = this._level.map;
                            }
                            var16 = var1011.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr5 >= var16 && this.dy == 0.0) {
                                var1043 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1023 = null;
                                    } else {
                                        var1023 = this._level.map;
                                    }
                                    var1025 = this.cx;
                                    var1026 = this.cy;
                                    var1043 = var1025 >= 0 && var1025 < var1023.wid && var1026 >= 0 && var1026 < var1023.hei && var1023.collisions[var1025 + var1026 * var1023.wid] & 512 != 0;
                                } else {
                                    var1043 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1023 = null;
                                } else {
                                    var1023 = this._level.map;
                                }
                                var1025 = this.cx;
                                var1026 = this.cy;
                                var1043 = var1025 >= 0 && var1025 < var1023.wid && var1026 >= 0 && var1026 < var1023.hei && var1023.collisions[var1025 + var1026 * var1023.wid] & 512 != 0;
                            } else {
                                var1043 = false;
                            }
                        }
                    } else {
                        var1043 = false;
                    }
                } else {
                    var1043 = false;
                }
                if (!var1043 && super.distToGroundCase() >= 4.0) {
                    this.dy *= 0.7;
                    this.flySkill.prepare(0);
                } else {
                    if (this._level != null) {
                        if (this._level == null) {
                            var1053 = null;
                        } else {
                            var1053 = this._level.map;
                        }
                        if (var1053 != null) {
                            if (this._level == null) {
                                var1056 = null;
                            } else {
                                var1056 = this._level.map;
                            }
                            cx12 = this.cx;
                            var1061 = this.cy + 1;
                            if (cx12 < 0 || cx12 >= var1056.wid || var1061 < 0 || var1061 >= var1056.hei || var1056.collisions[cx12 + var1061 * var1056.wid] & 1 != 0) {
                                yr6 = this.yr;
                                if (this._level == null) {
                                    var1081 = null;
                                } else {
                                    var1081 = this._level.map;
                                }
                                var49 = var1081.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr6 >= var49 && this.dy == 0.0) {
                                    var1113 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var1093 = null;
                                        } else {
                                            var1093 = this._level.map;
                                        }
                                        var1095 = this.cx;
                                        var1096 = this.cy;
                                        var1113 = var1095 >= 0 && var1095 < var1093.wid && var1096 >= 0 && var1096 < var1093.hei && var1093.collisions[var1095 + var1096 * var1093.wid] & 512 != 0;
                                    } else {
                                        var1113 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1093 = null;
                                    } else {
                                        var1093 = this._level.map;
                                    }
                                    var1095 = this.cx;
                                    var1096 = this.cy;
                                    var1113 = var1095 >= 0 && var1095 < var1093.wid && var1096 >= 0 && var1096 < var1093.hei && var1093.collisions[var1095 + var1096 * var1093.wid] & 512 != 0;
                                } else {
                                    var1113 = false;
                                }
                            }
                        } else {
                            var1113 = false;
                        }
                    } else {
                        var1113 = false;
                    }
                    if (var1113 && this.aTarget != null) {
                        aTarget13 = this.aTarget;
                        if (aTarget13 == null) {
                            var1116 = 99999.0;
                        } else {
                            if (aTarget13 == null) {
                                var51 = 99999.0;
                            } else {
                                var1125 = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                                var1138 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget13.cy + aTarget13.yr - 0.020833333333333332 * aTarget13.hei);
                                var51 = var1125 * var1125 + var1138 * var1138;
                            }
                            var1116 = Math.sqrt(var51);
                        }
                        var1146 = var1116 <= cast(this.flyInfos.props.max, Int);
                    } else {
                        var1146 = false;
                    }
                    if (var1146) {
                        aTarget14 = this.aTarget;
                        if (aTarget14._level != null) {
                            if (aTarget14._level == null) {
                                var1150 = null;
                            } else {
                                var1150 = aTarget14._level.map;
                            }
                            if (var1150 != null) {
                                if (aTarget14._level == null) {
                                    var1153 = null;
                                } else {
                                    var1153 = aTarget14._level.map;
                                }
                                cx13 = aTarget14.cx;
                                var1158 = aTarget14.cy + 1;
                                if (cx13 < 0 || cx13 >= var1153.wid || var1158 < 0 || var1158 >= var1153.hei || var1153.collisions[cx13 + var1158 * var1153.wid] & 1 != 0) {
                                    yr7 = aTarget14.yr;
                                    if (aTarget14._level == null) {
                                        var1178 = null;
                                    } else {
                                        var1178 = aTarget14._level.map;
                                    }
                                    var51 = var1178.getGroundYr(aTarget14.cx, aTarget14.cy, aTarget14.xr, aTarget14.yr);
                                    if (yr7 >= var51 && aTarget14.dy == 0.0) {
                                        var1212 = true;
                                    } else {
                                        if (!aTarget14.ignoreSlopes && Math.abs(aTarget14.dy) < 0.1) {
                                            if (aTarget14._level == null) {
                                                var1192 = null;
                                            } else {
                                                var1192 = aTarget14._level.map;
                                            }
                                            var1194 = aTarget14.cx;
                                            var1195 = aTarget14.cy;
                                            var1212 = var1194 >= 0 && var1194 < var1192.wid && var1195 >= 0 && var1195 < var1192.hei && var1192.collisions[var1194 + var1195 * var1192.wid] & 512 != 0;
                                        } else {
                                            var1212 = false;
                                        }
                                    }
                                } else {
                                    if (!aTarget14.ignoreSlopes && Math.abs(aTarget14.dy) < 0.1) {
                                        if (aTarget14._level == null) {
                                            var1192 = null;
                                        } else {
                                            var1192 = aTarget14._level.map;
                                        }
                                        var1194 = aTarget14.cx;
                                        var1195 = aTarget14.cy;
                                        var1212 = var1194 >= 0 && var1194 < var1192.wid && var1195 >= 0 && var1195 < var1192.hei && var1192.collisions[var1194 + var1195 * var1192.wid] & 512 != 0;
                                    } else {
                                        var1212 = false;
                                    }
                                }
                            } else {
                                var1212 = false;
                            }
                        } else {
                            var1212 = false;
                        }
                        if (!var1212) {
                            aTarget15 = this.aTarget;
                            var1218 = aTarget15.collisionMode == CollisionMode.Ladder || aTarget15.collisionMode == CollisionMode.WallGrab;
                        } else {
                            var1218 = true;
                        }
                        if (var1218 && this.aTarget.get_pf() != super.get_pf()) {
                            this.flySkill.prepare(1);
                        } else {
                            aTarget16 = this.aTarget;
                            if (aTarget16 == null) {
                                var1228 = 99999.0;
                            } else {
                                if (aTarget16 == null) {
                                    var1230 = 99999.0;
                                } else {
                                    var1240 = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                    var1253 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget16.cy + aTarget16.yr - 0.020833333333333332 * aTarget16.hei);
                                    var1230 = var1240 * var1240 + var1253 * var1253;
                                }
                                var1228 = Math.sqrt(var1230);
                            }
                            if (var1228 >= 12.0) {
                                this.flySkill.prepare(1);
                            } else {
                                if (!this.cd.fastCheck.exists(-2025848832) && !this.cd.fastCheck.exists(-2040528896)) {
                                    ui.Console.ME.flags.exists("demon");
                                    cd5 = this.cd;
                                    var1288 = Math.ffloor(cast(super.getOldSkillInfos("airShoot").props.delay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                                    get5 = cd5.fastCheck.get(-2025848832);
                                    if (get5 == null || var1288 >= get5.frames || !false) {
                                        if (var1288 <= 0.0 && get5 != null) {
                                            if (get5 != null) {
                                                cd5.cdList.remove(get5);
                                                get5.frames = 0.0;
                                                cd5.fastCheck.remove(get5.k);
                                            }
                                        } else {
                                            if (get5 != null) {
                                                get5.frames = var1288;
                                            } else {
                                                cdInst4 = new tool.Cooldown.CdInst(-2025848832, var1288);
                                                cd5.fastCheck.set(-2025848832, cdInst4);
                                                cd5.cdList.push(cdInst4);
                                            }
                                        }
                                    }
                                    this.flySkill.prepare(-1);
                                    this.remainingShots = cast(super.getOldSkillInfos("airShoot").props.count, Int);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.onFront) {
            this.onFront = false;
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public override function fixedUpdate(): Void {
        var a: Float;
        var var27: Bool;
        var var136: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var164: Int;
        var aTarget2: Entity;
        var var191: Float;
        var var193: Float;
        var var203: Float;
        var var218: Float;
        var var224: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.isFlying && !super.aiLocked() && !super.moveBlocked() && !super.hasSkillCharging()) {
            super.disableRepellingForS(0.3, true);
            if (ui.Console.ME.flags.exists("demon")) {
                this._level.fx.markerCase(this.flyTo.cx, this.flyTo.cy, 65280, 0.2);
            }
            var var48: Float = this.cx + this.xr;
            var var55: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var60: Float = this.flyTo.cx + 0.5;
            var var64: Float = this.flyTo.cy + 0.5;
            if (Math.sqrt((var48 - var60) * (var48 - var60) + (var55 - var64) * (var55 - var64)) > 1.5) {
                a = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                this.dy += Math.sin(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
            } else {
                this.dx *= 0.8;
                this.dy *= 0.8;
            }
            var cd2: tool.Cooldown = this.cd;
            var var129: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2023751680)) {
                var27 = true;
            } else {
                var136 = Math.ffloor(var129 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2023751680);
                if (get2 == null || var136 >= get2.frames || !false) {
                    if (var136 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var136;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2023751680, var136);
                            cd2.fastCheck.set(-2023751680, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var27 = false;
            }
            if (!var27) {
                if (this.aTarget == null) {
                    var164 = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                } else {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var164 = this.dir;
                    } else {
                        var164 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                }
                super.setDirDelayed(var164);
            }
        }
        if (this.isFlying && super.hasSkillCharging()) {
            this.dx *= 0.6;
            this.dy *= 0.6;
        }
        if (this.isFlying && this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var191 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var193 = 99999.0;
                } else {
                    var203 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var218 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var193 = var203 * var203 + var218 * var218;
                }
                var191 = Math.sqrt(var193);
            }
            var224 = var191 <= 22.0;
        } else {
            var224 = false;
        }
        if (var224) {
            super.addThreat(this.aTarget, 5.0);
        }
        if (this.isFlying) {
            if (this.affects[15].length > 0) {
                this.stopFlight(false);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var245: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(316669952);
        if (get3 == null || var245 >= get3.frames || !false) {
            if (var245 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var245;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(316669952, var245);
                    cd3.fastCheck.set(316669952, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Demon.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Demon.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isFlying ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.flyTo);
        var remainingShots2: Int = this.remainingShots;
        if (remainingShots2 >= 0 && remainingShots2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = remainingShots2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), remainingShots2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isFlying");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("flyTo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("remainingShots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Demon.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.remainingShots = 0;
        this.hoverSprYOffset = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isFlying = input2.get(inPos2) != 0;
        this.flyTo = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.remainingShots = var20;
    }

    public static function __anon_27816(arg0: __ClosureCtx_12844, b: Entity, e: tool.atk.AttackData): Void {
        if (e.isSuccess()) {
            (switch (arg0) { case __ClosureCtx_12844.Ctx(__param, _): __param; })._level.fx.deflagration(((switch (arg0) { case __ClosureCtx_12844.Ctx(_, __param): __param; }).cx + (switch (arg0) { case __ClosureCtx_12844.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12844.Ctx(_, __param): __param; }).cy + (switch (arg0) { case __ClosureCtx_12844.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12844.Ctx(_, __param): __param; }).hei * 0.5, 26.400000000000002, 16777088, 16739328);
        }
    }
}
