// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_12355 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Blobby);
}

enum __ClosureCtx_12369 {
    Ctx(arg0: en.mob.Blobby, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.bu.BlobbySpit);
}

class Blobby extends en.Mob {
    public static var __eclids: Array<Int> = [2953, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Blobby);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Blobby", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 36.0;
        this.pfEndMinDist = 2;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Blobby {
        var e: en.mob.Blobby = new en.mob.Blobby(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 60;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 45.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/blobby.atlas"), null, 0.55, 0.5, null, true, null, null);
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 0.5, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, 0.5, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", 0.5, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 0.5, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        var var51: (Void -> Void);
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = () -> {
        var var4: Float;
        var var19: Float;
        var var27: Float;
        var var43: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = 99999.0;
        } else {
            if (aTarget2 == null) {
                var19 = 99999.0;
            } else {
                var27 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var43 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var19 = var27 * var27 + var43 * var43;
            }
            var4 = Math.sqrt(var19);
        }
        var propsDistance: Float = cast(inf.props.distance, Float);
        if (!(var4 >= propsDistance)) {
            return this.aTarget.get_pf() != null && this.aTarget.get_pf() != this.get_pf();
        }
        return true;
    };
        atk.canUseOn = (e) -> Std.is(e, en.Hero);
        atk.dynOnChargeStart = function(): Void { __anon_27440(__ClosureCtx_12355.Ctx(inf, atk, this)); };
        atk.dynOnChargeComplete = function(): Void { __anon_27445(__ClosureCtx_12355.Ctx(inf, atk, this)); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bodySlam");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var offset: Float = -18.0;
        atk1.addSurroundingCircle(inf1.radius, offset);
        atk1.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnCharging = (inf) -> {
        var announce: Float = 1.0 - 0.32;
        this._level.fx.chargeSemiCircle((this.cx + this.xr) * 24.0 + this.dir * offset, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf1.radius * 24.0, Math.min(1.0, inf / announce), 30952);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var var49: en.mob.Blobby;
        var var30: pr.Level;
        var fx2: Fx;
        var var50: en.mob.Blobby;
        var cx2: Int;
        var cx3: Float;
        var var52: en.mob.Blobby;
        var xr2: Float;
        var var74: Float;
        var var75: en.mob.Blobby;
        var cy2: Int;
        var cy3: Float;
        var var78: en.mob.Blobby;
        var yr2: Float;
        var var80: Float;
        var get2: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var89: en.mob.Blobby;
        var var90: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var flesh12: Null<Int>;
        var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var102: Int;
        var var103: en.mob.Blobby;
        var var104: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var start: Int = -3;
        var stop: Int = 6;
        var count: Int = 4;
        for (i in 0...count) {
            var49 = this;
            var30 = var49._level;
            fx2 = var49._level.fx;
            var50 = this;
            cx2 = var50.cx;
            cx3 = var50.cx;
            var52 = this;
            xr2 = var52.xr;
            var74 = (cx3 + var52.xr) * 24.0 + (i * (stop - start) / count + Math.random() * 0.35 * (Std.random(2) * 2 - 1) + start) * 24.0;
            var75 = this;
            cy2 = var75.cy;
            cy3 = var75.cy;
            var78 = this;
            yr2 = var78.yr;
            var80 = cy3 + var78.yr;
            if (this._infos == null) {
                get2 = Data.mob.byId.get(this.type);
                this._infos = get2;
            }
            var89 = this;
            var90 = var89._infos;
            flesh12 = var89._infos.flesh1;
            if (this._infos == null) {
                get3 = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            var102 = cast(flesh12, Int);
            var103 = this;
            var104 = var103._infos;
            fx2.dirtExplosion(var74, var80 * 24.0, 5.0, var102, cast(var103._infos.flesh2, Int), true);
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnim("fxBlobbyAtkB/fxBlobbyAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 1.0, atk1.getCastSpeed(), null);
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.55 * pT.width);
        pT.dy = -Std.int(0.5 * pT.height);
        p.animXr = 0.55;
        p.animYr = 0.5;
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var106: Bool;
        var var150: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var152: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var238: LevelMap;
        var var240: Int;
        var var243: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var248: Int;
        var var254: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var345: LevelMap;
        var var347: Int;
        var var350: Int;
        var var46: Bool;
        var var355: SpotFlags;
        var var359: Int;
        var var364: Bool;
        var var367: Int;
        var var368: Int;
        var var370: Int;
        var var372: Int;
        var var373: Bool;
        var var374: Int;
        var var375: Int;
        var var376: Int;
        var var377: Int;
        var var379: Int;
        var var383: Int;
        var var50: Int;
        var var51: Int;
        var var384: Bool;
        var var53: Int;
        var var387: LevelMap;
        var wid2: Int;
        var var406: Bool;
        var wid3: Int;
        var var420: LevelMap;
        var var59: Bool;
        var var474: LevelMap;
        var var476: Int;
        var wid4: Int;
        var var479: Int;
        var var61: Bool;
        var var484: SpotFlags;
        var var488: Int;
        var var494: Int;
        var var500: Int;
        var var503: LevelMap;
        var wid5: Int;
        var var525: Bool;
        var wid6: Int;
        var var539: LevelMap;
        var var594: Bool;
        var var596: LevelMap;
        var var598: Int;
        var wid7: Int;
        var var601: Int;
        var var604: Bool;
        var var607: SpotFlags;
        var var611: Int;
        var var617: Int;
        var var621: Int;
        var var622: Int;
        var var623: Int;
        var var624: Int;
        var var62: ((Int, Int) -> Bool);
        var var630: Int;
        var var631: Int;
        var var633: Int;
        var var635: Int;
        var var636: Bool;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var640: Int;
        var var644: Int;
        var var648: Int;
        var var649: Int;
        var var650: Int;
        var var651: Bool;
        var var654: Int;
        var var658: Int;
        var var664: Int;
        var var668: Int;
        var var679: Int;
        var var685: Float;
        var var704: Bool;
        var var709: Float;
        var get2: tool.Cooldown.CdInst;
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
            var106 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var115: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var129: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var138: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var149: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var150 = var115;
                var30 = var129;
                var31 = var138;
                var32 = var149;
                if (var6._level == null) {
                    var152 = null;
                } else {
                    var152 = var6._level.map;
                }
                if (var115 >= 0 && var115 < var152.wid && var129 >= 0 && var129 < var152.hei) {
                    if (var115 < 0 || var115 >= var152.wid || var129 < 0 || var129 >= var152.hei || var152.collisions[var115 + var129 * var152.wid] & 1 != 0 && var152.collisions[var115 + var129 * var152.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var115 >= 0 && var115 < var17.wid && var129 >= 0 && var129 < var17.hei) {
                                if (var17.collisions[var115 + var129 * var17.wid] & 8 != 0) {
                                    if (var115 < 0 || var115 >= var17.wid || var129 + 1 < 0 || var129 + 1 >= var17.hei || var17.collisions[var115 + (var129 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var115 >= 0 && var115 < var17.wid && var129 - 1 >= 0 && var129 - 1 < var17.hei && var17.collisions[var115 + (var129 - 1) * var17.wid] & 512 != 0;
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
                        if (var115 >= 0 && var115 < var17.wid && var129 >= 0 && var129 < var17.hei) {
                            if (var17.collisions[var115 + var129 * var17.wid] & 8 != 0) {
                                if (var115 < 0 || var115 >= var17.wid || var129 + 1 < 0 || var129 + 1 >= var17.hei || var17.collisions[var115 + (var129 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var115 >= 0 && var115 < var17.wid && var129 - 1 >= 0 && var129 - 1 < var17.hei && var17.collisions[var115 + (var129 - 1) * var17.wid] & 512 != 0;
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
                        var238 = null;
                    } else {
                        var238 = var6._level.map;
                    }
                    var240 = cast(null, Int);
                    var243 = var115 + var129 * var238.wid;
                    if (var243 >= var238.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var238.fastSpots[var243];
                        if (var42 != null) {
                            if (var240 > 31) {
                                var248 = var42.high;
                            } else {
                                var248 = var42.low;
                            }
                            var41 = var248 & 1 << var240 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var254 = null;
                    } else {
                        var254 = var6._level.map;
                    }
                    if (var138 >= 0 && var138 < var254.wid && var149 >= 0 && var149 < var254.hei) {
                        if (var138 < 0 || var138 >= var254.wid || var149 < 0 || var149 >= var254.hei || var254.collisions[var138 + var149 * var254.wid] & 1 != 0 && var254.collisions[var138 + var149 * var254.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var138 >= 0 && var138 < var36.wid && var149 >= 0 && var149 < var36.hei) {
                                    if (var36.collisions[var138 + var149 * var36.wid] & 8 != 0) {
                                        if (var138 < 0 || var138 >= var36.wid || var149 + 1 < 0 || var149 + 1 >= var36.hei || var36.collisions[var138 + (var149 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var138 >= 0 && var138 < var36.wid && var149 - 1 >= 0 && var149 - 1 < var36.hei && var36.collisions[var138 + (var149 - 1) * var36.wid] & 512 != 0;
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
                            if (var138 >= 0 && var138 < var36.wid && var149 >= 0 && var149 < var36.hei) {
                                if (var36.collisions[var138 + var149 * var36.wid] & 8 != 0) {
                                    if (var138 < 0 || var138 >= var36.wid || var149 + 1 < 0 || var149 + 1 >= var36.hei || var36.collisions[var138 + (var149 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var138 >= 0 && var138 < var36.wid && var149 - 1 >= 0 && var149 - 1 < var36.hei && var36.collisions[var138 + (var149 - 1) * var36.wid] & 512 != 0;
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
                            var345 = null;
                        } else {
                            var345 = var6._level.map;
                        }
                        var347 = cast(null, Int);
                        var350 = var138 + var149 * var345.wid;
                        if (var350 >= var345.fastSpots.length) {
                            var46 = false;
                        } else {
                            var355 = var345.fastSpots[var350];
                            if (var355 != null) {
                                if (var347 > 31) {
                                    var359 = var355.high;
                                } else {
                                    var359 = var355.low;
                                }
                                var46 = var359 & 1 << var347 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var364 = !var46;
                } else {
                    var364 = true;
                }
                if (var364) {
                    var106 = false;
                } else {
                    var367 = var149 - var129;
                    var368 = var138 - var115;
                    var370 = (var367 < 0 ? -var367 : var367);
                    var372 = (var368 < 0 ? -var368 : var368);
                    var373 = var370 > var372;
                    if (var370 > var372) {
                        var150 = var129;
                        var30 = var115;
                        var31 = var149;
                        var32 = var138;
                    }
                    if (var31 < var150) {
                        var374 = var150;
                        var150 = var31;
                        var31 = var374;
                        var375 = var30;
                        var30 = var32;
                        var32 = var375;
                    }
                    var376 = var31 - var150;
                    var377 = var32 - var30;
                    var379 = Math.floor((var32 - var30 < 0 ? -var377 : var377));
                    var383 = Math.floor(var376 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var384 = true;
                    if (var373) {
                        var53 = var31 + 1;
                        for (var385 in var150...var53) {
                            if (var6._level == null) {
                                var387 = null;
                            } else {
                                var387 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var387.wid && var385 >= 0 && var385 < var387.hei) {
                                if (var50 >= 0 && var50 < var387.wid && var385 >= 0 && var385 < var387.hei) {
                                    wid2 = var387.wid;
                                    var406 = var387.collisions[var50 + var385 * var387.wid] & 1 != 0;
                                } else {
                                    var406 = true;
                                }
                                if (var406) {
                                    wid3 = var387.wid;
                                    if (var387.collisions[var50 + var385 * var387.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var420 = null;
                                            } else {
                                                var420 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var420.wid && var385 >= 0 && var385 < var420.hei) {
                                                if (var420.collisions[var50 + var385 * var420.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var420.wid || var385 + 1 < 0 || var385 + 1 >= var420.hei || var420.collisions[var50 + (var385 + 1) * var420.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var420.wid && var385 - 1 >= 0 && var385 - 1 < var420.hei && var420.collisions[var50 + (var385 - 1) * var420.wid] & 512 != 0;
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
                                        var420 = null;
                                    } else {
                                        var420 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var420.wid && var385 >= 0 && var385 < var420.hei) {
                                        if (var420.collisions[var50 + var385 * var420.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var420.wid || var385 + 1 < 0 || var385 + 1 >= var420.hei || var420.collisions[var50 + (var385 + 1) * var420.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var420.wid && var385 - 1 >= 0 && var385 - 1 < var420.hei && var420.collisions[var50 + (var385 - 1) * var420.wid] & 512 != 0;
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
                                    var474 = null;
                                } else {
                                    var474 = var6._level.map;
                                }
                                var476 = cast(null, Int);
                                wid4 = var474.wid;
                                var479 = var50 + var385 * var474.wid;
                                if (var479 >= var474.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var484 = var474.fastSpots[var479];
                                    if (var484 != null) {
                                        if (var476 > 31) {
                                            var488 = var484.high;
                                        } else {
                                            var488 = var484.low;
                                        }
                                        var61 = var488 & 1 << var476 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var384 = false;
                                break;
                            }
                            var494 = var383 - var379;
                            var383 = var494;
                            if (var494 < 0) {
                                var50 += var51;
                                var383 += var376;
                            }
                        }
                    } else {
                        var500 = var31 + 1;
                        for (var501 in var150...var500) {
                            if (var6._level == null) {
                                var503 = null;
                            } else {
                                var503 = var6._level.map;
                            }
                            if (var501 >= 0 && var501 < var503.wid && var50 >= 0 && var50 < var503.hei) {
                                if (var501 >= 0 && var501 < var503.wid && var50 >= 0 && var50 < var503.hei) {
                                    wid5 = var503.wid;
                                    var525 = var503.collisions[var501 + var50 * var503.wid] & 1 != 0;
                                } else {
                                    var525 = true;
                                }
                                if (var525) {
                                    wid6 = var503.wid;
                                    if (var503.collisions[var501 + var50 * var503.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var539 = null;
                                            } else {
                                                var539 = var6._level.map;
                                            }
                                            if (var501 >= 0 && var501 < var539.wid && var50 >= 0 && var50 < var539.hei) {
                                                if (var539.collisions[var501 + var50 * var539.wid] & 8 != 0) {
                                                    if (var501 < 0 || var501 >= var539.wid || var50 + 1 < 0 || var50 + 1 >= var539.hei || var539.collisions[var501 + (var50 + 1) * var539.wid] & 1 != 0) {
                                                        var594 = var501 >= 0 && var501 < var539.wid && var50 - 1 >= 0 && var50 - 1 < var539.hei && var539.collisions[var501 + (var50 - 1) * var539.wid] & 512 != 0;
                                                    } else {
                                                        var594 = true;
                                                    }
                                                } else {
                                                    var594 = false;
                                                }
                                            } else {
                                                var594 = false;
                                            }
                                        } else {
                                            var594 = false;
                                        }
                                    } else {
                                        var594 = true;
                                    }
                                } else {
                                    var594 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var539 = null;
                                    } else {
                                        var539 = var6._level.map;
                                    }
                                    if (var501 >= 0 && var501 < var539.wid && var50 >= 0 && var50 < var539.hei) {
                                        if (var539.collisions[var501 + var50 * var539.wid] & 8 != 0) {
                                            if (var501 < 0 || var501 >= var539.wid || var50 + 1 < 0 || var50 + 1 >= var539.hei || var539.collisions[var501 + (var50 + 1) * var539.wid] & 1 != 0) {
                                                var594 = var501 >= 0 && var501 < var539.wid && var50 - 1 >= 0 && var50 - 1 < var539.hei && var539.collisions[var501 + (var50 - 1) * var539.wid] & 512 != 0;
                                            } else {
                                                var594 = true;
                                            }
                                        } else {
                                            var594 = false;
                                        }
                                    } else {
                                        var594 = false;
                                    }
                                } else {
                                    var594 = false;
                                }
                            }
                            if (!var594) {
                                if (var6._level == null) {
                                    var596 = null;
                                } else {
                                    var596 = var6._level.map;
                                }
                                var598 = cast(null, Int);
                                wid7 = var596.wid;
                                var601 = var501 + var50 * var596.wid;
                                if (var601 >= var596.fastSpots.length) {
                                    var604 = false;
                                } else {
                                    var607 = var596.fastSpots[var601];
                                    if (var607 != null) {
                                        if (var598 > 31) {
                                            var611 = var607.high;
                                        } else {
                                            var611 = var607.low;
                                        }
                                        var604 = var611 & 1 << var598 != 0;
                                    } else {
                                        var604 = false;
                                    }
                                }
                            } else {
                                var604 = true;
                            }
                            if (!var604) {
                                var384 = false;
                                break;
                            }
                            var617 = var383 - var379;
                            var383 = var617;
                            if (var617 < 0) {
                                var50 += var51;
                                var383 += var376;
                            }
                        }
                    }
                    var106 = var384;
                }
            } else {
                var621 = var115;
                var622 = var129;
                var623 = var138;
                var624 = var149;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var115, var129) && var62(var138, var149)) {
                    var630 = var149 - var129;
                    var631 = var138 - var115;
                    var633 = (var630 < 0 ? -var630 : var630);
                    var635 = (var631 < 0 ? -var631 : var631);
                    var636 = var633 > var635;
                    if (var633 > var635) {
                        var621 = var129;
                        var622 = var115;
                        var623 = var149;
                        var624 = var138;
                    }
                    if (var623 < var621) {
                        var637 = var621;
                        var621 = var623;
                        var623 = var637;
                        var638 = var622;
                        var622 = var624;
                        var624 = var638;
                    }
                    var639 = var623 - var621;
                    var640 = var624 - var622;
                    var644 = Math.floor((var624 - var622 < 0 ? -var640 : var640));
                    var648 = Math.floor(var639 / 2.0);
                    var649 = var622;
                    var650 = (var622 < var624 ? 1 : -1);
                    var651 = true;
                    if (var636) {
                        var654 = var623 + 1;
                        for (var655 in var621...var654) {
                            if (!var62(var649, var655)) {
                                var651 = false;
                                break;
                            }
                            var658 = var648 - var644;
                            var648 = var658;
                            if (var658 < 0) {
                                var649 += var650;
                                var648 += var639;
                            }
                        }
                    } else {
                        var664 = var623 + 1;
                        for (var665 in var621...var664) {
                            if (!var62(var665, var649)) {
                                var651 = false;
                                break;
                            }
                            var668 = var648 - var644;
                            var648 = var668;
                            if (var668 < 0) {
                                var649 += var650;
                                var648 += var639;
                            }
                        }
                    }
                    var106 = var651;
                } else {
                    var106 = false;
                }
            }
        }
        if (!var106) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (a.isSuccess()) {
            var propsBump: Float = cast(inf1.props.bump, Float);
            if (inf == null) {
                var679 = this.dir;
            } else {
                var685 = this.cx + this.xr;
                var679 = ((inf.cx + inf.xr) * 24.0 < var685 * 24.0 ? -1 : 1);
            }
            inf.bump(propsBump * var679, 0.1, null);
            var cd2: tool.Cooldown = this.cd;
            var var701: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1950351360)) {
                var704 = true;
            } else {
                var709 = Math.ffloor(var701 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1950351360);
                if (get2 == null || !(var709 < get2.frames) || !false) {
                    if (var709 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var709;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1950351360, var709);
                            cd2.fastCheck.set(1950351360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var704 = false;
            }
            if (!var704) {
                atk1.playHitSfx(null, null, false, 0.0, null);
            }
        }
        return;
    };
        atk1.dynOnAnnounce = function(): Void { this._level.fx.attackAnnounceFree(this.get_headX() + this.dir * offset, this.get_headY(), null); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spit");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, inf2.props.triggerDistance, null, null);
        atk2.canUse = function(): Bool {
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
        atk2.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnAnnounce = function() {
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        var var30: (Void -> ((Entity, tool.atk.AttackData) -> Void)) = () -> {
        var ang: Float;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        var dir2: Int = this.dir;
        if (dir2 == 1) {
            ang = -cast(inf2.props.ang, Float);
        } else {
            ang = 3.14 + cast(inf2.props.ang, Float);
        }
        var b: en.bu.BlobbySpit = new en.bu.BlobbySpit(this, a, ang, cast(inf2.props.speed, Float), inf2.sfxHit);
        b.init();
        b.setPosPixel(this.get_shootX(), this.get_shootY());
        var var46: Null<Float> = 2.0;
        if (var46 == null) {
            var46 = 1.0;
        }
        b.removeAllLights(true);
        var var50: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(16758801, 1.2 * cast(var46, Float), 5.0 * var50, 0.35);
        b.enableDefaultGravity(null);
        b.maxDist = cast(inf2.props.distance, Float) * 24.0;
        if (this._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        b.trailColor1 = cast(this._infos.flesh1, Int);
        if (this._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        b.trailColor2 = cast(this._infos.flesh2, Int);
        b.tail = en.BulletTail.Line(16758801, 0.4, null);
        b.isHeavy = true;
        var var29: ((Entity, tool.atk.AttackData) -> Void) = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_27460(__ClosureCtx_12369.Ctx(this, inf2, b), __lam0, __lam1);
        b.onBulletHit = var29;
        return var29;
    };
        var51 = var30;
        atk2.dynOnChargeComplete = var51;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        var var62: Bool;
        var var20: Bool;
        var var70: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var88: Bool;
        var minX: Float;
        var maxX: Float;
        var y: Float;
        var caseX: Int;
        var var29: LevelMap;
        var cy2: Int;
        var var31: Int;
        var var135: Bool;
        var var33: LevelMap;
        var var193: Bool;
        var map2: LevelMap;
        var var200: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var208: Int;
        var var213: Bool;
        var fx2: Fx;
        var flesh12: Null<Int>;
        var var237: LevelMap;
        var var240: LevelMap;
        var cx2: Int;
        var var245: Int;
        var yr2: Float;
        var var265: LevelMap;
        var groundYr: Float;
        var var296: Bool;
        var var277: LevelMap;
        var var279: Int;
        var var280: Int;
        var var328: Float;
        var spr2: HSprite;
        var spr3: HSprite;
        var sprScaleX: Float;
        super.postUpdate();
        if (!super.isWalking()) {
            var anim: AnimManager = this.spr.get_anim();
            var62 = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "idle";
        } else {
            var62 = true;
        }
        if (var62) {
            var cd2: tool.Cooldown = this.cd;
            var var64: Float = (0.1 + Math.random() * 0.19999999999999998) * this.cd.baseFps;
            if (cd2.fastCheck.exists(1952448512)) {
                var20 = true;
            } else {
                var70 = Math.ffloor(var64 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1952448512);
                if (get2 == null || !(var70 < get2.frames) || !false) {
                    if (var70 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var70;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1952448512, var70);
                            cd2.fastCheck.set(1952448512, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var20 = false;
            }
            var88 = !var20;
        } else {
            var88 = false;
        }
        if (var88) {
            var rearX: Float = (this.cx + this.xr) * 24.0 + this.dir * (this.radius + 24.0 * (0.3 + Math.random() * 0.2));
            var frontX: Float = (this.cx + this.xr) * 24.0 - this.dir * (this.radius * 1.5 + 24.0 * (0.3 + Math.random() * 1.5));
            if (rearX < frontX) {
                minX = rearX;
            } else {
                minX = frontX;
            }
            if (frontX < rearX) {
                maxX = rearX;
            } else {
                maxX = frontX;
            }
            var x: Float = minX;
            while (maxX >= x) {
                y = (this.cy + this.yr) * 24.0;
                caseX = Std.int(x / 24.0);
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                cy2 = this.cy;
                if (caseX >= 0 && caseX < var29.wid && cy2 >= 0 && cy2 < var29.hei) {
                    var31 = caseX + cy2 * var29.wid;
                    var31 = var29.collisions[var31];
                    var31 = var31 & 1;
                    var135 = var31 != 0;
                } else {
                    var135 = true;
                }
                if (!var135) {
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
                    var31 = this.cy;
                    var31 = this.cy + 1;
                    if (caseX >= 0 && caseX < var33.wid && var31 >= 0 && var31 < var33.hei) {
                        if (caseX >= 0 && caseX < var33.wid && var31 >= 0 && var31 < var33.hei) {
                            if (var33.collisions[caseX + var31 * var33.wid] & 8 != 0) {
                                if (caseX < 0 || caseX >= var33.wid || var31 + 1 < 0 || var31 + 1 >= var33.hei || var33.collisions[caseX + (var31 + 1) * var33.wid] & 1 != 0) {
                                    var193 = caseX >= 0 && caseX < var33.wid && var31 - 1 >= 0 && var31 - 1 < var33.hei && var33.collisions[caseX + (var31 - 1) * var33.wid] & 512 != 0;
                                } else {
                                    var193 = true;
                                }
                            } else {
                                var193 = false;
                            }
                        } else {
                            var193 = false;
                        }
                    } else {
                        var193 = false;
                    }
                } else {
                    var193 = false;
                }
                if (var193) {
                    map2 = this._level.map;
                    var200 = this.cx + this.cy * map2.wid;
                    if (var200 >= map2.fastSpots.length) {
                        var40 = false;
                    } else {
                        var41 = map2.fastSpots[var200];
                        if (var41 != null) {
                            if (31 < 5) {
                                var208 = var41.high;
                            } else {
                                var208 = var41.low;
                            }
                            var40 = var208 & 1 << 5 != 0;
                        } else {
                            var40 = false;
                        }
                    }
                    var213 = !var40;
                } else {
                    var213 = false;
                }
                if (var213) {
                    fx2 = this._level.fx;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    flesh12 = this._infos.flesh1;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    fx2.aoeOil(x, y, flesh12, this._infos.flesh2);
                }
                x += (0.75 + Math.random() * 0.25) * 24.0;
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var237 = null;
            } else {
                var237 = this._level.map;
            }
            if (var237 != null) {
                if (this._level == null) {
                    var240 = null;
                } else {
                    var240 = this._level.map;
                }
                cx2 = this.cx;
                var245 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var240.wid || var245 < 0 || var245 >= var240.hei || var240.collisions[cx2 + var245 * var240.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var265 = null;
                    } else {
                        var265 = this._level.map;
                    }
                    groundYr = var265.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var296 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var277 = null;
                            } else {
                                var277 = this._level.map;
                            }
                            var279 = this.cx;
                            var280 = this.cy;
                            var296 = var279 >= 0 && var279 < var277.wid && var280 >= 0 && var280 < var277.hei && var277.collisions[var279 + var280 * var277.wid] & 512 != 0;
                        } else {
                            var296 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var277 = null;
                        } else {
                            var277 = this._level.map;
                        }
                        var279 = this.cx;
                        var280 = this.cy;
                        var296 = var279 >= 0 && var279 < var277.wid && var280 >= 0 && var280 < var277.hei && var277.collisions[var279 + var280 * var277.wid] & 512 != 0;
                    } else {
                        var296 = false;
                    }
                }
            } else {
                var296 = false;
            }
        } else {
            var296 = false;
        }
        if (var296 && super.isWalking() && this.spr != null && this.spr.get_anim() != null) {
            var var306: AnimInstance = this.spr.get_anim().stack[0];
            if (var306 != null) {
                var328 = 1.0 - Math.cos((this.spr.frame + this.spr.get_anim().stack[0].curFrameCpt) / 4.0 * Math.PI);
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.scaleX = this.dir * (1.0 + var328 * 0.1);
                spr3 = this.spr;
                sprScaleX = this.spr.scaleX;
                spr3.posChanged = true;
                spr3.scaleY = 1.0 / (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Blobby.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Blobby.__clid;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_12771(var0: (Void -> Float)): Void {
        var0();
    }

    public static function __anon_27440(inf: __ClosureCtx_12355): Void {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        var var21: (Void -> Void);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).setAffectS(5, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).charge + (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).lockAiAfter);
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).tw;
        var var11: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY = cast(atk, Float);
        var14 = var13;
        var _tween: Tween = tw2.create_(var12, var14, null, 0.0, TType.TElasticStart, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).charge * 1000.0);
        var var37: (Void -> Float) = function(): Float {
        var var1: en.mob.Blobby = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
        var var5: Float = 2.0 - (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        var1.sprScaleX = var5;
        return var5;
    };
        var21 = var37;
        _tween.update(var21);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var fx2: Fx = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.fx;
        var var22: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).xr;
        var var29: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).yr;
        var radius2: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).radius;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get2;
        }
        var flesh12: Null<Int> = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh1;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get3;
        }
        fx2.dirtExplosion(var22 * 24.0, var29 * 24.0, radius2, cast(flesh12, Int), cast((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh2, Int), true);
    }, cast((switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).props.delay, Float));
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).spr.get_anim().play("stunIdle", null, null).stopOnLastFrame().reverse();
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }

    public static function __anon_27445(inf: __ClosureCtx_12355): Void {
        var dhAll: Array<Dynamic>;
        var out2: Bool;
        var dhAll2: Array<Dynamic>;
        var var101: tool.DecisionHelper.DecisionElement;
        var item3: Dynamic;
        var item2: h2d.col.IPoint;
        var var105: en.mob.Blobby;
        var var22: LevelMap;
        var wid2: Int;
        var var110: Int;
        var var28: Bool;
        var fastSpots2: Array<Dynamic>;
        var var29: SpotFlags;
        var var118: Int;
        var var123: en.mob.Blobby;
        var var27: LevelMap;
        var x2: Int;
        var y2: Int;
        var var129: Int;
        var wid3: Int;
        var var31: Bool;
        var var142: Bool;
        var var143: en.mob.Blobby;
        var var145: LevelMap;
        var x3: Int;
        var y3: Int;
        var wid5: Int;
        var var36: Bool;
        var var166: Bool;
        var var167: en.mob.Blobby;
        var var169: LevelMap;
        var x4: Int;
        var y4: Int;
        var var175: Int;
        var wid6: Int;
        var var37: Bool;
        var var192: Bool;
        var dhAll3: Array<Dynamic>;
        var dhAll4: Array<Dynamic>;
        var dhAll5: Array<Dynamic>;
        var var207: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var item5: h2d.col.IPoint;
        var var212: en.mob.Blobby;
        var var214: LevelMap;
        var y5: Int;
        var var221: Int;
        var wid7: Int;
        var var39: Platform;
        var var242: Bool;
        var dhAll6: Array<Dynamic>;
        var dhAll7: Array<Dynamic>;
        var dhAll8: Array<Dynamic>;
        var var258: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dhAll9: Array<Dynamic>;
        var var40: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: h2d.col.IPoint;
        var var268: en.mob.Blobby;
        var var269: Entity;
        var var270: Int;
        var var271: Int;
        var var272: en.mob.Blobby;
        var aTarget2: Entity;
        var var273: Int;
        var var274: en.mob.Blobby;
        var aTarget3: Entity;
        var var276: Int;
        var var278: LevelMap;
        var var281: Bool;
        var var283: LevelMap;
        var wid8: Int;
        var var305: Bool;
        var wid9: Int;
        var var319: LevelMap;
        var var325: Array<Int>;
        var var326: Int;
        var var328: Int;
        var var330: Int;
        var var372: Bool;
        var var374: LevelMap;
        var var376: Int;
        var wid10: Int;
        var var379: Int;
        var fastSpots3: Array<Dynamic>;
        var var385: SpotFlags;
        var var389: Int;
        var var394: Bool;
        var var398: LevelMap;
        var var401: Bool;
        var var403: LevelMap;
        var wid11: Int;
        var var425: Bool;
        var wid12: Int;
        var var439: LevelMap;
        var var445: Array<Int>;
        var var446: Int;
        var var448: Int;
        var var450: Int;
        var var494: Bool;
        var var496: LevelMap;
        var var498: Int;
        var wid13: Int;
        var var501: Int;
        var fastSpots4: Array<Dynamic>;
        var var507: SpotFlags;
        var var511: Int;
        var var516: Bool;
        var var520: Bool;
        var var523: Bool;
        var var524: Int;
        var var525: Int;
        var var527: Int;
        var var529: Int;
        var var530: Bool;
        var var531: Int;
        var var532: Int;
        var var533: Int;
        var var534: Int;
        var var535: Int;
        var var536: Int;
        var var537: Int;
        var var540: Int;
        var var49: Int;
        var var50: Int;
        var var541: Bool;
        var var53: Int;
        var var544: LevelMap;
        var var52: Bool;
        var var547: LevelMap;
        var wid4: Int;
        var var566: Bool;
        var wid14: Int;
        var var580: LevelMap;
        var var586: Array<Int>;
        var var587: Int;
        var var589: Int;
        var var591: Int;
        var var60: Bool;
        var var634: LevelMap;
        var var636: Int;
        var wid15: Int;
        var var639: Int;
        var fastSpots5: Array<Dynamic>;
        var var645: SpotFlags;
        var var649: Int;
        var var654: Bool;
        var var658: Int;
        var var664: Int;
        var var667: LevelMap;
        var var670: Bool;
        var var672: LevelMap;
        var wid16: Int;
        var var694: Bool;
        var wid17: Int;
        var var708: LevelMap;
        var var714: Array<Int>;
        var var715: Int;
        var var717: Int;
        var var719: Int;
        var var763: Bool;
        var var765: LevelMap;
        var var767: Int;
        var wid18: Int;
        var var770: Int;
        var fastSpots6: Array<Dynamic>;
        var var776: SpotFlags;
        var var780: Int;
        var var785: Bool;
        var var789: Int;
        var dhAll10: Array<Dynamic>;
        var var802: en.mob.Blobby;
        var aTarget4: Entity;
        var var806: en.mob.Blobby;
        var aTarget5: Entity;
        var aTargetDx: Float;
        var dhAll11: Array<Dynamic>;
        var var811: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var x5: Int;
        var var817: en.mob.Blobby;
        var aTarget6: Entity;
        var var821: Float;
        var var827: Bool;
        var dhAll12: Array<Dynamic>;
        var var830: tool.DecisionHelper.DecisionElement;
        var dhAll13: Array<Dynamic>;
        var dhAll14: Array<Dynamic>;
        var var845: tool.DecisionHelper.DecisionElement;
        var item9: Dynamic;
        var item10: h2d.col.IPoint;
        var var850: en.mob.Blobby;
        var aTarget7: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var855: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var859: Float;
        var hei2: Float;
        var var863: Float;
        var x6: Int;
        var var867: Float;
        var y6: Int;
        var var870: Float;
        var dhAll15: Array<Dynamic>;
        var var873: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var var881: Float;
        var var882: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var dhAll16: Array<Dynamic>;
        var dhAll17: Array<Dynamic>;
        var var898: tool.DecisionHelper.DecisionElement;
        var item11: Dynamic;
        var item12: h2d.col.IPoint;
        var var903: en.mob.Blobby;
        var cx4: Int;
        var cx5: Float;
        var var906: en.mob.Blobby;
        var xr3: Float;
        var var908: Float;
        var var909: en.mob.Blobby;
        var cy4: Int;
        var cy5: Float;
        var var912: en.mob.Blobby;
        var yr3: Float;
        var var914: Float;
        var var916: en.mob.Blobby;
        var hei3: Float;
        var var919: Float;
        var x7: Int;
        var var923: Float;
        var y7: Int;
        var var927: Float;
        var dhAll18: Array<Dynamic>;
        var var930: tool.DecisionHelper.DecisionElement;
        var dhAll19: Array<Dynamic>;
        var dhAll20: Array<Dynamic>;
        var var952: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var var956: en.mob.Blobby;
        var aTarget8: Entity;
        var aTargetCy: Int;
        var dhAll21: Array<Dynamic>;
        var var961: tool.DecisionHelper.DecisionElement;
        var item13: Dynamic;
        var item14: h2d.col.IPoint;
        var y8: Int;
        var var983: Int;
        var var82: (Void -> Float);
        var var84: ((Float) -> Void);
        var var87: (Void -> Void);
        var propsRange: Float = cast((switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).props.range, Int);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).aTarget.cx, (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).aTarget.cy, Std.int(propsRange)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var97 in 0...dhElementsCount) {
            dhAll = dh.all;
            out2 = dh.all[var97].out;
            if (!out2) {
                dhAll2 = dh.all;
                var101 = dh.all[var97];
                item3 = var101.item;
                item2 = var101.item;
                var105 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                if (var105._level == null) {
                    var22 = null;
                } else {
                    var22 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map;
                }
                wid2 = var22.wid;
                var110 = item2.x + item2.y * var22.wid;
                if (var110 >= var22.fastSpots.length) {
                    var28 = false;
                } else {
                    fastSpots2 = var22.fastSpots;
                    var29 = var22.fastSpots[var110];
                    if (var29 != null) {
                        if (31 < 17) {
                            var118 = var29.high;
                        } else {
                            var118 = var29.low;
                        }
                        var28 = var118 & 1 << 17 != 0;
                    } else {
                        var28 = false;
                    }
                }
                if (!var28) {
                    var123 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    if (var123._level == null) {
                        var27 = null;
                    } else {
                        var27 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map;
                    }
                    x2 = item2.x;
                    y2 = item2.y;
                    var129 = item2.y - 1;
                    if (x2 >= 0 && x2 < var27.wid && var129 >= 0 && var129 < var27.hei) {
                        wid3 = var27.wid;
                        var31 = var27.collisions[x2 + var129 * var27.wid] & 1 != 0;
                    } else {
                        var31 = true;
                    }
                    var142 = !var31;
                } else {
                    var142 = false;
                }
                if (var142) {
                    var143 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    if (var143._level == null) {
                        var145 = null;
                    } else {
                        var145 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map;
                    }
                    x3 = item2.x;
                    y3 = item2.y;
                    if (x3 >= 0 && x3 < var145.wid && y3 >= 0 && y3 < var145.hei) {
                        wid5 = var145.wid;
                        var36 = var145.collisions[x3 + y3 * var145.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                    var166 = !var36;
                } else {
                    var166 = false;
                }
                if (var166) {
                    var167 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    if (var167._level == null) {
                        var169 = null;
                    } else {
                        var169 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map;
                    }
                    x4 = item2.x;
                    y4 = item2.y;
                    var175 = item2.y + 1;
                    if (x4 >= 0 && x4 < var169.wid && var175 >= 0 && var175 < var169.hei) {
                        wid6 = var169.wid;
                        var37 = var169.collisions[x4 + var175 * var169.wid] & 1 != 0;
                    } else {
                        var37 = true;
                    }
                } else {
                    var37 = false;
                }
                var192 = !var37;
            } else {
                var192 = false;
            }
            if (var192) {
                dhAll3 = dh.all;
                dh.all[var97].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var199 in 0...dhElementsCount2) {
            dhAll4 = dh.all;
            if (!dh.all[var199].out) {
                dhAll5 = dh.all;
                var207 = dh.all[var199];
                item4 = var207.item;
                item5 = var207.item;
                var212 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                if (var212._level == null) {
                    var214 = null;
                } else {
                    var214 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map;
                }
                y5 = item5.y;
                var221 = item5.y + 1;
                wid7 = var214.wid;
                var39 = var214.platformGrid[item5.x + var221 * var214.wid];
                var242 = var39 == null || var39.wid < 3 || item5.x - var39.left < 2 || var39.left + var39.wid - 1 - item5.x < 2;
            } else {
                var242 = false;
            }
            if (var242) {
                dhAll6 = dh.all;
                dh.all[var199].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var250 in 0...dhElementsCount3) {
            dhAll7 = dh.all;
            if (!dh.all[var250].out) {
                dhAll8 = dh.all;
                var258 = dh.all[var250];
                score2 = var258.score;
                dhAll9 = dh.all;
                var40 = dh.all[var250];
                item6 = var40.item;
                item7 = var40.item;
                var268 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var269 = var268;
                var270 = item7.x;
                var271 = item7.y;
                var272 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                aTarget2 = var272.aTarget;
                var273 = var272.aTarget.cx;
                var274 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                aTarget3 = var274.aTarget;
                var276 = var274.aTarget.cy;
                if (var269._level == null) {
                    var278 = null;
                } else {
                    var278 = var269._level.map;
                }
                if (var278 == null) {
                    var281 = true;
                } else {
                    if (var269._level == null) {
                        var283 = null;
                    } else {
                        var283 = var269._level.map;
                    }
                    if (var270 >= 0 && var270 < var283.wid && var271 >= 0 && var271 < var283.hei) {
                        if (var270 >= 0 && var270 < var283.wid && var271 >= 0 && var271 < var283.hei) {
                            wid8 = var283.wid;
                            var305 = var283.collisions[var270 + var271 * var283.wid] & 1 != 0;
                        } else {
                            var305 = true;
                        }
                        if (var305) {
                            wid9 = var283.wid;
                            if (var283.collisions[var270 + var271 * var283.wid] & 4 == 0) {
                                if (false) {
                                    if (var269._level == null) {
                                        var319 = null;
                                    } else {
                                        var319 = var269._level.map;
                                    }
                                    if (var270 >= 0 && var270 < var319.wid && var271 >= 0 && var271 < var319.hei) {
                                        var325 = var319.collisions;
                                        var326 = var319.wid;
                                        var328 = var270 + var271 * var326;
                                        var330 = var325[var328];
                                        if (var330 & 8 != 0) {
                                            if (var270 < 0 || var270 >= var319.wid || var271 + 1 < 0 || var271 + 1 >= var319.hei || var319.collisions[var270 + (var271 + 1) * var319.wid] & 1 != 0) {
                                                var372 = var270 >= 0 && var270 < var319.wid && var271 - 1 >= 0 && var271 - 1 < var319.hei && var319.collisions[var270 + (var271 - 1) * var319.wid] & 512 != 0;
                                            } else {
                                                var372 = true;
                                            }
                                        } else {
                                            var372 = false;
                                        }
                                    } else {
                                        var372 = false;
                                    }
                                } else {
                                    var372 = false;
                                }
                            } else {
                                var372 = true;
                            }
                        } else {
                            var372 = true;
                        }
                    } else {
                        if (false) {
                            if (var269._level == null) {
                                var319 = null;
                            } else {
                                var319 = var269._level.map;
                            }
                            if (var270 >= 0 && var270 < var319.wid && var271 >= 0 && var271 < var319.hei) {
                                var325 = var319.collisions;
                                var326 = var319.wid;
                                var328 = var270 + var271 * var326;
                                var330 = var325[var328];
                                if (var330 & 8 != 0) {
                                    if (var270 < 0 || var270 >= var319.wid || var271 + 1 < 0 || var271 + 1 >= var319.hei || var319.collisions[var270 + (var271 + 1) * var319.wid] & 1 != 0) {
                                        var372 = var270 >= 0 && var270 < var319.wid && var271 - 1 >= 0 && var271 - 1 < var319.hei && var319.collisions[var270 + (var271 - 1) * var319.wid] & 512 != 0;
                                    } else {
                                        var372 = true;
                                    }
                                } else {
                                    var372 = false;
                                }
                            } else {
                                var372 = false;
                            }
                        } else {
                            var372 = false;
                        }
                    }
                    if (!var372) {
                        if (null != null) {
                            if (var269._level == null) {
                                var374 = null;
                            } else {
                                var374 = var269._level.map;
                            }
                            var376 = cast(null, Int);
                            wid10 = var374.wid;
                            var379 = var270 + var271 * var374.wid;
                            if (var379 >= var374.fastSpots.length) {
                                var281 = false;
                            } else {
                                fastSpots3 = var374.fastSpots;
                                var385 = var374.fastSpots[var379];
                                if (var385 != null) {
                                    if (var376 > 31) {
                                        var389 = var385.high;
                                    } else {
                                        var389 = var385.low;
                                    }
                                    var394 = var389 & 1 << var376 != 0;
                                } else {
                                    var394 = false;
                                }
                                var281 = var394;
                            }
                        } else {
                            var281 = false;
                        }
                    } else {
                        var281 = true;
                    }
                }
                if (var281) {
                    if (var269._level == null) {
                        var398 = null;
                    } else {
                        var398 = var269._level.map;
                    }
                    if (var398 == null) {
                        var401 = true;
                    } else {
                        if (var269._level == null) {
                            var403 = null;
                        } else {
                            var403 = var269._level.map;
                        }
                        if (var273 >= 0 && var273 < var403.wid && var276 >= 0 && var276 < var403.hei) {
                            if (var273 >= 0 && var273 < var403.wid && var276 >= 0 && var276 < var403.hei) {
                                wid11 = var403.wid;
                                var425 = var403.collisions[var273 + var276 * var403.wid] & 1 != 0;
                            } else {
                                var425 = true;
                            }
                            if (var425) {
                                wid12 = var403.wid;
                                if (var403.collisions[var273 + var276 * var403.wid] & 4 == 0) {
                                    if (false) {
                                        if (var269._level == null) {
                                            var439 = null;
                                        } else {
                                            var439 = var269._level.map;
                                        }
                                        if (var273 >= 0 && var273 < var439.wid && var276 >= 0 && var276 < var439.hei) {
                                            var445 = var439.collisions;
                                            var446 = var439.wid;
                                            var448 = var273 + var276 * var446;
                                            var450 = var445[var448];
                                            if (var450 & 8 != 0) {
                                                if (var273 < 0 || var273 >= var439.wid || var276 + 1 < 0 || var276 + 1 >= var439.hei || var439.collisions[var273 + (var276 + 1) * var439.wid] & 1 != 0) {
                                                    var494 = var273 >= 0 && var273 < var439.wid && var276 - 1 >= 0 && var276 - 1 < var439.hei && var439.collisions[var273 + (var276 - 1) * var439.wid] & 512 != 0;
                                                } else {
                                                    var494 = true;
                                                }
                                            } else {
                                                var494 = false;
                                            }
                                        } else {
                                            var494 = false;
                                        }
                                    } else {
                                        var494 = false;
                                    }
                                } else {
                                    var494 = true;
                                }
                            } else {
                                var494 = true;
                            }
                        } else {
                            if (false) {
                                if (var269._level == null) {
                                    var439 = null;
                                } else {
                                    var439 = var269._level.map;
                                }
                                if (var273 >= 0 && var273 < var439.wid && var276 >= 0 && var276 < var439.hei) {
                                    var445 = var439.collisions;
                                    var446 = var439.wid;
                                    var448 = var273 + var276 * var446;
                                    var450 = var445[var448];
                                    if (var450 & 8 != 0) {
                                        if (var273 < 0 || var273 >= var439.wid || var276 + 1 < 0 || var276 + 1 >= var439.hei || var439.collisions[var273 + (var276 + 1) * var439.wid] & 1 != 0) {
                                            var494 = var273 >= 0 && var273 < var439.wid && var276 - 1 >= 0 && var276 - 1 < var439.hei && var439.collisions[var273 + (var276 - 1) * var439.wid] & 512 != 0;
                                        } else {
                                            var494 = true;
                                        }
                                    } else {
                                        var494 = false;
                                    }
                                } else {
                                    var494 = false;
                                }
                            } else {
                                var494 = false;
                            }
                        }
                        if (!var494) {
                            if (null != null) {
                                if (var269._level == null) {
                                    var496 = null;
                                } else {
                                    var496 = var269._level.map;
                                }
                                var498 = cast(null, Int);
                                wid13 = var496.wid;
                                var501 = var273 + var276 * var496.wid;
                                if (var501 >= var496.fastSpots.length) {
                                    var401 = false;
                                } else {
                                    fastSpots4 = var496.fastSpots;
                                    var507 = var496.fastSpots[var501];
                                    if (var507 != null) {
                                        if (var498 > 31) {
                                            var511 = var507.high;
                                        } else {
                                            var511 = var507.low;
                                        }
                                        var516 = var511 & 1 << var498 != 0;
                                    } else {
                                        var516 = false;
                                    }
                                    var401 = var516;
                                }
                            } else {
                                var401 = false;
                            }
                        } else {
                            var401 = true;
                        }
                    }
                    var520 = !var401;
                } else {
                    var520 = true;
                }
                if (var520) {
                    var523 = false;
                } else {
                    var524 = var276 - var271;
                    var525 = var273 - var270;
                    var527 = (var524 < 0 ? -var524 : var524);
                    var529 = (var525 < 0 ? -var525 : var525);
                    var530 = var527 > var529;
                    if (var527 > var529) {
                        var531 = var270;
                        var270 = var271;
                        var271 = var531;
                        var532 = var273;
                        var273 = var276;
                        var276 = var532;
                    }
                    if (var273 < var270) {
                        var533 = var270;
                        var270 = var273;
                        var273 = var533;
                        var534 = var271;
                        var271 = var276;
                        var276 = var534;
                    }
                    var535 = var273 - var270;
                    var536 = var276 - var271;
                    var537 = Math.floor((var276 - var271 < 0 ? -var536 : var536));
                    var540 = Math.floor(var535 / 2.0);
                    var49 = var271;
                    var50 = (var271 < var276 ? 1 : -1);
                    var541 = true;
                    if (var530) {
                        var53 = var273 + 1;
                        for (var542 in var270...var53) {
                            if (var269._level == null) {
                                var544 = null;
                            } else {
                                var544 = var269._level.map;
                            }
                            if (var544 == null) {
                                var52 = true;
                            } else {
                                if (var269._level == null) {
                                    var547 = null;
                                } else {
                                    var547 = var269._level.map;
                                }
                                if (var49 >= 0 && var49 < var547.wid && var542 >= 0 && var542 < var547.hei) {
                                    if (var49 >= 0 && var49 < var547.wid && var542 >= 0 && var542 < var547.hei) {
                                        wid4 = var547.wid;
                                        var566 = var547.collisions[var49 + var542 * var547.wid] & 1 != 0;
                                    } else {
                                        var566 = true;
                                    }
                                    if (var566) {
                                        wid14 = var547.wid;
                                        if (var547.collisions[var49 + var542 * var547.wid] & 4 == 0) {
                                            if (false) {
                                                if (var269._level == null) {
                                                    var580 = null;
                                                } else {
                                                    var580 = var269._level.map;
                                                }
                                                if (var49 >= 0 && var49 < var580.wid && var542 >= 0 && var542 < var580.hei) {
                                                    var586 = var580.collisions;
                                                    var587 = var580.wid;
                                                    var589 = var49 + var542 * var587;
                                                    var591 = var586[var589];
                                                    if (var591 & 8 != 0) {
                                                        if (var49 < 0 || var49 >= var580.wid || var542 + 1 < 0 || var542 + 1 >= var580.hei || var580.collisions[var49 + (var542 + 1) * var580.wid] & 1 != 0) {
                                                            var60 = var49 >= 0 && var49 < var580.wid && var542 - 1 >= 0 && var542 - 1 < var580.hei && var580.collisions[var49 + (var542 - 1) * var580.wid] & 512 != 0;
                                                        } else {
                                                            var60 = true;
                                                        }
                                                    } else {
                                                        var60 = false;
                                                    }
                                                } else {
                                                    var60 = false;
                                                }
                                            } else {
                                                var60 = false;
                                            }
                                        } else {
                                            var60 = true;
                                        }
                                    } else {
                                        var60 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var269._level == null) {
                                            var580 = null;
                                        } else {
                                            var580 = var269._level.map;
                                        }
                                        if (var49 >= 0 && var49 < var580.wid && var542 >= 0 && var542 < var580.hei) {
                                            var586 = var580.collisions;
                                            var587 = var580.wid;
                                            var589 = var49 + var542 * var587;
                                            var591 = var586[var589];
                                            if (var591 & 8 != 0) {
                                                if (var49 < 0 || var49 >= var580.wid || var542 + 1 < 0 || var542 + 1 >= var580.hei || var580.collisions[var49 + (var542 + 1) * var580.wid] & 1 != 0) {
                                                    var60 = var49 >= 0 && var49 < var580.wid && var542 - 1 >= 0 && var542 - 1 < var580.hei && var580.collisions[var49 + (var542 - 1) * var580.wid] & 512 != 0;
                                                } else {
                                                    var60 = true;
                                                }
                                            } else {
                                                var60 = false;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                }
                                if (!var60) {
                                    if (null != null) {
                                        if (var269._level == null) {
                                            var634 = null;
                                        } else {
                                            var634 = var269._level.map;
                                        }
                                        var636 = cast(null, Int);
                                        wid15 = var634.wid;
                                        var639 = var49 + var542 * var634.wid;
                                        if (var639 >= var634.fastSpots.length) {
                                            var52 = false;
                                        } else {
                                            fastSpots5 = var634.fastSpots;
                                            var645 = var634.fastSpots[var639];
                                            if (var645 != null) {
                                                if (var636 > 31) {
                                                    var649 = var645.high;
                                                } else {
                                                    var649 = var645.low;
                                                }
                                                var654 = var649 & 1 << var636 != 0;
                                            } else {
                                                var654 = false;
                                            }
                                            var52 = var654;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = true;
                                }
                            }
                            if (!var52) {
                                var541 = false;
                                break;
                            }
                            var658 = var540 - var537;
                            var540 = var658;
                            if (var658 < 0) {
                                var49 += var50;
                                var540 += var535;
                            }
                        }
                    } else {
                        var664 = var273 + 1;
                        for (var665 in var270...var664) {
                            if (var269._level == null) {
                                var667 = null;
                            } else {
                                var667 = var269._level.map;
                            }
                            if (var667 == null) {
                                var670 = true;
                            } else {
                                if (var269._level == null) {
                                    var672 = null;
                                } else {
                                    var672 = var269._level.map;
                                }
                                if (var665 >= 0 && var665 < var672.wid && var49 >= 0 && var49 < var672.hei) {
                                    if (var665 >= 0 && var665 < var672.wid && var49 >= 0 && var49 < var672.hei) {
                                        wid16 = var672.wid;
                                        var694 = var672.collisions[var665 + var49 * var672.wid] & 1 != 0;
                                    } else {
                                        var694 = true;
                                    }
                                    if (var694) {
                                        wid17 = var672.wid;
                                        if (var672.collisions[var665 + var49 * var672.wid] & 4 == 0) {
                                            if (false) {
                                                if (var269._level == null) {
                                                    var708 = null;
                                                } else {
                                                    var708 = var269._level.map;
                                                }
                                                if (var665 >= 0 && var665 < var708.wid && var49 >= 0 && var49 < var708.hei) {
                                                    var714 = var708.collisions;
                                                    var715 = var708.wid;
                                                    var717 = var665 + var49 * var715;
                                                    var719 = var714[var717];
                                                    if (var719 & 8 != 0) {
                                                        if (var665 < 0 || var665 >= var708.wid || var49 + 1 < 0 || var49 + 1 >= var708.hei || var708.collisions[var665 + (var49 + 1) * var708.wid] & 1 != 0) {
                                                            var763 = var665 >= 0 && var665 < var708.wid && var49 - 1 >= 0 && var49 - 1 < var708.hei && var708.collisions[var665 + (var49 - 1) * var708.wid] & 512 != 0;
                                                        } else {
                                                            var763 = true;
                                                        }
                                                    } else {
                                                        var763 = false;
                                                    }
                                                } else {
                                                    var763 = false;
                                                }
                                            } else {
                                                var763 = false;
                                            }
                                        } else {
                                            var763 = true;
                                        }
                                    } else {
                                        var763 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var269._level == null) {
                                            var708 = null;
                                        } else {
                                            var708 = var269._level.map;
                                        }
                                        if (var665 >= 0 && var665 < var708.wid && var49 >= 0 && var49 < var708.hei) {
                                            var714 = var708.collisions;
                                            var715 = var708.wid;
                                            var717 = var665 + var49 * var715;
                                            var719 = var714[var717];
                                            if (var719 & 8 != 0) {
                                                if (var665 < 0 || var665 >= var708.wid || var49 + 1 < 0 || var49 + 1 >= var708.hei || var708.collisions[var665 + (var49 + 1) * var708.wid] & 1 != 0) {
                                                    var763 = var665 >= 0 && var665 < var708.wid && var49 - 1 >= 0 && var49 - 1 < var708.hei && var708.collisions[var665 + (var49 - 1) * var708.wid] & 512 != 0;
                                                } else {
                                                    var763 = true;
                                                }
                                            } else {
                                                var763 = false;
                                            }
                                        } else {
                                            var763 = false;
                                        }
                                    } else {
                                        var763 = false;
                                    }
                                }
                                if (!var763) {
                                    if (null != null) {
                                        if (var269._level == null) {
                                            var765 = null;
                                        } else {
                                            var765 = var269._level.map;
                                        }
                                        var767 = cast(null, Int);
                                        wid18 = var765.wid;
                                        var770 = var665 + var49 * var765.wid;
                                        if (var770 >= var765.fastSpots.length) {
                                            var670 = false;
                                        } else {
                                            fastSpots6 = var765.fastSpots;
                                            var776 = var765.fastSpots[var770];
                                            if (var776 != null) {
                                                if (var767 > 31) {
                                                    var780 = var776.high;
                                                } else {
                                                    var780 = var776.low;
                                                }
                                                var785 = var780 & 1 << var767 != 0;
                                            } else {
                                                var785 = false;
                                            }
                                            var670 = var785;
                                        }
                                    } else {
                                        var670 = false;
                                    }
                                } else {
                                    var670 = true;
                                }
                            }
                            if (!var670) {
                                var541 = false;
                                break;
                            }
                            var789 = var540 - var537;
                            var540 = var789;
                            if (var789 < 0) {
                                var49 += var50;
                                var540 += var535;
                            }
                        }
                    }
                    var523 = var541;
                }
                var258.score = score2 + (var523 ? 7.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var796 in 0...dhElementsCount4) {
            dhAll10 = dh.all;
            if (!dh.all[var796].out) {
                var802 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                aTarget4 = var802.aTarget;
                if (var802.aTarget.dx != 0.0) {
                    var806 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    aTarget5 = var806.aTarget;
                    aTargetDx = var806.aTarget.dx;
                    dhAll11 = dh.all;
                    var811 = dh.all[var796];
                    item8 = var811.item;
                    x5 = (var811.item : h2d.col.IPoint).x;
                    var817 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    aTarget6 = var817.aTarget;
                    var821 = x5 - var817.aTarget.cx;
                    var827 = (aTargetDx > 0.0 ? 1 : (aTargetDx < 0.0 ? -1 : 0)) == (var821 > 0.0 ? 1 : (var821 < 0.0 ? -1 : 0));
                } else {
                    var827 = false;
                }
                dhAll12 = dh.all;
                var830 = dh.all[var796];
                var830.score += (var827 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var837 in 0...dhElementsCount5) {
            dhAll13 = dh.all;
            if (!dh.all[var837].out) {
                dhAll14 = dh.all;
                var845 = dh.all[var837];
                item9 = var845.item;
                item10 = var845.item;
                var850 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                aTarget7 = var850.aTarget;
                cx2 = aTarget7.cx;
                cx3 = aTarget7.cx;
                xr2 = aTarget7.xr;
                var855 = cx3 + aTarget7.xr;
                cy2 = aTarget7.cy;
                cy3 = aTarget7.cy;
                yr2 = aTarget7.yr;
                var859 = cy3 + aTarget7.yr;
                hei2 = aTarget7.hei;
                var863 = var859 - 0.020833333333333332 * aTarget7.hei;
                x6 = item10.x;
                var867 = item10.x + 0.5;
                y6 = item10.y;
                var870 = item10.y + 0.5;
                dhAll15 = dh.all;
                var873 = dh.all[var837];
                score3 = var873.score;
                var881 = Math.sqrt((var855 - var867) * (var855 - var867) + (var863 - var870) * (var863 - var870));
                var882 = (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; });
                props2 = var882.props;
                var873.score = score3 + -Math.abs(var881 - cast(var882.props.x, Float));
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var890 in 0...dhElementsCount6) {
            dhAll16 = dh.all;
            if (!dh.all[var890].out) {
                dhAll17 = dh.all;
                var898 = dh.all[var890];
                item11 = var898.item;
                item12 = var898.item;
                var903 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                cx4 = var903.cx;
                cx5 = var903.cx;
                var906 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                xr3 = var906.xr;
                var908 = cx5 + var906.xr;
                var909 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                cy4 = var909.cy;
                cy5 = var909.cy;
                var912 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                yr3 = var912.yr;
                var914 = cy5 + var912.yr;
                var916 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                hei3 = var916.hei;
                var919 = var914 - 0.020833333333333332 * var916.hei;
                x7 = item12.x;
                var923 = item12.x + 0.5;
                y7 = item12.y;
                var927 = item12.y + 0.5;
                dhAll18 = dh.all;
                var930 = dh.all[var890];
                var930.score += Math.sqrt((var908 - var923) * (var908 - var923) + (var919 - var927) * (var919 - var927));
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var944 in 0...dhElementsCount7) {
            dhAll19 = dh.all;
            if (!dh.all[var944].out) {
                dhAll20 = dh.all;
                var952 = dh.all[var944];
                score4 = var952.score;
                var956 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                aTarget8 = var956.aTarget;
                aTargetCy = var956.aTarget.cy;
                dhAll21 = dh.all;
                var961 = dh.all[var944];
                item13 = var961.item;
                item14 = var961.item;
                y8 = item14.y;
                var952.score = score4 + -Math.abs(aTargetCy - item14.y);
            }
        }
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt == null) {
            pt = new h2d.col.IPoint((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cx, (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cy);
        }
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).setPosCase(pt.x, pt.y, null, null);
        var aTarget9: Entity = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).aTarget;
        if (aTarget9 == null) {
            var983 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).dir;
        } else {
            var var989: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).xr;
            var983 = ((aTarget9.cx + aTarget9.xr) * 24.0 < var989 * 24.0 ? -1 : 1);
        }
        var var999: Int = (var983 >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).dir != var999) {
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).onDirChange(var999);
        }
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).dir = var999;
        var fx2: Fx = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.fx;
        var var1013: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).xr;
        var var1021: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).yr;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get2;
        }
        var flesh12: Null<Int> = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh1;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get3;
        }
        fx2.dirtExplosion(var1013 * 24.0, var1021 * 24.0, 3.0, cast(flesh12, Int), cast((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh2, Int), true);
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).tw;
        var var81: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        if (var81 == null) {
            var82 = null;
        } else {
            var82 = () -> cast(var81(), Float);
        }
        var var83: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY = cast(atk, Float);
        var84 = var83;
        var _tween: Tween = tw2.create_(var82, var84, null, 1.0, TType.TElasticEnd, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).lockAiAfter * 1000.0);
        var var1056: (Void -> Float) = function(): Float {
        var var1: en.mob.Blobby = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
        var propsRange: Float = 2.0 - (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        var1.sprScaleX = propsRange;
        return propsRange;
    };
        var87 = var1056;
        _tween.update(var87);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).spr.get_anim().play("stun", null, null);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_27460(arg0: __ClosureCtx_12369, inf: Entity, b: tool.atk.AttackData): Void {
        if (b.isSuccess()) {
            (switch (arg0) { case __ClosureCtx_12369.Ctx(__param, _, _): __param; })._level.fx.dirtExplosion(((switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).cx + (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).cy + (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).hei * 0.5, 5.0, 6507316, 6451334);
            inf.bump((switch (arg0) { case __ClosureCtx_12369.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_12369.Ctx(_, __param, _): __param; }).props.bump, Float), 0.0, null);
        }
    }
}
